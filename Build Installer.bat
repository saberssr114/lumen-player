@echo off
setlocal
title Build Lumen Installer
cd /d "%~dp0"

set "NODE_DIR=C:\Users\2026\AppData\Local\Temp\opencode\node"
set "NODE_EXE="
set "NPM_CMD="

where node >nul 2>nul
if not errorlevel 1 set "NODE_EXE=node"

if not defined NODE_EXE if exist "%NODE_DIR%\node.exe" set "NODE_EXE=%NODE_DIR%\node.exe"
if not defined NODE_EXE if exist "%ProgramFiles%\nodejs\node.exe" set "NODE_EXE=%ProgramFiles%\nodejs\node.exe"
if not defined NODE_EXE if exist "%ProgramFiles(x86)%\nodejs\node.exe" set "NODE_EXE=%ProgramFiles(x86)%\nodejs\node.exe"

if not defined NODE_EXE (
  echo.
  echo Node.js was not found.
  echo Install Node.js 20+ from https://nodejs.org and run this again.
  echo.
  pause
  exit /b 1
)

where npm.cmd >nul 2>nul
if not errorlevel 1 set "NPM_CMD=npm.cmd"

if not defined NPM_CMD if exist "%NODE_DIR%\npm.cmd" (
  set "PATH=%NODE_DIR%;%PATH%"
  set "NPM_CMD=%NODE_DIR%\npm.cmd"
)

echo Building Lumen installer...
echo.

if defined NPM_CMD (
  call "%NPM_CMD%" run dist
  if errorlevel 1 goto fail
) else (
  echo npm was not found; using the project's local build tools directly.
  echo.
  powershell -NoProfile -ExecutionPolicy Bypass -File scripts\build-media-bridge.ps1
  if errorlevel 1 goto fail
  "%NODE_EXE%" node_modules\typescript\bin\tsc --noEmit -p tsconfig.node.json
  if errorlevel 1 goto fail
  "%NODE_EXE%" node_modules\typescript\bin\tsc --noEmit -p tsconfig.web.json
  if errorlevel 1 goto fail
  "%NODE_EXE%" node_modules\electron-vite\bin\electron-vite.js build
  if errorlevel 1 goto fail
  "%NODE_EXE%" node_modules\electron-builder\cli.js --win nsis --x64
  if errorlevel 1 goto fail
)

echo.
echo Done! Installer: release\Lumen-Setup-1.0.0.exe
echo.
if exist "%~dp0release" start "" "%~dp0release"
pause
exit /b 0

:fail
echo.
echo The build failed. See the messages above.
echo.
pause
exit /b 1
