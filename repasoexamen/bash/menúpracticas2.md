# Script 2: Parámetros, Validación, Backup y Ficheros

Este documento engloba utilidades de administración de sistemas, centradas en el manejo de archivos, copias de seguridad y validaciones mediante expresiones regulares.

![Script Utilidades Parte 1](repasoexamenbash3.png)
![Script Utilidades Parte 2](repasoexamenbash4.png)

## Descripción de las funciones:

*   **Lógica de Parámetros de Entrada:** Comprueba con `if [ $# -lt 2 ]` si el usuario ha introducido menos de dos parámetros al ejecutar el script[cite: 111]. Si faltan, los pide interactivamente por teclado usando `read`; si están presentes, los asigna a variables (`$1`, `$2`)[cite: 111]. Esto hace que el script sea versátil (usable tanto en modo interactivo como desatendido).
*   **1. Validador de IP (grep):** Solicita una dirección IP y utiliza `grep -Eq` con una expresión regular extensa (`^[0-9]{1,3}\...`) para verificar si la cadena introducida cumple con el formato matemático de una dirección IPv4[cite: 111]. El parámetro `-q` silencia la salida para usarlo limpiamente en un condicional.
*   **2. Auditoría de Ficheros:** Comprueba si un archivo existe (`-f`) y luego evalúa sus permisos de lectura (`-r`), escritura (`-w`) y ejecución (`-x`)[cite: 111]. Además, utiliza `wc -l` (líneas) y `wc -w` (palabras) redirigiendo la entrada con `<` para evitar que se imprima el nombre del archivo en el conteo[cite: 111].
*   **3. Backup con Fecha:** Crea una copia de seguridad comprimida (`tar.gz`) de un directorio[cite: 112]. Verifica si el destino no existe (`! -d`) y lo crea con `mkdir -p`[cite: 112]. Añade la fecha actual al nombre del archivo usando `date +%Y%m%d` y valida si el comando `tar` se ejecutó correctamente comprobando el código de salida (`$? -eq 0`)[cite: 112].
*   **4. Contar archivos por extensión:** Utiliza `find` limitado al directorio actual (`-maxdepth 1`) y canalizado a `grep -c` para contar cuántos archivos existen de tipos específicos (`.txt`, `.log`, `.sh`)[cite: 112].
*   **5. Generadores Aleatorios:** Muestra dos formas de generar aleatoriedad. Para números, usa la variable de entorno `$RANDOM` limitando el rango con aritmética de módulo (`% 100 + 1`)[cite: 112]. Para cadenas seguras, extrae caracteres alfanuméricos de `/dev/urandom`, los filtra con `tr` y recorta 4 caracteres con `fold` y `head` para crear nombres de archivos temporales únicos[cite: 112].s