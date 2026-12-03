@echo off
setlocal
title SpotiTheme installer

echo.
echo ===============================================
echo  SpotiTheme installer (Windows launcher)
echo ===============================================
echo.

set "SCRIPT="
if exist "%~dp0installer\install.sh" set "SCRIPT=%~dp0installer\install.sh"
if exist "%~dp0install.sh" set "SCRIPT=%~dp0install.sh"
if not defined SCRIPT (
    echo This launcher must sit next to the SpotiTheme installer files.
    echo Extract the full release bundle first, then run install.bat again.
    goto :fail
)

set "BASH_EXE="
for %%P in (
    "%ProgramFiles%\Git\bin\bash.exe"
    "%ProgramFiles(x86)%\Git\bin\bash.exe"
    "%ProgramW6432%\Git\bin\bash.exe"
    "%LocalAppData%\Programs\Git\bin\bash.exe"
) do (
    if not defined BASH_EXE if exist %%P set "BASH_EXE=%%~P"
)

if defined BASH_EXE (
    echo Using Git Bash: %BASH_EXE%
    echo.
    "%BASH_EXE%" -lc 'cd "%~dp0" ^&^& bash "%SCRIPT%" %*'
    goto :done
)

where wsl.exe >nul 2>nul
if %errorlevel%==0 (
    wsl.exe bash -c "cd '$(wslpath '%~dp0')' && bash install.sh %*"
    goto :done
)

echo Bash is required to run this installer. Choose one option:
echo.
echo   1. Install Git for Windows, which includes Git Bash:
echo      https://git-scm.com/download/win
echo      Then open "Git Bash" in this folder and run:  bash install.sh
echo.
echo   2. Install WSL and run the same command from an Ubuntu terminal:
echo      wsl --install -d Ubuntu
echo.
echo The installer also needs ADB (Android platform-tools), Python 3 and,
echo for rootless mode, JDK 21 with Android SDK build-tools 35.0.0.

:fail
echo.
pause
exit /b 1

:done
echo.
pause
exit /b %errorlevel%
