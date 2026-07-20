@echo off
set "SOURCE=C:\Users\calm\.gemini\antigravity\brain\eb1d58f4-741c-4f7b-80d1-65514aebd241\ethiopian_trivia_generic_logo_1778420800460.png"
set "DEST=assets\icon\app_icon.png"

echo Copying new trivia logo...
copy /Y "%SOURCE%" "%DEST%"

if errorlevel 1 (
    echo [ERROR] Failed to copy icon. Please make sure the source path exists.
    pause
    exit /b 1
)

echo.
echo Running flutter pub get...
call flutter pub get

echo.
echo Running icon generator...
call dart run flutter_launcher_icons

echo.
echo Branding applied successfully!
pause
