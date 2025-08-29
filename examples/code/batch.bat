@echo off
REM comment
:: comment
setlocal enabledelayedexpansion

set MAX_COUNT=10
set "name=World"
set /a total=MAX_COUNT * 2 + 1
set /p answer=Continue? (y/n): 

:main
echo Hello, %name%! Total: %total% !total!
echo Args: %~1 %~dp0 %* %%i %errorlevel%

if "%answer%"=="y" (
    echo Yes
) else if /i "%answer%"=="N" (
    echo No
) else (
    echo Unknown
    goto :end
)

if exist "%USERPROFILE%\file.txt" if not defined skip type "%USERPROFILE%\file.txt"
if %total% gtr 10 echo Big
if errorlevel 1 goto :error

for %%f in (*.txt *.log) do (
    echo Processing %%f
    copy "%%f" "backup\%%~nxf" >nul 2>&1
)

for /l %%i in (1,1,%MAX_COUNT%) do echo %%i
for /f "tokens=1,2 delims=," %%a in (data.csv) do echo %%a - %%b

call :square 5 result
echo Result: %result%
call "other script.bat" arg1 "arg 2"
start "" /wait notepad.exe
cmd /c dir | findstr /i ".txt" > output.txt
goto :end

:square
set /a %2=%1*%1
exit /b 0

:error
echo Error occurred >&2
exit /b 1

:end
endlocal
pause
