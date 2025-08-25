@echo off

REM Call config_driver and wait for it to complete, preserving its variables
call config_driver.bat
if errorlevel 1 (
    echo Error running config_driver.bat
    exit /b 1
)

REM Create array of available instances
set "instance_count=0"
setlocal EnableDelayedExpansion
for /d %%D in ("%BASE_DOMAIN%\servers\*") do (
    set "is_excluded=0"
    if exist "exclude_instance.txt" (
        findstr /i /x "%%~nxD" "exclude_instance.txt" >nul && set "is_excluded=1"
    )
    if !is_excluded! equ 0 (
        set /a "instance_count+=1"
        set "instance[!instance_count!]=%%~nxD"
    )
)

echo.
echo Available Instances:
echo ------------------
for /L %%i in (1,1,%instance_count%) do echo !instance[%%i]!
echo ------------------
echo.

REM Process each instance
for /L %%i in (1,1,%instance_count%) do (
	set "current_instance=!instance[%%i]!"
	echo Processing instance: !current_instance!
    call %BASE_DOMAIN%\bin\stopManagedWebLogic.cmd !current_instance! t3://localhost:%ADMIN_PORT% %WLS_USER% %PASSWORD%
)

endlocal