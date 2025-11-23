@echo off
echo Exiting Hkeylogger Stealth Mode...
echo.
echo Creating exit trigger file...
echo. > exit_stealth.trigger
if exist exit_stealth.trigger (
    echo SUCCESS! Stealth mode will exit in a few seconds.
    echo.
    timeout /t 2 /nobreak >nul
    del exit_stealth.trigger 2>nul
) else (
    echo ERROR: Could not create trigger file.
    echo Make sure you're running this from the same folder as Hkeylogger.exe
)
pause

