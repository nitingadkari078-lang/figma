@echo off
setlocal
set "PORTABLE_NODE=%LOCALAPPDATA%\Programs\nodejs\node-v26.15.1-win-x64"
if exist "%PORTABLE_NODE%\node.exe" (
  set "PATH=%PORTABLE_NODE%;%PATH%"
)

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js was not found. Please install Node.js LTS from https://nodejs.org/
  pause
  exit /b 1
)

if not exist "node_modules" (
  echo Installing dependencies...
  call npm install
  if errorlevel 1 (
    echo npm install failed.
    pause
    exit /b 1
  )
)

echo Starting SDG Alignment ^& Societal Impact Platform...
echo Frontend: http://localhost:5173
echo Backend API: http://localhost:3001
call npm run dev:all
