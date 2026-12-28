@echo off
setlocal
set "CLI=C:\Program Files (x86)\STMicroelectronics\STM32 ST-LINK Utility\ST-LINK Utility\ST-LINK_CLI.exe"
set "FW="
set "ADDR="

:menu
cls
echo ==============================
echo          ST-LINK Menu
echo ==============================
echo  1. MCU info
echo  2. Program HEX/BIN + Verify + Run
echo  3. Mass Erase
echo  4. Reset MCU
echo  5. Run program
echo  6. Compare firmware with MCU
echo  7. CLI help
echo  8. Change firmware file
echo  0. Exit
echo.
if defined FW echo  Current file: %FW%
echo.
set "choice="
set /p "choice=Select: "

if "%choice%"=="0" goto end
if "%choice%"=="1" call :info
if "%choice%"=="2" call :program
if "%choice%"=="3" call :erase
if "%choice%"=="4" call :reset
if "%choice%"=="5" call :run
if "%choice%"=="6" call :compare
if "%choice%"=="7" call :help
if "%choice%"=="8" call :pickfile
goto menu

:setaddr
set "ADDR="
if /i "%FW:~-4%"==".bin" set "ADDR=0x08000000"
exit /b 0

:pickfile
set "NEWFW="
for /f "usebackq delims=" %%I in (`powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; $d = New-Object System.Windows.Forms.OpenFileDialog; $d.Filter = 'Firmware (*.hex;*.bin)|*.hex;*.bin|All files (*.*)|*.*'; if ($d.ShowDialog() -eq 'OK') { $d.FileName }"`) do set "NEWFW=%%I"
if not defined NEWFW (
    echo No file selected.
    pause
    exit /b 1
)
set "FW=%NEWFW%"
call :setaddr
echo Firmware set to: %FW%
exit /b 0

:ensurefile
if defined FW if exist "%FW%" (
    call :setaddr
    exit /b 0
)
call :pickfile
if errorlevel 1 exit /b 1
exit /b 0

:info
"%CLI%" -c SWD
pause
exit /b

:program
call :ensurefile
if errorlevel 1 exit /b
"%CLI%" -c SWD -P "%FW%" %ADDR% -V
if errorlevel 1 (
    echo Programming failed.
    pause
    exit /b
)
"%CLI%" -c SWD -Rst -Run
pause
exit /b

:compare
call :ensurefile
if errorlevel 1 exit /b
"%CLI%" -c SWD -CmpFile "%FW%" %ADDR%
pause
exit /b

:erase
"%CLI%" -c SWD -ME
pause
exit /b

:reset
"%CLI%" -c SWD -Rst
pause
exit /b

:run
"%CLI%" -c SWD -Run
pause
exit /b

:help
"%CLI%" -h
pause
exit /b

:end
endlocal
exit /b