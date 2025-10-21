✅ **Script:** install_python_windows.sh

✅ Script Bash para instalar Python en Windows 10 solo si no está instalado

✅ **¿Qué hace el script?**

- Descarga el instalador de Python desde python.org.
- Lo ejecuta de forma silenciosa (/quiet) para que no pida interacción.
- Instala Python para todos los usuarios, agrega Python al PATH y define el directorio de instalación.
- Verifica que se haya instalado correctamente mostrando la versión.

⚠️ **Requisitos y recomendaciones:**

- Ejecutar el script con Git Bash o dentro de WSL.
- Se requiere permiso de administrador para instalar Python para todos los usuarios.
- Si usas WSL, podrías necesitar adaptar rutas (/mnt/c/...).
- Asegúrate de tener curl instalado (ya viene con Git Bash).


✅ **¿Más detalles sobre este script?**

✅ Requisitos

-Ejecutar en Git Bash o WSL con permisos suficientes (usa una terminal con privilegios de administrador si quieres editar variables del sistema).

-Tener curl y powershell accesibles desde la terminal.

-Python no debe estar instalado si se desea instalar desde cero.

**🧠 ¿Qué mejoras incorpora este script?**

<u>Mejora</u>													<u>Descripción</u>
✅ Evita reinstalación		      ------------------------->	Solo instala Python si no está ya presente.
✅ Conserva PATH limpio		      ------------------------->	Verifica si las rutas ya están en el PATH y no las duplica.
✅ Usa PowerShell para entorno    ------------------------->	Maneja correctamente la edición del PATH a nivel del sistema.
✅ Funciona en Bash para Windows  ------------------------->	Compatible con Git Bash, MSYS2, Cygwin o WSL.