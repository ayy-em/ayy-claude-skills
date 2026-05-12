@echo off
setlocal EnableExtensions EnableDelayedExpansion

rem Symlink (junction / hardlink) this repo's CLAUDE.md, agents/, skills/, commands/ into another project.
rem Uses mklink /J for directories (no admin on typical setups) and mklink /H for CLAUDE.md
rem when source and dest are on the same volume. No PowerShell.
rem
rem Usage (from the destination repo):
rem   ..\ayy-claude-skills\scripts\symlink.cmd
rem Optional arg: destination directory (default: %%CD%%)

set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%..") do set "SOURCE_ROOT=%%~fI"

if "%~1"=="" (set "DEST=%CD%") else set "DEST=%~f1"

if not exist "%DEST%" (
  echo error: destination not found: %DEST%
  exit /b 1
)

set "CLAUDE_DST=%DEST%\CLAUDE.md"

if not exist "%SOURCE_ROOT%\CLAUDE.md" (
  echo skip ^(missing in skills repo^): CLAUDE.md
) else (
  if exist "%CLAUDE_DST%" (
    echo error: %CLAUDE_DST% already exists; remove or move it first.
    exit /b 1
  )
  for %%I in ("%SOURCE_ROOT%\CLAUDE.md") do set "SRC_VOL=%%~dI"
  for %%I in ("%CLAUDE_DST%") do set "DST_VOL=%%~dI"
  if /i not "!SRC_VOL!"=="!DST_VOL!" (
    echo error: CLAUDE.md hardlink needs source and dest on the same drive ^(!SRC_VOL! vs !DST_VOL!^).
    echo       Put both repos on one drive, or copy CLAUDE.md manually.
    exit /b 1
  )
  mklink /H "%CLAUDE_DST%" "%SOURCE_ROOT%\CLAUDE.md" >nul
  if errorlevel 1 (
    echo error: mklink /H failed for CLAUDE.md
    exit /b 1
  )
  echo linked %CLAUDE_DST% -^> %SOURCE_ROOT%\CLAUDE.md ^(hard link^)
)

if not exist "%DEST%\.claude\" mkdir "%DEST%\.claude"

call :link_dir "%SOURCE_ROOT%\agents" "%DEST%\.claude\agents" agents
if errorlevel 1 exit /b 1
call :link_dir "%SOURCE_ROOT%\skills" "%DEST%\.claude\skills" skills
if errorlevel 1 exit /b 1
call :link_dir "%SOURCE_ROOT%\commands" "%DEST%\.claude\commands" commands
if errorlevel 1 exit /b 1

exit /b 0

:link_dir
set "SRC_DIR=%~1"
set "DST_DIR=%~2"
set "LABEL=%~3"
if not exist "!SRC_DIR!" (
  echo skip ^(missing in skills repo^): %LABEL%
  exit /b 0
)
if exist "!DST_DIR!" (
  echo error: !DST_DIR! already exists; remove it first.
  exit /b 1
)
mklink /J "!DST_DIR!" "!SRC_DIR!" >nul
if errorlevel 1 (
  echo error: mklink /J failed for %LABEL%
  exit /b 1
)
echo linked !DST_DIR! -^> !SRC_DIR! ^(junction^)
exit /b 0
