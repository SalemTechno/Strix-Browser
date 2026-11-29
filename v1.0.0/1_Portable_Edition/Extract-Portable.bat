@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

echo ====================================================================
echo   Strix Browser v1.0.0 - Portable Edition Extractor (SalemTechno)
echo   100%% Free Forever ^| www.salemtechno.com ^| 01000920353
echo ====================================================================
echo.

set "BASE=StrixBrowser-Portable-1.0.0-x64.zip"

for %%P in (001 002 003 004 005 006 007 008 009 010) do (
    if not exist "%BASE%.%%P" (
        echo [ERROR] Missing file: %BASE%.%%P
        echo Please download ALL 10 parts (.001 through .010^) into the same folder first.
        echo Or download the single-file ZIP directly from GitHub Releases:
        echo https://github.com/SalemTechno/Strix-Browser/releases/download/v1.0.0/StrixBrowser-Portable-1.0.0-x64.zip
        pause
        exit /b 1
    )
)

echo [1/3] Joining 10 portable archive parts into %BASE% ...
copy /b "%BASE%.001"+"%BASE%.002"+"%BASE%.003"+"%BASE%.004"+"%BASE%.005"+"%BASE%.006"+"%BASE%.007"+"%BASE%.008"+"%BASE%.009"+"%BASE%.010" "%BASE%" >nul
if errorlevel 1 (
    echo [ERROR] Failed to join archive parts.
    pause
    exit /b 1
)

echo [2/3] Extracting Strix Browser Portable (100%% Self-Contained x64)...
where tar >nul 2>nul
if %errorlevel%==0 (
    tar -xf "%BASE%"
) else (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%BASE%' -DestinationPath '.' -Force"
)

if errorlevel 1 (
    echo [ERROR] Extraction failed. You can also extract %BASE% manually with Windows Explorer.
    pause
    exit /b 1
)

echo [3/3] Done!
echo.
echo [OK] Strix Browser Portable is ready!
if exist "Strix Browser\StrixBrowser.exe" (
    echo      Launch: "%~dp0Strix Browser\StrixBrowser.exe"
) else if exist "StrixBrowser.exe" (
    echo      Launch: "%~dp0StrixBrowser.exe"
)
echo.
pause
