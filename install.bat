@echo off
setlocal
echo ========================================
echo Installing ScriptRunner
echo ========================================

set "INSTALL_DIR=C:\Tools\scriptRunner"

echo Creating installation directory at %INSTALL_DIR%...
if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"
if not exist "%INSTALL_DIR%\pending" mkdir "%INSTALL_DIR%\pending"
if not exist "%INSTALL_DIR%\history" mkdir "%INSTALL_DIR%\history"

echo Copying files...
copy /Y "%~dp0run-scripts.ps1" "%INSTALL_DIR%\" >nul
copy /Y "%~dp0run-scripts.bat" "%INSTALL_DIR%\" >nul

echo.
echo ========================================
echo Installation complete!
echo ========================================
echo ScriptRunner is now installed in: %INSTALL_DIR%
echo.
echo How to use:
echo 1. Place your .bat, .cmd, or .ps1 scripts in: %INSTALL_DIR%\pending
echo 2. Run '%INSTALL_DIR%\run-scripts.bat' to execute them.
echo.
pause
