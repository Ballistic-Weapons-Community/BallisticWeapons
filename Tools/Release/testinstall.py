"""testinstall.py: test Install BW.bat and the release zips on scratch game folders.

    python Tools/Release/testinstall.py Tools/Release/release_2.9.1.json
    python Tools/Release/testinstall.py CONFIG --bat "Tools/Release/Install BW.bat"   (test an edited installer)

It needs the zips mkrelease.py made (OUT/dist) and the base release zip from the config. Everything happens in
OUT/testinstall: fake game folders (a dummy System\\UT2004.exe and OnslaughtBP.u, plus the base release unpacked
where a case needs it) and the unpacked zips. No game is started.

Cases:
  update        the Update zip over the base release: exit 0, every file checks out, BWVersion.ini written,
                the replaced files and the old settings files are in BW_Backups\\<old>_<time> (with a .info tag)
  check         "check" mode on that game says RESULT: OK
  reinstall     the Update zip again: settings files of the same version are left alone
  archive       the Archive pack on top: files check out, BWVersion.ini unchanged
  uninstall-ar  uninstalling the Archive pack takes its files out and puts back only its own backup
  uninstall     uninstalling the Update puts the base release's files back (md5 equal to the base zip)
  nobase        the Update zip on a game without the base release: exit 1, nothing copied
  complete      the Complete zip on an empty game: every file checks out
  inside        the Complete zip unpacked into the game folder itself, installer run from there: verifies only
  archive-nobase the Archive pack on a game without this release: exit 1

The game folders are plain folders (no junctions), so each run starts by deleting OUT/testinstall.
"""
import argparse
import hashlib
import json
import os
import shutil
import subprocess
import sys
import zipfile

CHUNK = 1 << 20


def md5(p):
    h = hashlib.md5()
    with open(p, "rb") as f:
        for b in iter(lambda: f.read(CHUNK), b""):
            h.update(b)
    return h.hexdigest()


def unzip(z, dest, skip_settings=False):
    with zipfile.ZipFile(z) as zf:
        for i in zf.infolist():
            if skip_settings and i.filename.lower().endswith(".ini"):
                continue
            zf.extract(i, dest)


def fake_game(path, base_zip=None):
    os.makedirs(os.path.join(path, "System"), exist_ok=True)
    for n in ("UT2004.exe", "OnslaughtBP.u"):
        open(os.path.join(path, "System", n), "wb").write(b"dummy")
    if base_zip:
        unzip(base_zip, path)


def run(bat, *args):
    r = subprocess.run(["cmd", "/c", "call", bat] + list(args), capture_output=True, text=True,
                       stdin=subprocess.DEVNULL, errors="replace")
    return r.returncode, r.stdout + r.stderr


class Tests:
    def __init__(self):
        self.results = []

    def check(self, name, ok, detail=""):
        self.results.append((name, ok, detail))
        print("%-5s %s %s" % ("PASS" if ok else "FAIL", name, detail), flush=True)


