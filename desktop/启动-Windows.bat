@echo off
setlocal
set "F=%~dp0game-box.html"
set "U=file:///%F:\=/%"
set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
set "EDGE86=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
set "CHR=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
set "CHR86=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if exist "%EDGE%" start "" "%EDGE%" --app="%U%" & exit /b
if exist "%EDGE86%" start "" "%EDGE86%" --app="%U%" & exit /b
if exist "%CHR%" start "" "%CHR%" --app="%U%" & exit /b
if exist "%CHR86%" start "" "%CHR86%" --app="%U%" & exit /b
start "" "%F%"
