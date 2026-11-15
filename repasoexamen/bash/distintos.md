# Script 3: Trucos y Conceptos Avanzados de Bash

Esta sección documenta técnicas avanzadas de manipulación de cadenas, lectura de archivos estructurados y recorrido de directorios que son clave para la automatización.

![Script Trucos Avanzados Parte 1](repasoexamenbash5.png)
![Script Trucos Avanzados Parte 2](repasoexamenbash6.png)

## Descripción de las funciones:

*   **1. Recorrer parámetros infinitos (`$@`):** Utiliza un bucle `for param in "$@"` para procesar todos los argumentos pasados al script, sin importar cuántos sean[cite: 113]. Es ideal para scripts que aceptan listas masivas de archivos o usuarios.
*   **2. Read Avanzado (Contraseñas y Timeouts):** Demuestra el uso avanzado del comando `read` aplicando el parámetro `-t 5` para establecer un tiempo límite de 5 segundos, y el parámetro `-s` para ocultar lo que el usuario teclea (modo silencioso)[cite: 113].
*   **3. Lectura de ficheros separados por delimitador (CSV / /etc/passwd):** Cambia el Internal Field Separator (`IFS=':'`) para leer archivos delimitados[cite: 113]. Usa un bucle `while read` para asignar cada columna a una variable (`user`, `pass`, `uid`, etc.) y formatea la salida en columnas perfectamente tabuladas utilizando `printf` (ej. `%-15s` para alinear a la izquierda)[cite: 113]. Filtra usuarios del sistema mostrando solo aquellos con UID mayor o igual a 1000[cite: 113].
*   **4. Recorrer un directorio con `for`:** Itera sobre el contenido de una ruta (`"$dir_test"/*`) e identifica qué tipo de elemento es cada uno[cite: 114]. Discrimina entre directorios (`-d`), archivos con datos y peso (`-s`), y archivos vacíos[cite: 114]. También incluye un recordatorio de cómo comparar la antigüedad de dos archivos usando `-nt` (más nuevo que) y `-ot` (más viejo que)[cite: 114].
*   **5. Manipulación nativa de cadenas en Bash:** Enseña cómo tratar texto sin necesidad de recurrir a herramientas externas como `awk` o `sed`[cite: 114]. Muestra cómo calcular la longitud de una cadena (`${#texto}`), extraer subcadenas indicando inicio y cantidad (`${texto:0:8}`), y buscar/reemplazar palabras dentro de la variable (`${texto/Ubuntu/Debian}`)[cite: 114].