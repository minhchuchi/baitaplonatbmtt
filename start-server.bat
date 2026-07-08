@echo off
title SecureChat Launcher
cd /d "%~dp0"

:: Kiem tra Node.js da duoc cai dat chua
where node >nul 2>&1
if %errorlevel% neq 0 (
  echo [ERROR] Node.js chua duoc cai dat hoac chua duoc them vao PATH!
  echo Vui long tai va cai dat Node.js tai https://nodejs.org/ truoc khi chay.
  pause
  exit
)

:: Cai dat dependencies neu chua co node_modules
if not exist "node_modules" (
  echo [INIT] Dang cai thu vien, vui long cho...
  call npm install
)

:: Chay server
start "SecureChat Server" cmd /k "node server.js"

:: Cho 3 giay de server khoi dong
timeout /t 3 /nobreak >nul

:: Mo trinh duyet
start "" "http://localhost:3000"

exit