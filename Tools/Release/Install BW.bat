@echo off
rem ==========================================================================
rem  Install BW.bat - installs, checks or removes this Ballistic Weapons package
rem
rem  Double click it, or run it from a command prompt:
rem    "Install BW.bat"                         menu (install / check / uninstall)
rem    "Install BW.bat" install [GAMEDIR] [/y]  install into the UT2004 folder
rem    "Install BW.bat" check   [GAMEDIR]       check the installed files only
rem    "Install BW.bat" uninstall [GAMEDIR] [/y] take this package's files out
rem  /y answers yes to every question (for scripts).
rem
rem  What it reads, from the BW-install folder next to it (made by mkrelease.py):
rem    version.txt  line 1: version, line 2: package kind (complete, update,
rem                 archive), line 3: build date
rem    files.md5    "md5 relative\path" for every file this package installs
rem    needs.md5    files that must already be installed, with their md5
rem                 (update: the base release's art; archive: this release's core)
rem    remove.txt   files from older releases to take out of the game
rem    reset.txt    settings files moved aside when the BW version changes
rem
rem  Nothing is deleted: every file it replaces or takes out is MOVED to
rem  UT2004\BW_Backups\<old version>_<date and time>.
rem ==========================================================================
setlocal EnableExtensions EnableDelayedExpansion
title Ballistic Weapons installer

set "PKG=%~dp0"
if "%PKG:~-1%"=="\" set "PKG=%PKG:~0,-1%"
set "META=%PKG%\BW-install"
set "AUTO="
set "MODE="
set "GAME="

for %%a in (%*) do (
	if /i "%%~a"=="/y" ( set "AUTO=1" ) else if /i "%%~a"=="install" ( set "MODE=install"
	) else if /i "%%~a"=="check" ( set "MODE=check"
	) else if /i "%%~a"=="uninstall" ( set "MODE=uninstall"
	) else ( set "GAME=%%~a" )
)

if not exist "%META%\files.md5" (
	echo The BW-install folder is missing next to this file.
	echo Unzip the whole download first, then run Install BW.bat from there.
	goto :fail
)
set "VERSION=" & set "KIND=" & set "BUILT="
set /a n=0
for /f "usebackq delims=" %%l in ("%META%\version.txt") do (
	set /a n+=1
	if !n!==1 set "VERSION=%%l"
	if !n!==2 set "KIND=%%l"
	if !n!==3 set "BUILT=%%l"
)
set /a FILECOUNT=0
for /f "usebackq tokens=1,*" %%a in ("%META%\files.md5") do set /a FILECOUNT+=1

echo.
echo  Ballistic Weapons %VERSION%  (%KIND% package, %FILECOUNT% files, built %BUILT%)
echo  ----------------------------------------------------------------
echo.

if not defined MODE (
	if defined AUTO ( set "MODE=install" ) else (
		echo   1  Install
		echo   2  Check the installed files
		echo   3  Uninstall this package
		echo.
		choice /c 123 /n /m "Pick 1, 2 or 3: "
		if errorlevel 3 ( set "MODE=uninstall" ) else if errorlevel 2 ( set "MODE=check" ) else ( set "MODE=install" )
		echo.
	)
)

call :findgame
if not defined GAME goto :fail
echo  UT2004 folder: %GAME%
call :engine
echo.

if /i "%MODE%"=="check" goto :check
call :notrunning || goto :fail
if /i "%MODE%"=="uninstall" goto :uninstall
goto :install

rem --------------------------------------------------------------------------
:install
if /i "%ENGINE%"=="3374" (
	echo  This is OldUnreal patch 3374. BW is made for 3369 ECE and 3374 is not
	echo  fully supported yet.
	call :ask "Install anyway" || goto :cancel
)
if /i "%ENGINE%"=="3369" if not exist "%GAME%\System\OnslaughtBP.u" (
	echo  The ECE bonus pack seems to be missing ^(no System\OnslaughtBP.u^). BW needs
	echo  UT2004 3369 with the ECE bonus pack.
	call :ask "Install anyway" || goto :cancel
)

