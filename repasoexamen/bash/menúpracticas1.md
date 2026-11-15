# Script 1: Menús, Calculadoras, Decimales y Servicios

Este script agrupa herramientas interactivas mediante un menú principal con un bucle `while`. 

![Script Menú Principal Parte 1](repasoexamenbash1.png)
![Script Menú Principal Parte 2](repasoexamenbash2.png)

## Descripción de las funciones:

*   **Comprobación de usuario Root:** Utiliza la variable de entorno `$EUID` para comprobar si el usuario es root (UID 0)[cite: 109]. Si no lo es, avisa de que comandos como `systemctl` podrían fallar[cite: 109]. Sirve para auditar permisos antes de ejecutar acciones críticas.
*   **Menú interactivo (Bucle While y Case):** Usa un bucle `while [ "$opcion" != "5" ]` para mantener el programa en ejecución hasta que el usuario decida salir explícitamente[cite: 109]. Dentro, un `case` gestiona la opción elegida[cite: 109].
*   **1. Conversor con decimales:** Pide una cantidad en metros y permite convertirla a kilómetros, centímetros o milímetros[cite: 109]. Se utiliza el comando `bc` con el parámetro `scale=3` para poder realizar operaciones matemáticas que devuelvan decimales, algo que Bash no soporta de forma nativa[cite: 109].
*   **2. Calculadora Matemática Segura:** Permite sumar, restar, multiplicar, dividir y calcular el módulo[cite: 109, 110]. Destaca su estructura de control de errores: implementa un condicional `if` que detecta si la operación es una división (`/`) o un módulo (`%`) y, simultáneamente, si el segundo número es un cero (`$num2 -eq 0`), evitando así que el script falle por una división entre cero[cite: 110].
*   **3. Gestor de Servicios:** Solicita el nombre de un servicio del sistema y permite arrancarlo (`start`), pararlo (`stop`), reiniciarlo (`restart`) o ver su estado (`status`) usando `sudo systemctl`[cite: 110]. Es útil para automatizar la gestión de demonios del sistema.
*   **4. Monitor de Espacio en Disco:** Extrae dinámicamente el porcentaje de uso de la partición raíz[cite: 110]. Combina `df -h` con `awk` para extraer la columna exacta y `cut` para quitar el símbolo de porcentaje[cite: 110]. Después, calcula el espacio libre y lanza un aviso si este cae por debajo del 10%[cite: 110].