@echo off
REM ============================================================
REM  Ubuntu Practice Terminal - Windows Launcher
REM  Double-click this file to run the terminal locally.
REM ============================================================

cd /d "%~dp0"

echo.
echo  Ubuntu Practice Terminal
echo  ------------------------
echo  Starting local server...
echo.

REM Try python (most common on Windows installs with "python")
where python >nul 2>nul
if %ERRORLEVEL%==0 (
    echo  Server running at http://localhost:8000
    echo  Opening in your default browser...
    start "" "http://localhost:8000/index.html"
    python -m http.server 8000
    goto :eof
)

REM Try python3 as a fallback
where python3 >nul 2>nul
if %ERRORLEVEL%==0 (
    echo  Server running at http://localhost:8000
    echo  Opening in your default browser...
    start "" "http://localhost:8000/index.html"
    python3 -m http.server 8000
    goto :eof
)

REM No Python found - just open the file directly in the browser.
REM (Works fine too, since the page is fully self-contained.)
echo  Python was not found on this system.
echo  Opening index.html directly in your browser instead...
start "" "index.html"

pause
