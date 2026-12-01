@echo off
chcp 65001 >nul

:: Check if files were dragged and dropped
if "%~1"=="" goto wait_drop

:: Pass all file paths to Python with quotes to prevent path breaking
py -3 "%~dp0merge_manga.py" %*

:wait_drop
echo.
echo --------------------------------------------------
echo  Processing complete! Countdown to close the window...
echo  Run this launcher again to process another set of files.
echo --------------------------------------------------

:: 10-second countdown
for /L %%i in (10,-1,1) do (
    <nul set /p "=  > Closing in %%i seconds...    "
    timeout /t 1 /nobreak >nul
)

echo.
echo Program closed. Thank you!
