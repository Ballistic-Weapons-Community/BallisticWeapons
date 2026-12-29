# Release tools

Three files make and check a BW release:

- `mkrelease.py CONFIG` builds a git ref and writes the download zips (about 2 minutes).
- `Install BW.bat` is the installer that goes into every zip.
- `testinstall.py CONFIG` runs the installer through 10 cases on scratch game folders (under a minute).

## Making a release

1. Copy `release_2.9.1.json` to `release_<version>.json`. Set `version`, `ref` (a tag is best), `gamedir` (a game
   with BW installed), `out` (where the build and zips go, about 3 GB), `base_zip` and `base_version` (the last
   Complete zip), `archive_zip`, and `assets` (art files that changed since then, taken from `gamedir`). The build
   uses `Tools/CompileCheck.ps1`; set `compilecheck` in the config to use another copy.
2. `python Tools/Release/mkrelease.py Tools/Release/release_<version>.json`
3. `python Tools/Release/testinstall.py Tools/Release/release_<version>.json` must say every case passed.
4. Upload the zips in `OUT/dist` with `checksums.txt`.

`--skip-build` zips the last build again (after changing the installer or the config). `--redirect` also writes
`BW_<ver>_ServerRedirect.zip` with a .uz2 of every package (takes several minutes).

What the build does differently from a plain `UCC make`:
- It builds from `git archive` of the ref, so uncommitted files never get in. `BW-install/build.txt` in each zip
  names the commit.
- CompileCheck deletes the BW `.u` and `.ucl` files first. `UCC make` only ever adds to an old `.ucl`, so a removed
  or CacheExempt weapon (the Wendigo) would otherwise stay listed in the weapon menus.
- The `.int` files come fresh from `UCC dumpint`.
- Packages in subfolders of the repo (`Server mutators/BWInteractions3`) are listed in `extra_packages`.

## The zips

| Zip | Holds | Needs |
| --- | --- | --- |
| Complete | everything for a clean install (base release + new packages + changed art) | nothing |
| Update_from_<base> | only files that changed since the base release | three unchanged art files of the base release (md5 checked) |
| ArchivePack | the Archive pack art and its packages rebuilt for this release | this release's BCoreProV55.u and BallisticProV55.u (md5 checked) |
| ServerRedirect | .uz2 of every package (`--redirect`) | |

None of them ships `BallisticProV55.ini`, `GunGameBW.ini` or `BWCache.ini`: the game writes them from the defaults.

## What Install BW.bat does

`Install BW.bat` (menu), or `Install BW.bat install|check|uninstall [GAMEDIR] [/y]`.

- Finds the game: the folder given, its own folder, the registry (retail, Steam libraries), GOG defaults, or asks.
- Warns on OldUnreal 3374 and when the ECE bonus pack (`System\OnslaughtBP.u`) is missing.
- Refuses when `needs.md5` files are missing or different, or when UT2004/UCC runs from that game folder.
- Moves every file it replaces (and `remove.txt` files) to `UT2004\BW_Backups\<old version>_<time>`, tagged with a
  `.info` file. Files that already match stay, so a reinstall moves nothing.
- Moves the `reset.txt` settings files aside once when the BW version changes (not for the Archive pack).
- Copies, then checks every file's md5 and writes `System\BWVersion.ini`.
- `check` prints the installed version and a RESULT line for bug reports.
- `uninstall` moves the package's files to `BW_Backups\uninstalled_...` and offers to put back the backup made by
  the same package's install.
- Run from inside the game folder (zip dragged into the game) it only verifies.
- Nothing is deleted.

Keep the bat in CRLF line endings. Edit it with a tool that keeps them, then run `testinstall.py --bat` before
zipping again.
