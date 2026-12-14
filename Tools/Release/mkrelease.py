"""mkrelease.py: build a Ballistic Weapons release and its download zips.

    python Tools/Release/mkrelease.py Tools/Release/release_2.9.1.json
    python Tools/Release/mkrelease.py CONFIG --skip-build      (zip the last build again)
    python Tools/Release/mkrelease.py CONFIG --redirect        (also the .uz2 redirect zip)

What it does, in order:

1. Source. `git archive` of the config's ref (a branch, tag or commit of the BW repo) into OUT/src, so the
   build never sees uncommitted files. The commit id goes into every zip's BW-install/build.txt.
2. Build. Tools/CompileCheck.ps1 (the repo's compile check) compiles every package into OUT/work. It deletes the
   BW .u and .ucl files first, so the .ucl weapon caches are made fresh (UCC make only ever adds to an old .ucl,
   so a removed or CacheExempt weapon would stay listed). Then `UCC dumpint` writes fresh .int files.
3. Zips, written straight from the base release zip plus the new build (nothing is unpacked):
   - BW_<ver>_Complete.zip: everything a clean install needs. The base zip's files, with the new System
     packages and changed art on top, minus the settings files (the game makes them from the defaults) and the
     old uninstaller.
   - BW_<ver>_Update_from_<base>.zip: only the files that changed since the base release. Its needs.md5 names
     three big unchanged art files, so Install BW.bat refuses to run on a game without the base release.
   - BW_<ver>_ArchivePack.zip: the Archive pack's art with its packages rebuilt for this release. Its needs.md5
     names this release's core packages, so it only installs over the matching release.
   - BW_<ver>_ServerRedirect.zip (--redirect only): .uz2 files of every package for a redirect server.
   Every zip carries Install BW.bat and a BW-install folder (version.txt, files.md5, needs.md5, remove.txt,
   reset.txt, build.txt). checksums.txt next to the zips lists their MD5, SHA-256 and size.

Config (JSON):
    version        "2.9.1"
    repo           the BW git checkout to archive from (default: the one this script is in)
    ref           what to build, e.g. "upstream/dev" or a tag
    extra_packages {"Package": "sub/folder"} for packages kept below the repo's top folder
    gamedir        a UT2004 folder with BW installed (CompileCheck needs the art packages; assets come from it)
    compilecheck   path of CompileCheck.ps1 (default: Tools/CompileCheck.ps1 next to this folder)
    out            work and output folder
    base_zip       the previous Complete zip;  base_version  its version ("2.9")
    archive_zip    the previous Archive pack zip;  archive_packages  packages that ship only in it
    assets         art files (paths under gamedir) that changed since the base release
    drop           base-zip files left out of the release (also listed in remove.txt)
    remove         more files Install BW.bat takes out of the game (moved to its backup)
    no_ship        base-zip files never shipped (settings files, the old uninstaller)
    reset          settings files Install BW.bat moves aside when the BW version changes

OUT/work holds junctions to the game's art folders (CompileCheck makes them): never delete it recursively.
"""
import argparse
import datetime
import hashlib
import io
import json
import os
import shutil
import subprocess
import sys
import tarfile
import time
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
BAT = os.path.join(HERE, "Install BW.bat")
ART = ("Textures/", "Sounds/", "StaticMeshes/", "Animations/", "Music/")
CHUNK = 1 << 20


def log(msg):
    print(time.strftime("%H:%M:%S"), msg, flush=True)


def norm(p):
    return p.replace("\\", "/").lstrip("/")


def md5_file(path):
    h = hashlib.md5()
    with open(path, "rb") as f:
        for b in iter(lambda: f.read(CHUNK), b""):
            h.update(b)
    return h.hexdigest()


def zip_md5s(zpath):
    """md5 of every file in a zip, by reading it once (cached next to OUT in a json)."""
    out = {}
    with zipfile.ZipFile(zpath) as z:
        for i in z.infolist():
            if i.is_dir():
                continue
            h = hashlib.md5()
            with z.open(i) as f:
                for b in iter(lambda: f.read(CHUNK), b""):
                    h.update(b)
            out[i.filename] = h.hexdigest()
    return out


def cached_md5s(zpath, cache_dir):
    st = os.stat(zpath)
    key = "%s_%d_%d.json" % (os.path.basename(zpath).replace(" ", "_"), st.st_size, int(st.st_mtime))
    cpath = os.path.join(cache_dir, key)
    if os.path.exists(cpath):
        return json.load(open(cpath))
    log("Reading %s once for its file hashes..." % os.path.basename(zpath))
    m = zip_md5s(zpath)
    json.dump(m, open(cpath, "w"), indent=0)
    return m


# ---------------------------------------------------------------- source and build

