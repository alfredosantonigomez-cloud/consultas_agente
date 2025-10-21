@echo off
SETLOCAL EnableDelayedExpansion

::Alfredo Santoni Gomez
::16/10/2025

:: Configuración
SET PYTHON_VERSION=3.11.6
SET PYTHON_INSTALLER=python-%PYTHON_VERSION%-amd64.exe
SET PYTHON_URL=https://www.python.org/ftp/python/%PYTHON_VERSION%/%PYTHON_INSTALLER%
SET INSTALL_DIR=C:\Python%PYTHON_VERSION:.=%

echo ===================================================
echo Verificando si Python ya está instalado...
echo ===================================================

:: Comprobar si python ya está en PATH y funcional
where python > nul 2>&1
IF %ERRORLEVEL% EQU 0 (
    echo Python ya está instalado en el sistema.
    python --version
    goto :CHECK_ENV_VARS
) ELSE (
    echo Python no está instalado. Procediendo con la instalación...
)

:: Descargar instalador si no existe
SET DOWNLOAD_DIR=%TEMP%\python_installer
IF NOT EXIST "%DOWNLOAD_DIR%" (
    mkdir "%DOWNLOAD_DIR%"
)
cd /d "%DOWNLOAD_DIR%"

IF NOT EXIST "%PYTHON_INSTALLER%" (
    echo Descargando instalador de Python...
    powershell -Command "Invoke-WebRequest -Uri '%PYTHON_URL%' -OutFile '%PYTHON_INSTALLER%'"
) ELSE (
    echo Instalador ya descargado previamente.
)

:: Instalar Python silenciosamente
echo Instalando Python en %INSTALL_DIR%...
"%PYTHON_INSTALLER%" /quiet InstallAllUsers=1 PrependPath=0 TargetDir="%INSTALL_DIR%"

:: Verificar instalación
IF EXIST "%INSTALL_DIR%\python.exe" (
    echo Python instalado correctamente en %INSTALL_DIR%
) ELSE (
    echo ERROR: La instalación de Python falló.
    exit /b 1
)

:CHECK_ENV_VARS
echo.
echo ===================================================
echo Verificando y configurando variables de entorno...
echo ===================================================

:: Comprobar si PYTHON_HOME ya está configurada
set PYTHON_HOME_CHECK=
for /f "tokens=2*" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v PYTHON_HOME 2^>nul') do (
    set PYTHON_HOME_CHECK=%%b
)

IF DEFINED PYTHON_HOME_CHECK (
    echo PYTHON_HOME ya configurada: %PYTHON_HOME_CHECK%
) ELSE (
    echo Configurando PYTHON_HOME en %INSTALL_DIR%...
    setx /M PYTHON_HOME "%INSTALL_DIR%"
)

:: Comprobar si el PATH ya contiene Python
set PATH_HAS_PYTHON=0
for /f "tokens=2*" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v PATH 2^>nul') do (
    echo %%b | find /I "%INSTALL_DIR%" > nul
    IF NOT ERRORLEVEL 1 (
        SET PATH_HAS_PYTHON=1
    )
)

IF %PATH_HAS_PYTHON% EQU 1 (
    echo El PATH del sistema ya contiene la ruta a Python.
) ELSE (
    echo Añadiendo Python al PATH del sistema...
    setx /M PATH "%INSTALL_DIR%;%INSTALL_DIR%\Scripts;%PATH%"
)

echo.
echo ===================================================
echo Python ya está disponible y configurado.
echo Abre una nueva terminal para usarlo.
echo ===================================================
pause
ENDLOCAL
