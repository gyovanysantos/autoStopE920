@echo off
setlocal EnableDelayedExpansion

REM Default values
if not defined BASE_DOMAIN set BASE_DOMAIN=C:\Oracle\Middleware\Oracle_Home\user_projects\domains\base_domain
if not defined ADMIN_PORT set ADMIN_PORT=7001
if not defined WLS_USER set WLS_USER=weblogic
if not defined PASSWORD set PASSWORD=Welcome1

:MENU
cls
echo Current Configuration Values:
echo -------------------------
echo BASE_DOMAIN: %BASE_DOMAIN%
echo ADMIN_PORT: %ADMIN_PORT%
echo WLS_USER: %WLS_USER%
rem echo PASSWORD: %PASSWORD%
echo PASSWORD: XXXXXX
echo -------------------------
echo.

set /p CHANGE_VALUES="Do you want to change any values? (Y/N): "
if /i "%CHANGE_VALUES%" neq "Y" goto :END

:CHANGE_VALUES
echo.
set /p NEW_VALUE="Enter new value for BASE_DOMAIN [%BASE_DOMAIN%]: "
if not "%NEW_VALUE%"=="" set "BASE_DOMAIN=%NEW_VALUE%"

echo.
set /p NEW_VALUE="Enter new value for ADMIN_PORT [%ADMIN_PORT%]: "
if not "%NEW_VALUE%"=="" set "ADMIN_PORT=%NEW_VALUE%"

echo.
set /p NEW_VALUE="Enter new value for WLS_USER [%WLS_USER%]: "
if not "%NEW_VALUE%"=="" set "WLS_USER=%NEW_VALUE%"

echo.
::set /p NEW_VALUE="Enter new value for PASSWORD [%PASSWORD%]: "
set /p NEW_VALUE="Enter new value for PASSWORD [XXXXXX]: "
if not "%NEW_VALUE%"=="" set "PASSWORD=%NEW_VALUE%"

echo.
echo New Configuration Values:
echo -------------------------
echo BASE_DOMAIN: %BASE_DOMAIN%
echo ADMIN_PORT: %ADMIN_PORT%
echo WLS_USER: %WLS_USER%
::echo PASSWORD: %PASSWORD%
echo PASSWORD: XXXXXX
echo -------------------------

:END
REM Export variables to be used by stop_E920.bat
endlocal & (
    set "BASE_DOMAIN=%BASE_DOMAIN%"
    set "ADMIN_PORT=%ADMIN_PORT%"
    set "WLS_USER=%WLS_USER%"
    set "PASSWORD=%PASSWORD%"
)
