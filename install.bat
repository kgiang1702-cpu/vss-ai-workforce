@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Co loi xay ra. Nhan phim bat ky de dong...
    pause >nul
)
