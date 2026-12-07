@echo off
setlocal
title Lumen
cd /d "%~dp0"

set "APP="

if exist "%~dp0release\win-unpacked\Lumen.exe" set "APP=%~dp0release\win-unpacked\Lumen.exe"
if not defined APP if exist "%LOCALAPPDATA%\Programs\Lumen\Lumen.exe" set "APP=%LOCALAPPDATA%\Programs\Lumen\Lumen.exe"
if not defined APP if exist "%ProgramFiles%\Lumen\Lumen.exe" set "APP=%ProgramFiles%\Lumen\Lumen.exe"
if not defined APP if exist "%ProgramFiles(x86)%\Lumen\Lumen.exe" set "APP=%ProgramFiles(x86)%\Lumen\Lumen.exe"

if defined APP (
  start "" "%APP%"
  exit /b 0
)

if exist "%~dp0node_modules\electron\dist\electron.exe" if exist "%~dp0out\main\index.js" (
  echo Lumen has not been packaged yet. Starting the development build...
  start "" "%~dp0node_modules\electron\dist\electron.exe" "%~dp0"
  exit /b 0
)

echo.
echo Lumen is not built yet.
echo.
echo Double-click "Build Installer.bat" to build it first.
echo.
pause
