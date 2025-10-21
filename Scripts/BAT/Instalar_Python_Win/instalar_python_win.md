✅ **Script .bat para instalar Python en Windows 10**

✅ **¿Qué hace este script?**

- Descarga automáticamente la versión especificada de Python desde python.org.
- Instala Python silenciosamente en una carpeta personalizada (C:\Python3116 en este caso).
- Añade automáticamente:
  - La ruta de Python (C:\Python3116)
  - La carpeta Scripts (C:\Python3116\Scripts)
  - Y la variable PYTHON_HOME al PATH del sistema (setx /M lo hace a nivel del sistema).
- Verifica si Python se instaló correctamente mostrando la versión.

⚠️ **Recomendaciones importantes:**

- Ejecuta el .bat como administrador, ya que modifica variables de entorno del sistema y escribe en C:\.
- Espera unos segundos después de la instalación para que el sistema registre los cambios en el PATH.
- El nuevo PATH se aplicará en nuevas terminales, no en las ya abiertas.


✅ **¿Más detalles sobre este script?**

<u>Función</u>											<u>Acción</u>
Detección de Python		  ------------------------->	Usa where python y python --version para verificar si ya está disponible.
Instalación condicional	  ------------------------->	Solo descarga e instala Python si no está ya instalado.
Verificación de entorno	  ------------------------->	Comprueba si PYTHON_HOME y PATH ya están configurados en el sistema.
Configuración segura	  ------------------------->	Solo añade variables si no están ya definidas. Usa setx /M para nivel del sistema.
Compatibilidad		      ------------------------->	Funciona desde cmd.exe, sin necesidad de herramientas externas como Git Bash o WSL.

⚠️ **Requisitos**

-Ejecutar como Administrador, ya que modifica el PATH del sistema.

-Tener PowerShell disponible para descargar el instalador.

-Esperar a que el sistema registre los cambios en las variables de entorno (o reiniciar terminal).