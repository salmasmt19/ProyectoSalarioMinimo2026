# Salario Mínimo vs. Canasta Básica
## Instrucciones para abrir el proyecto

**Paso 1. Descargar el proyecto.** Dar clic en el botón verde Code y luego en Download ZIP. 
Después descomprimir la carpeta.

**Paso 2. Abrirlo en PyCharm.** Ir a File, Open y escoger la carpeta ProyectoSalarioMinimo2026.

**Paso 3. Instalar las librerias.**

    pip install pandas requests beautifulsoup4 pymupdf openpyxl pyodbc streamlit plotly

**Paso 4. Abrir el dashboard.** Los archivos CSV ya vienen en el repositorio, 
entonces el dashboard se puede ver sin correr los demás scripts. En la Terminal escribir:

    streamlit run dashboard_diseño_final.py

Se abre solo en el navegador. Si no se abre, copiar la dirección que sale en la Terminal (http://localhost:8501).
Ojo: el dashboard no se abre con el boton verde de Run, tiene que ser con el comando.

**Paso 5. Crear la base de datos (opcional).** En SQL Server Management Studio abrir el archivo base_datos_sql.sql 
y darle Execute. Esto crea la base ProyectoSalarioMinimo con sus tablas y datos. 
Si marca error por la ruta del archivo .mdf, crear la base a mano 
(clic derecho en Databases, New Database, con el nombre ProyectoSalarioMinimo)
y ejecutar el script desde la linea que dice USE [ProyectoSalarioMinimo].
Después, en base_datos.py cambiar el nombre del servidor que está en CONFIG_DB por el de su computadora. 
La base también se necesita para abrir dashboards_profesiones.py. (pero ese dashboard es extra vale?)

**Paso 6. Correr todo desde cero (opcional).** Correr los scripts en este orden con clic derecho y Run:

1. descarga_datos.py
2. extraccion.py
3. transformacion.py
4. extraccion_canasta.py
5. base_datos.py
6. integracion_datos.py
7. analisis_datos.py

Al final se vuelve a abrir el dashboard como en el paso 4.