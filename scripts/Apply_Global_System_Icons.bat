@echo off
setlocal
title Spider-Man Global Folder Icon Installer

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Please right-click this script and select "Run as administrator".
    pause
    exit /b 1
)

set "ICO_DIR=%~dp0..\ICO_Windows_Icons"

echo Select global folder icon style:
echo   [1] 2D Flat Style (Empty Flap + Open with Documents)
echo   [2] 3D Perspective Style (Closed 3D + Open 3D with Files)
set /p "STYLE=Enter 1 or 2: "

if "%STYLE%"=="2" (
    set "CLOSED_ICO=%ICO_DIR%\03_3D_Perspective\01_Closed_3D_Angled_Right.ico"
    set "OPEN_ICO=%ICO_DIR%\03_3D_Perspective\02_Open_3D_With_Files.ico"
) else (
    set "CLOSED_ICO=%ICO_DIR%\02_2D_Flat_Styles\05_Empty_Back_Flap.ico"
    set "OPEN_ICO=%ICO_DIR%\02_2D_Flat_Styles\02_Open_With_Documents.ico"
)

reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Shell Icons" /v 3 /t REG_SZ /d "%CLOSED_ICO%,0" /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Shell Icons" /v 4 /t REG_SZ /d "%OPEN_ICO%,0" /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v IconsOnly /t REG_DWORD /d 1 /f

ie4uinit.exe -show
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe

echo.
echo [SUCCESS] System-wide folder icons updated!
pause
