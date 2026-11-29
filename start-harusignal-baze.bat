@echo off
rem HaruSignal: one-click start with the Baze GPT-6 Luna API (needs an API key)
cd /d "%~dp0"
title HaruSignal Baze server
where node >nul 2>nul || (echo Node.js is not installed. Install Node.js 24 from https://nodejs.org and try again. & pause & exit /b 1)
if not exist ".env.baze.local" (
  echo BAZE_API_KEY=> ".env.baze.local"
  echo [!] .env.baze.local was created. Put your key after BAZE_API_KEY= , save, and run this file again.
  start "" notepad ".env.baze.local"
  pause
  exit /b 1
)
findstr /r /c:"BAZE_API_KEY=." ".env.baze.local" >nul || (
  echo [!] .env.baze.local has no key. Write BAZE_API_KEY=your_key on one line, save, and run this file again.
  start "" notepad ".env.baze.local"
  pause
  exit /b 1
)
if not exist "node_modules\expo-notifications" (
  echo [1/3] Installing packages...
  call npm.cmd ci || goto fail
)
echo [2/3] Building web app...
call npm.cmd run build:web || goto fail
start "" cmd /c "timeout /t 4 >nul & start http://127.0.0.1:8084/"
echo [3/3] Starting the Baze GPT-6 Luna server.
echo.
echo Open http://127.0.0.1:8084/  -  close this window to stop the app.
echo Every chat reply, diary comment and new signal uses your Baze credits.
call npm.cmd run serve:baze
goto end
:fail
echo.
echo Something went wrong. Check the messages above, or see TEAM_SETUP.md.
pause
:end