rem The files this package needs already installed (update and archive packages).
set "MISSING=0"
if exist "%META%\needs.md5" for /f "usebackq tokens=1,*" %%a in ("%META%\needs.md5") do (
	if not exist "%GAME%\%%b" (
		echo  Missing: %%b
		set "MISSING=1"
	) else (
		call :md5 "%GAME%\%%b"
		if /i not "!HASH!"=="%%a" (
			echo  Different version: %%b
			set "MISSING=1"
		)
	)
)
if "%MISSING%"=="1" (
	echo.
	if /i "%KIND%"=="archive" (
		echo  The Archive pack needs Ballistic Weapons %VERSION% installed first.
	) else (
		echo  This update needs the release before it installed first. Get the
		echo  Complete download instead: it has everything.
	)
	goto :fail
)

set "SAME=0"
if /i "%PKG%"=="%GAME%" set "SAME=1"

set "OLDVER=previous"
if exist "%GAME%\System\BWVersion.ini" for /f "usebackq tokens=1" %%v in ("%GAME%\System\BWVersion.ini") do if "!OLDVER!"=="previous" set "OLDVER=%%v"
set "OLDVER=%OLDVER:/=-%"
call :stamp
set "BK=%GAME%\BW_Backups\%OLDVER%_%STAMP%"

if "%SAME%"=="1" (
	echo  This package is already in the UT2004 folder ^(the folders were dragged in^),
	echo  so there is nothing to copy and no backup was made. Checking the files.
	goto :afterCopy
)

call :ask "Install BW %VERSION% into this folder" || goto :cancel
echo.
echo  Moving the files it replaces to %BK%
set /a moved=0
rem Files that already match stay where they are (a reinstall moves and copies nothing).
for /f "usebackq tokens=1,*" %%a in ("%META%\files.md5") do (
	if exist "%GAME%\%%b" (
		call :md5 "%GAME%\%%b"
		if /i not "!HASH!"=="%%a" ( call :backup "%%b" & set /a moved+=1 )
	)
)
if exist "%META%\remove.txt" for /f "usebackq delims=" %%r in ("%META%\remove.txt") do (
	if exist "%GAME%\%%r" ( call :backup "%%r" & set /a moved+=1 & echo   taken out: %%r )
)
rem Settings are reset once when the BW version changes (not for the Archive pack).
if /i not "%KIND%"=="archive" if /i not "%OLDVER%"=="V%VERSION%" if exist "%META%\reset.txt" (
	for /f "usebackq delims=" %%r in ("%META%\reset.txt") do (
		if exist "%GAME%\%%r" ( call :backup "%%r" & set /a moved+=1 & echo   settings reset: %%r )
	)
)
echo  %moved% files moved to the backup.
if exist "%BK%" > "%BK%.info" echo V%VERSION% %KIND%

echo  Copying the new files...
set "COPYFAIL=0"
for /f "usebackq tokens=1,*" %%a in ("%META%\files.md5") do if not exist "%GAME%\%%b" (
	for %%d in ("%GAME%\%%b") do if not exist "%%~dpd" mkdir "%%~dpd"
	copy /y /b "%PKG%\%%b" "%GAME%\%%b" >nul 2>&1 || ( echo   could not copy %%b & set "COPYFAIL=1" )
)
if "%COPYFAIL%"=="1" (
	echo.
	echo  Some files could not be copied. Is the game or a server still open, or is
	echo  the folder read-only ^(Program Files needs "Run as administrator"^)?
	echo  Your old files are in !BK!
	goto :fail
)

:afterCopy
call :verify
if not "%BAD%"=="0" (
	echo.
	echo  %BAD% files are missing or wrong. Run the installer again.
	goto :fail
)
if /i not "%KIND%"=="archive" (
	> "%GAME%\System\BWVersion.ini" echo V%VERSION% %BUILT%
)
echo.
echo  Done: Ballistic Weapons %VERSION% is installed and all %FILECOUNT% files check out.
if "%SAME%"=="0" if exist "%BK%" echo  Your old files are in %BK%
goto :end

