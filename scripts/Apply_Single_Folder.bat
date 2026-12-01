@echo off
setlocal enabledelayedexpansion
title Spider-Man Single Folder Icon Applier

echo ========================================================
echo   SPIDER-MAN FOLDER ICON PACK - WINDOWS APPLIER
echo ========================================================
echo.
set "TARGET_FOLDER=%~1"
if "%TARGET_FOLDER%"=="" (
    set /p "TARGET_FOLDER=Paste or drag the target folder path here: "
)
set "TARGET_FOLDER=%TARGET_FOLDER:"=%"

if not exist "%TARGET_FOLDER%\" (
    echo [ERROR] Folder not found: "%TARGET_FOLDER%"
    pause
    exit /b 1
)

echo.
echo Available .ico files in this pack:
echo --------------------------------------------------------
set COUNT=0
for /r "%~dp0..\ICO_Windows_Icons" %%F in (*.ico) do (
    set /a COUNT+=1
    set "ICO_!COUNT!=%%F"
    echo   [!COUNT!] %%~nxF  (%%~pF)
)
echo --------------------------------------------------------
echo.
set /p "CHOICE=Enter the number of the icon you want to apply (1-%COUNT%): "
set "SELECTED_ICO=!ICO_%CHOICE%!"

if "%SELECTED_ICO%"=="" (
    echo [ERROR] Invalid selection.
    pause
    exit /b 1
)

echo.
echo Applying "%SELECTED_ICO%" to "%TARGET_FOLDER%"...

set "INI_FILE=%TARGET_FOLDER%\desktop.ini"
if exist "%INI_FILE%" attrib -s -h -r "%INI_FILE%"

(
    echo [.ShellClassInfo]
    echo IconResource=%SELECTED_ICO%,0
    echo [ViewState]
    echo Mode=
    echo Vid=
    echo FolderType=Generic
) > "%INI_FILE%"

attrib +s +h "%INI_FILE%"
attrib +r "%TARGET_FOLDER%"

echo.
echo [SUCCESS] Icon applied! Refresh File Explorer (F5) to see it.
pause