def export_source(cfg, src):
    sha = subprocess.check_output(["git", "-C", cfg["repo"], "rev-parse", cfg["ref"] + "^{commit}"], text=True).strip()
    subj = subprocess.check_output(["git", "-C", cfg["repo"], "log", "-1", "--format=%s", sha], text=True).strip()
    if os.path.isdir(src):
        # OUT/src is only ever a git archive export: plain files, no junctions.
        shutil.rmtree(src)
    os.makedirs(src)
    log("Exporting %s (%s %s) to %s" % (cfg["ref"], sha[:8], subj, src))
    data = subprocess.check_output(["git", "-C", cfg["repo"], "archive", "--format=tar", sha])
    with tarfile.open(fileobj=io.BytesIO(data)) as t:
        t.extractall(src, filter="data")
    # Packages kept in a subfolder of the repo (e.g. Server mutators/BWInteractions3) build like the others.
    for name, rel in cfg.get("extra_packages", {}).items():
        os.replace(os.path.join(src, rel), os.path.join(src, name))
    return sha, subj


def build(cfg, src, work):
    log("Compiling with CompileCheck.ps1 (a few minutes)...")
    t0 = time.time()
    r = subprocess.run(["powershell", "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", cfg["compilecheck"],
                        "-GameDir", cfg["gamedir"], "-Source", src, "-WorkDir", work])
    if r.returncode != 0:
        sys.exit("CompileCheck failed (exit %d). Nothing was zipped." % r.returncode)
    sysdir = os.path.join(work, "System")
    built = sorted(n[:-2] for n in os.listdir(sysdir)
                   if n.endswith(".u") and os.path.isdir(os.path.join(src, n[:-2], "Classes"))
                   and os.path.getmtime(os.path.join(sysdir, n)) >= t0 - 5)
    if not built:
        sys.exit("CompileCheck made no packages.")
    log("Built %d packages in %.0f s: %s" % (len(built), time.time() - t0, " ".join(built)))
    for p in built:
        intf = os.path.join(sysdir, p + ".int")
        if os.path.exists(intf):
            os.remove(intf)  # the copy CompileCheck took from the game; dumpint writes the new one
        subprocess.run([os.path.join(sysdir, "UCC.exe"), "dumpint", p + ".u"], cwd=sysdir,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        if not os.path.exists(intf):
            sys.exit("UCC dumpint made no %s.int" % p)
    json.dump(built, open(os.path.join(work, "release_built.json"), "w"))
    return built


def built_files(work, built):
    """relpath -> path on disk of every file the build made."""
    sysdir = os.path.join(work, "System")
    out = {}
    for p in built:
        for ext in ("u", "int", "ucl"):
            f = os.path.join(sysdir, "%s.%s" % (p, ext))
            if os.path.exists(f):
                out["System/%s.%s" % (p, ext)] = f
    return out


# ---------------------------------------------------------------- zips

class Source:
    """One file of a release: a zip member or a file on disk."""

    def __init__(self, md5, zpath=None, member=None, path=None):
        self.md5, self.zpath, self.member, self.path = md5, zpath, member, path

    def open(self, zcache):
        if self.path:
            return open(self.path, "rb")
        if self.zpath not in zcache:
            zcache[self.zpath] = zipfile.ZipFile(self.zpath)
        return zcache[self.zpath].open(self.member)


def manifest_text(lines):
    return "".join(l + "\r\n" for l in lines).encode("ascii")


def write_zip(zpath, files, meta, readme, zcache):
    tmp = zpath + ".part"
    total = 0
    with zipfile.ZipFile(tmp, "w", zipfile.ZIP_DEFLATED, compresslevel=6) as z:
        z.write(BAT, "Install BW.bat")
        z.writestr("README - How to install.txt", readme.replace("\n", "\r\n"))
        for name, data in meta.items():
            z.writestr("BW-install/" + name, data)
        for rel in sorted(files):
            src = files[rel]
            h = hashlib.md5()
            with src.open(zcache) as fi, z.open(rel, "w", force_zip64=True) as fo:
                for b in iter(lambda: fi.read(CHUNK), b""):
                    h.update(b)
                    fo.write(b)
                    total += len(b)
            if h.hexdigest() != src.md5:
                sys.exit("%s changed while zipping it (md5 %s, expected %s)" % (rel, h.hexdigest(), src.md5))
    os.replace(tmp, zpath)
    return total


def meta_for(cfg, kind, files, needs, remove, build_txt):
    today = datetime.date.today().isoformat()
    return {
        "version.txt": manifest_text([cfg["version"], kind, today]),
        "files.md5": manifest_text("%s %s" % (files[r].md5, r.replace("/", "\\")) for r in sorted(files)),
        "needs.md5": manifest_text("%s %s" % (md5, r.replace("/", "\\")) for r, md5 in sorted(needs.items())),
        "remove.txt": manifest_text(r.replace("/", "\\") for r in sorted(remove)),
        "reset.txt": manifest_text(r.replace("/", "\\") for r in sorted(cfg.get("reset", []))),
        "build.txt": manifest_text(build_txt),
    }


README = """Ballistic Weapons {version} ({kind})

1. Unzip this whole zip into an empty folder (not into the game).
2. Run "Install BW.bat". It finds your UT2004 folder (or asks for it), moves the
   files it replaces to UT2004\\BW_Backups, copies the new ones and checks every file.
3. Start the game.

Install BW.bat check      shows which BW version is installed and whether every file matches.
Install BW.bat uninstall  takes these files out again and can put the backup back.
{extra}
BW is made for UT2004 3369 with the ECE bonus pack.
"""

EXTRA = {
    "complete": "",
    "update": "\nThis update only has the files that changed since BW {base}. It needs BW {base}\n"
              "installed; get the Complete zip if you don't have it.\n",
    "archive": "\nThe Archive pack adds the older weapons. It needs BW {version} installed first.\n",
}


def checksums(dist, names):
    lines = []
    for n in names:
        p = os.path.join(dist, n)
        m, s = hashlib.md5(), hashlib.sha256()
        with open(p, "rb") as f:
            for b in iter(lambda: f.read(CHUNK), b""):
                m.update(b)
                s.update(b)
        lines.append("%s  %s  %12d  %s" % (m.hexdigest(), s.hexdigest(), os.path.getsize(p), n))
    with open(os.path.join(dist, "checksums.txt"), "w", newline="\r\n") as f:
        f.write("md5  sha256  bytes  file\n" + "\n".join(lines) + "\n")
    return lines


def redirect_zip(cfg, work, files, dist, zcache):
    """Compresses every package of the Complete and Archive zips to .uz2 with UCC compress."""
    rd = os.path.join(cfg["out"], "redirect")
    os.makedirs(rd, exist_ok=True)
    ucc = os.path.join(work, "System", "UCC.exe")
    pk = [r for r in files if r.lower().endswith((".u", ".utx", ".uax", ".usx", ".ukx", ".ut2", ".umx"))]
    log("Compressing %d packages to .uz2 (several minutes)..." % len(pk))
    out = os.path.join(dist, "BW_%s_ServerRedirect.zip" % cfg["version"])
    with zipfile.ZipFile(out + ".part", "w", zipfile.ZIP_STORED) as z:
        for rel in sorted(pk):
            base = os.path.basename(rel)
            raw = os.path.join(rd, base)
            with files[rel].open(zcache) as fi, open(raw, "wb") as fo:
                shutil.copyfileobj(fi, fo, CHUNK)
            subprocess.run([ucc, "compress", raw], cwd=os.path.dirname(ucc),
                           stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            if not os.path.exists(raw + ".uz2"):
                sys.exit("UCC compress made no %s.uz2" % base)
            z.write(raw + ".uz2", base + ".uz2")
            os.remove(raw)
            os.remove(raw + ".uz2")
    os.replace(out + ".part", out)
    return os.path.basename(out)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("config")
    ap.add_argument("--skip-build", action="store_true", help="zip the build already in OUT/work")
    ap.add_argument("--redirect", action="store_true", help="also make the .uz2 server redirect zip")
    a = ap.parse_args()
    t0 = time.time()
    cfg = json.load(open(a.config))
    cfg.setdefault("repo", os.path.dirname(os.path.dirname(HERE)))
    cfg.setdefault("compilecheck", os.path.join(os.path.dirname(HERE), "CompileCheck.ps1"))
    if not os.path.exists(cfg["compilecheck"]):
        sys.exit("No CompileCheck.ps1 at %s (set compilecheck in the config)." % cfg["compilecheck"])
    ver = cfg["version"]
    out = cfg["out"]
    src, work, dist = (os.path.join(out, d) for d in ("src", "work", "dist"))
    os.makedirs(dist, exist_ok=True)

    if a.skip_build:
        info = json.load(open(os.path.join(work, "release_source.json")))
        sha, subj = info["sha"], info["subject"]
        built = json.load(open(os.path.join(work, "release_built.json")))
    else:
        sha, subj = export_source(cfg, src)
        built = build(cfg, src, work)
        json.dump({"sha": sha, "subject": subj, "ref": cfg["ref"]}, open(os.path.join(work, "release_source.json"), "w"))

    new = {r: Source(md5_file(p), path=p) for r, p in built_files(work, built).items()}
    for rel in cfg.get("assets", []):
        p = os.path.join(cfg["gamedir"], rel)
        new[norm(rel)] = Source(md5_file(p), path=p)

    base_md5 = cached_md5s(cfg["base_zip"], out)
    arch_md5 = cached_md5s(cfg["archive_zip"], out)
    drop = {norm(r) for r in cfg.get("drop", [])}
    no_ship = {norm(r).lower() for r in cfg.get("no_ship", [])}
    arch_pk = set(cfg.get("archive_packages", []))

    def is_arch(rel):
        return rel.startswith("System/") and os.path.splitext(os.path.basename(rel))[0] in arch_pk

    # Complete: the base zip, minus what is dropped or never shipped, with the new files on top.
    complete = {}
    for m, h in base_md5.items():
        if m in drop or m.lower() in no_ship or is_arch(m):
            continue
        complete[m] = Source(h, zpath=cfg["base_zip"], member=m)
    for rel, s in new.items():
        if not is_arch(rel):
            complete[rel] = s
    stale = [r for r in new if r in base_md5 and base_md5[r] == new[r].md5 and not r.startswith("System/")]
    for r in stale:
        log("Note: asset %s is the same as in the %s zip." % (r, cfg["base_version"]))
    # Built packages the base release had but this build did not make (e.g. a package taken out of the repo).
    for m in base_md5:
        if m.startswith("System/") and m.endswith(".u") and m not in new and m not in drop and m in complete:
            p = os.path.basename(m)[:-2]
            if os.path.isdir(os.path.join(src, p)):
                sys.exit("%s is in the repo but was not built" % p)

    # Update: what changed since the base release. needs.md5: three big art files the update leaves alone.
    update = {r: s for r, s in complete.items() if base_md5.get(r) != s.md5}
    with zipfile.ZipFile(cfg["base_zip"]) as bz:
        sizes = {i.filename: i.file_size for i in bz.infolist()}
    same_art = sorted((r for r in complete if r.startswith(ART) and r not in update), key=lambda r: -sizes[r])[:3]
    update_needs = {r: base_md5[r] for r in same_art}

    # Archive pack: its art from the old Archive zip, its packages from this build.
    archive = {}
    for m, h in arch_md5.items():
        if not is_arch(m):
            archive[m] = Source(h, zpath=cfg["archive_zip"], member=m)
    for rel, s in new.items():
        if is_arch(rel):
            archive[rel] = s
    missing = [p for p in arch_pk if "System/%s.u" % p not in archive]
    if missing:
        sys.exit("Archive packages not built: %s" % ", ".join(missing))
    archive_needs = {r: complete[r].md5 for r in ("System/BCoreProV55.u", "System/BallisticProV55.u")}

    remove = drop | {norm(r) for r in cfg.get("remove", [])}
    build_txt = ["Ballistic Weapons %s" % ver, "ref %s = %s" % (cfg["ref"], sha), subj,
                 "built %s" % datetime.datetime.now().strftime("%Y-%m-%d %H:%M"),
                 "packages: %s" % " ".join(built)]

    zcache = {}
    made = []
    for kind, files, needs, rem, name in (
            ("complete", complete, {}, remove, "BW_%s_Complete.zip" % ver),
            ("update", update, update_needs, remove, "BW_%s_Update_from_%s.zip" % (ver, cfg["base_version"])),
            ("archive", archive, archive_needs, set(), "BW_%s_ArchivePack.zip" % ver)):
        log("Writing %s: %d files..." % (name, len(files)))
        readme = README.format(version=ver, kind=kind, extra=EXTRA[kind].format(base=cfg["base_version"], version=ver))
        n = write_zip(os.path.join(dist, name), files, meta_for(cfg, kind, files, needs, rem, build_txt), readme, zcache)
        log("  %s: %.0f MB of files, zip %.0f MB" % (name, n / 1e6, os.path.getsize(os.path.join(dist, name)) / 1e6))
        made.append(name)
    if a.redirect:
        allfiles = dict(complete)
        allfiles.update(archive)
        made.append(redirect_zip(cfg, work, allfiles, dist, zcache))
    for z in zcache.values():
        z.close()

    for l in checksums(dist, made):
        log(l)
    with open(os.path.join(dist, "release_files.txt"), "w") as f:
        for kind, files in (("complete", complete), ("update", update), ("archive", archive)):
            f.write("[%s] %d files\n" % (kind, len(files)))
            for r in sorted(files):
                f.write("  %s %s%s\n" % (files[r].md5, r, "  (new)" if files[r].path else ""))
        f.write("[update needs]\n" + "".join("  %s %s\n" % (h, r) for r, h in sorted(update_needs.items())))
        f.write("[remove]\n" + "".join("  %s\n" % r for r in sorted(remove)))
    log("Done in %.0f s. Zips in %s" % (time.time() - t0, dist))


if __name__ == "__main__":
    main()