rem --------------------------------------------------------------------------
:check
set "INSTVER=none"
if exist "%GAME%\System\BWVersion.ini" set /p INSTVER=<"%GAME%\System\BWVersion.ini"
echo  Installed BW version: %INSTVER%
echo  Engine: %ENGINE%
call :verify
echo.
if "%BAD%"=="0" (
	echo  RESULT: OK, all %FILECOUNT% files of BW %VERSION% %KIND% are installed and match.
) else (
	echo  RESULT: %BAD% of %FILECOUNT% files are missing or different ^(listed above^).
)
echo  Paste these lines into a bug report so we know which build you run.
goto :end

rem --------------------------------------------------------------------------
:uninstall
call :ask "Take the BW %VERSION% %KIND% files out of %GAME%" || goto :cancel
call :stamp
set "BK=%GAME%\BW_Backups\uninstalled_V%VERSION%_%STAMP%"
set /a moved=0
for /f "usebackq tokens=1,*" %%a in ("%META%\files.md5") do (
	if exist "%GAME%\%%b" ( call :backup "%%b" & set /a moved+=1 )
)
if /i not "%KIND%"=="archive" (
	if exist "%META%\reset.txt" for /f "usebackq delims=" %%r in ("%META%\reset.txt") do (
		if exist "%GAME%\%%r" ( call :backup "%%r" & set /a moved+=1 )
	)
	if exist "%GAME%\System\BallisticPreferences.ini" ( call :backup "System\BallisticPreferences.ini" & set /a moved+=1 )
	if exist "%GAME%\System\BWVersion.ini" ( call :backup "System\BWVersion.ini" & set /a moved+=1 )
)
echo  %moved% files moved to %BK%
echo  ^(delete that folder when you don't need them any more^)

rem Offer the newest backup this package's install made (Install BW.bat tags each one in a .info file).
set "LAST="
for /f "delims=" %%d in ('dir /b /ad /o-d "%GAME%\BW_Backups" 2^>nul ^| findstr /v /b /i "uninstalled_"') do (
	if not defined LAST if exist "%GAME%\BW_Backups\%%d.info" findstr /b /i /x /c:"V%VERSION% %KIND%" "%GAME%\BW_Backups\%%d.info" >nul 2>&1 && set "LAST=%%d"
)
if defined LAST (
	echo.
	echo  The newest backup from an install is BW_Backups\%LAST%
	call :ask "Put those files back" && (
		robocopy "%GAME%\BW_Backups\%LAST%" "%GAME%" /E /MOVE /R:1 /W:1 /NFL /NDL /NJH /NJS /NP >nul
		if errorlevel 8 ( echo  Putting them back failed. They are still in BW_Backups\!LAST! ) else ( echo  Put back. & del "%GAME%\BW_Backups\!LAST!.info" 2>nul & rd "%GAME%\BW_Backups\!LAST!" 2>nul )
	)
)
goto :end

rem ==========================================================================
rem  helpers
rem ==========================================================================

:findgame
rem 1. a folder given on the command line, 2. the folder this file is in,
rem 3. the registry (retail and GOG installs, Steam libraries), 4. ask.
if defined GAME (
	if exist "%GAME%\System\UT2004.exe" exit /b 0
	echo  No System\UT2004.exe in "%GAME%".
	set "GAME="
)
if exist "%PKG%\System\UT2004.exe" ( set "GAME=%PKG%" & exit /b 0 )
set "FOUND="
for %%k in ("HKLM\SOFTWARE\Unreal Technology\Installed Apps\UT2004" "HKLM\SOFTWARE\WOW6432Node\Unreal Technology\Installed Apps\UT2004") do (
	for /f "tokens=2,*" %%a in ('reg query %%k /v Folder 2^>nul ^| findstr /i /c:"Folder"') do call :cand "%%b"
)
for /f "tokens=2,*" %%a in ('reg query "HKCU\Software\Valve\Steam" /v SteamPath 2^>nul ^| findstr /i /c:"SteamPath"') do set "STEAM=%%b"
if defined STEAM (
	set "STEAM=!STEAM:/=\!"
	call :cand "!STEAM!\steamapps\common\Unreal Tournament 2004"
	if exist "!STEAM!\steamapps\libraryfolders.vdf" for /f "tokens=1,*" %%a in ('findstr /i /c:"path" "!STEAM!\steamapps\libraryfolders.vdf"') do (
		set "LIB=%%~b"
		set "LIB=!LIB:\\=\!"
		call :cand "!LIB!\steamapps\common\Unreal Tournament 2004"
	)
)
for %%g in ("%ProgramFiles(x86)%\GOG Galaxy\Games\Unreal Tournament 2004" "C:\GOG Games\Unreal Tournament 2004" "C:\UT2004") do call :cand "%%~g"
if defined FOUND (
	echo  Found UT2004 in: !FOUND!
	call :ask "Use this folder" && ( set "GAME=!FOUND!" & exit /b 0 )
)
if defined AUTO (
	echo  UT2004 folder not found. Give it on the command line.
	exit /b 1
)
:askgame
echo.
set "GAME="
set /p "GAME=Paste your UT2004 folder (the one with System, Maps, Textures...): "
if not defined GAME exit /b 1
set "GAME=%GAME:"=%"
if "%GAME:~-1%"=="\" set "GAME=%GAME:~0,-1%"
if exist "%GAME%\System\UT2004.exe" exit /b 0
echo  No System\UT2004.exe in that folder.
goto :askgame

:cand
if defined FOUND exit /b 0
set "C=%~1"
if "%C:~-1%"=="\" set "C=%C:~0,-1%"
if exist "%C%\System\UT2004.exe" set "FOUND=%C%"
exit /b 0

:engine
set "ENGINE=3369"
if exist "%GAME%\System\Build.ini" findstr /i /c:"3374" "%GAME%\System\Build.ini" >nul 2>&1 && set "ENGINE=3374"
echo  Engine: %ENGINE%
exit /b 0

:notrunning
rem Only a UT2004.exe or UCC.exe started from this game folder holds its files.
set "RUN="
for /f "delims=" %%p in ('powershell -NoProfile -Command "Get-Process UT2004,UCC -ErrorAction SilentlyContinue ^| Where-Object { $_.Path -and $_.Path.StartsWith('!GAME!\', 'OrdinalIgnoreCase') } ^| Select-Object -First 1 -ExpandProperty Name" 2^>nul') do set "RUN=%%p"
if defined RUN goto :running
exit /b 0
:running
echo  UT2004 or a UCC server is running. Close it first, then run this again.
exit /b 1

:verify
rem Checks every file of files.md5 in the game folder. Sets BAD.
echo  Checking %FILECOUNT% files (big packages take a few seconds)...
set /a BAD=0
for /f "usebackq tokens=1,*" %%a in ("%META%\files.md5") do (
	if not exist "%GAME%\%%b" (
		echo   MISSING   %%b
		set /a BAD+=1
	) else (
		call :md5 "%GAME%\%%b"
		if /i not "!HASH!"=="%%a" (
			echo   DIFFERENT %%b
			set /a BAD+=1
		)
	)
)
exit /b 0

:md5
set "HASH="
for /f "skip=1 delims=" %%h in ('certutil -hashfile "%~1" MD5 2^>nul') do if not defined HASH set "HASH=%%h"
if defined HASH set "HASH=!HASH: =!"
exit /b 0

:backup
rem Moves GAME\%1 to BK\%1, keeping its folder.
for %%d in ("%BK%\%~1") do if not exist "%%~dpd" mkdir "%%~dpd"
move /y "%GAME%\%~1" "%BK%\%~1" >nul
exit /b 0

:stamp
set "STAMP="
for /f %%t in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd-HHmmss" 2^>nul') do set "STAMP=%%t"
if not defined STAMP set "STAMP=%RANDOM%%RANDOM%"
exit /b 0

:ask
if defined AUTO exit /b 0
choice /c YN /m " %~1"
if errorlevel 2 exit /b 1
exit /b 0

:cancel
echo  Nothing changed.
goto :end

:fail
echo.
echo  Stopped.
if not defined AUTO pause
endlocal
exit /b 1

:end
echo.
if not defined AUTO pause
endlocal
exit /b 0
