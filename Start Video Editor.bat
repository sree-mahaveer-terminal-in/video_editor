@echo off
rem Double-click: opens the editor in its own window (Google Chrome, else Microsoft Edge).
set "PAGE=file:///%~dp0video_editor.html"
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe" >nul 2>nul && (start "" chrome --app="%PAGE%" & exit /b)
reg query "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe" >nul 2>nul && (start "" chrome --app="%PAGE%" & exit /b)
start "" msedge --app="%PAGE%"
