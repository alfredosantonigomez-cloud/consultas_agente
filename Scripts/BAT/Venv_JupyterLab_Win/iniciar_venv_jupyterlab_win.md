✅ Script .bat para crear, activar y usar un entorno virtual con JupyterLab
✅ ¿Qué hace este script?
Crea un entorno virtual en un directorio superior al actual (..\venv), si no existe.
Activa el entorno virtual usando activate.bat.
Verifica si jupyterlab está instalado; si no, lo instala con pip.
Comprueba si JupyterLab ya se está ejecutando (buscando el proceso jupyter-lab.exe) y, si no, lo lanza.
⚠️ Requisitos previos
Tener Python ya instalado y añadido al PATH del sistema.
Ejecutar el script desde una ventana de terminal (CMD o PowerShell, no haciendo doble clic).
No uses Git Bash ni WSL para esto, ya que es un script .bat nativo de Windows.
? Opcional: Agrega requirements.txt
Puedes añadir una línea como esta al script para instalar desde un archivo requirements.txt, si lo deseas:
IF EXIST "requirements.txt" ( echo === Instalando dependencias desde requirements.txt === pip install -r requirements.txt )