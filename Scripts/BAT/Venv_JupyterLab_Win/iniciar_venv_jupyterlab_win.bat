@echo off
SETLOCAL EnableDelayedExpansion

::Alfredo Santoni Gomez
::16/10/2025

:: Configuración
SET "VENV_DIR=..\..\..\venv"
SET "PYTHON_EXEC=%VENV_DIR%\Scripts\python.exe"
SET "ACTIVATE_SCRIPT=%VENV_DIR%\Scripts\activate.bat"

:: Paso 1: Crear entorno virtual si no existe
IF NOT EXIST "%PYTHON_EXEC%" (
    echo === Creando entorno virtual en %VENV_DIR% ===
    python -m venv "%VENV_DIR%"
) ELSE (
    echo === Entorno virtual ya existe en %VENV_DIR% ===
)

:: Paso 2: Activar entorno virtual
CALL "%ACTIVATE_SCRIPT%"

:: Paso 3: Verificar si JupyterLab está instalado
echo === Verificando instalación de JupyterLab ===
pip show jupyterlab > NUL
IF ERRORLEVEL 1 (
    echo === JupyterLab no encontrado. Instalando... ===
    pip install jupyterlab
) ELSE (
    echo === JupyterLab ya está instalado ===
)

:: Paso 4: Verificar si JupyterLab ya está corriendo
echo === Verificando si JupyterLab ya está en ejecución ===
tasklist | findstr /I "jupyter-lab.exe" > NUL
IF %ERRORLEVEL% EQU 0 (
    echo === JupyterLab ya está en ejecución ===
) ELSE (
    echo === Ejecutando JupyterLab... ===
    START "" jupyter-lab
)

ENDLOCAL
