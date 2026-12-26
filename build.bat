@echo off
rem Builds GlowTrail.exe into this folder. Needs Blood (https://github.com/anomalyco/blood).
setlocal
cd /d "%~dp0"
if not exist build mkdir build

rem Puts the C runtime of Microsoft into the program, so that it runs on a PC without the Visual C++ Redistributable.
set "CCC_OVERRIDE_OPTIONS=# s/-lmsvcrt/-llibcmt/ s/-lucrt/-llibucrt/ s/-lvcruntime/-llibvcruntime/"

blood build --release -o build\compiled.exe
if errorlevel 1 goto failed

rem Puts in the icon and the version.
for /f "tokens=2 delims=: " %%v in ('findstr /b /c:"    version:" package.blood') do set "VERSION=%%~v"
cd tools\finish
blood build --release -o ..\..\build\finish.exe
if errorlevel 1 goto failed
cd ..\..
build\finish.exe build\compiled.exe build\GlowTrail.exe %VERSION%
if errorlevel 1 goto failed

copy /y build\GlowTrail.exe GlowTrail.exe >nul
if errorlevel 1 (
  echo.
  echo GlowTrail.exe is in use. Quit it from its icon in the notification area and try again.
  if not defined GLOWTRAIL_NO_PAUSE pause
  exit /b 1
)
echo.
echo Done: %~dp0GlowTrail.exe
exit /b 0

:failed
echo.
echo The build has failed.
if not defined GLOWTRAIL_NO_PAUSE pause
exit /b 1