def files_of(pkg):
    out = {}
    for line in open(os.path.join(pkg, "BW-install", "files.md5")):
        h, rel = line.strip().split(" ", 1)
        out[rel] = h
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("config")
    ap.add_argument("--bat", help="put this Install BW.bat into the unpacked zips instead of the zipped one")
    a = ap.parse_args()
    cfg = json.load(open(a.config))
    ver = cfg["version"]
    dist = os.path.join(cfg["out"], "dist")
    root = os.path.join(cfg["out"], "testinstall")
    if os.path.isdir(root):
        shutil.rmtree(root)  # plain files made by this tool only
    os.makedirs(root)
    zips = {"complete": "BW_%s_Complete.zip" % ver, "update": "BW_%s_Update_from_%s.zip" % (ver, cfg["base_version"]),
            "archive": "BW_%s_ArchivePack.zip" % ver}
    pkg = {}
    for k, z in zips.items():
        pkg[k] = os.path.join(root, "pkg_" + k)
        unzip(os.path.join(dist, z), pkg[k])
        if a.bat:
            shutil.copy(a.bat, os.path.join(pkg[k], "Install BW.bat"))
    bat = {k: os.path.join(p, "Install BW.bat") for k, p in pkg.items()}
    t = Tests()
    base = cfg["base_zip"]
    with zipfile.ZipFile(base) as bz:
        base_names = [i.filename for i in bz.infolist() if not i.is_dir()]

    # update over the base release, with a changed settings file to see it reset
    g = os.path.join(root, "game_base")
    fake_game(g, base)
    ini = os.path.join(g, "System", "BallisticProV55.ini")
    open(ini, "a").write("\n; user change\n")
    code, out = run(bat["update"], "install", g, "/y")
    bk = os.path.join(g, "BW_Backups")
    dirs = sorted(d for d in os.listdir(bk) if os.path.isdir(os.path.join(bk, d))) if os.path.isdir(bk) else []
    t.check("update: exit 0 and Done", code == 0 and "Done:" in out, "exit %d" % code)
    bad = [r for r, h in files_of(pkg["update"]).items() if not os.path.exists(os.path.join(g, r)) or md5(os.path.join(g, r)) != h]
    t.check("update: files match", not bad, str(bad[:3]))
    vi = os.path.join(g, "System", "BWVersion.ini")
    t.check("update: BWVersion.ini", os.path.exists(vi) and open(vi).read().startswith("V" + ver))
    t.check("update: one backup with .info", len(dirs) == 1 and os.path.exists(os.path.join(bk, dirs[0] + ".info")), str(dirs))
    if dirs:
        b0 = os.path.join(bk, dirs[0])
        t.check("update: settings reset", os.path.exists(os.path.join(b0, "System", "BallisticProV55.ini")) and not os.path.exists(ini))
        t.check("update: replaced files backed up", os.path.exists(os.path.join(b0, "System", "BallisticProV55.u")))

    code, out = run(bat["update"], "check", g)
    t.check("check: RESULT OK", "RESULT: OK" in out, out.strip().splitlines()[-2] if out.strip() else "")

    open(ini, "w").write("; settings of 2.9.1\n")
    code, out = run(bat["update"], "install", g, "/y")
    t.check("reinstall: exit 0, settings kept", code == 0 and os.path.exists(ini) and "2.9.1" in open(ini).read(), "exit %d" % code)

    code, out = run(bat["archive"], "install", g, "/y")
    bad = [r for r, h in files_of(pkg["archive"]).items() if not os.path.exists(os.path.join(g, r)) or md5(os.path.join(g, r)) != h]
    t.check("archive: exit 0, files match", code == 0 and not bad, "exit %d %s" % (code, bad[:3]))
    t.check("archive: BWVersion.ini unchanged", open(vi).read().startswith("V" + ver))

    code, out = run(bat["archive"], "uninstall", g, "/y")
    gone = all(not os.path.exists(os.path.join(g, r)) for r in files_of(pkg["archive"]))
    still = all(os.path.exists(os.path.join(g, r)) for r in files_of(pkg["update"]))
    t.check("uninstall-ar: archive files out, update files kept", code == 0 and gone and still, "exit %d" % code)

    code, out = run(bat["update"], "uninstall", g, "/y")
    with zipfile.ZipFile(base) as bz:
        wrong = []
        for r in files_of(pkg["update"]):
            rel = r.replace("\\", "/")
            if rel in base_names:
                p = os.path.join(g, r)
                if not os.path.exists(p) or md5(p) != hashlib.md5(bz.read(rel)).hexdigest():
                    wrong.append(rel)
    t.check("uninstall: base release files back", code == 0 and not wrong and "Put back." in out, "exit %d %s" % (code, wrong[:3]))

    g2 = os.path.join(root, "game_empty")
    fake_game(g2)
    code, out = run(bat["update"], "install", g2, "/y")
    t.check("nobase: refused", code == 1 and "Missing:" in out and not os.path.exists(os.path.join(g2, "System", "BallisticProV55.u")), "exit %d" % code)
    code, out = run(bat["archive"], "install", g2, "/y")
    t.check("archive-nobase: refused", code == 1 and not os.path.exists(os.path.join(g2, "System", "BWBP_APC_Pro.u")), "exit %d" % code)

    code, out = run(bat["complete"], "install", g2, "/y")
    t.check("complete: exit 0 and Done", code == 0 and "Done:" in out, "exit %d" % code)
    code, out = run(bat["complete"], "check", g2)
    t.check("complete: check OK", "RESULT: OK" in out)

    g3 = os.path.join(root, "game_inside")
    fake_game(g3)
    unzip(os.path.join(dist, zips["complete"]), g3)
    if a.bat:
        shutil.copy(a.bat, os.path.join(g3, "Install BW.bat"))
    code, out = run(os.path.join(g3, "Install BW.bat"), "install", "/y")
    t.check("inside: verifies, no backup", code == 0 and "already in the UT2004 folder" in out
            and not os.path.isdir(os.path.join(g3, "BW_Backups")), "exit %d" % code)

    fails = [r for r in t.results if not r[1]]
    print("\n%d of %d passed" % (len(t.results) - len(fails), len(t.results)))
    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    main()
