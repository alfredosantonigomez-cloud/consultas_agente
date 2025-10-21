#!/bin/bash
#Alfredo Santoni Gomez
#16/10/2025


# Configuración
PYTHON_VERSION="3.11.6"
PYTHON_INSTALLER="python-${PYTHON_VERSION}-amd64.exe"
PYTHON_URL="https://www.python.org/ftp/python/${PYTHON_VERSION}/${PYTHON_INSTALLER}"
INSTALL_DIR="C:\\Python${PYTHON_VERSION//./}"

# Verificar si Python ya está disponible
echo "Verificando si Python ya está instalado..."
if command -v python &> /dev/null; then
    echo "✔ Python ya está instalado:"
    python --version
    PYTHON_INSTALLED=true
else
    echo "✘ Python no está instalado."
    PYTHON_INSTALLED=false
fi

# Verificar si Python ya está en el PATH del sistema
echo "Verificando si el PATH del sistema contiene la ruta de Python..."
CURRENT_PATH=$(powershell -Command "[System.Environment]::GetEnvironmentVariable('Path','Machine')")
INSTALL_DIR_WIN="$(echo $INSTALL_DIR | sed 's/\\\\/\\/g')"
PATH_CONTAINS_PYTHON=$(echo "$CURRENT_PATH" | grep -i "$INSTALL_DIR_WIN")

# Determinar si es necesario instalar
if [[ "$PYTHON_INSTALLED" = false ]]; then
    echo "Descargando e instalando Python $PYTHON_VERSION..."

    # Crear directorio de descarga temporal
    DOWNLOAD_DIR="$HOME/Downloads/python-installer"
    mkdir -p "$DOWNLOAD_DIR"
    cd "$DOWNLOAD_DIR"

    # Descargar instalador si no existe
    if [[ ! -f "$PYTHON_INSTALLER" ]]; then
        echo "Descargando desde $PYTHON_URL..."
        curl -LO "$PYTHON_URL"
    else
        echo "Instalador ya descargado."
    fi

    # Ejecutar el instalador en modo silencioso
    echo "Instalando Python..."
    ./"$PYTHON_INSTALLER" /quiet InstallAllUsers=1 PrependPath=0 TargetDir="$INSTALL_DIR"

    # Esperar para que finalice la instalación
    sleep 10
else
    echo "No es necesario reinstalar Python."
fi

# Añadir Python al PATH si no está
if [[ -z "$PATH_CONTAINS_PYTHON" ]]; then
    echo "Agregando Python al PATH del sistema..."

    powershell -Command "[Environment]::SetEnvironmentVariable('Path', '${CURRENT_PATH};${INSTALL_DIR_WIN};${INSTALL_DIR_WIN}\\Scripts', [System.EnvironmentVariableTarget]::Machine)"
else
    echo "El PATH del sistema ya contiene la ruta de Python."
fi

# Verificar instalación final
echo "Verificando instalación final de Python..."
"${INSTALL_DIR_WIN}\\python.exe" --version

echo "✅ Python está instalado y configurado correctamente en $INSTALL_DIR_WIN"
