# Script Definitivo: Repaso General PowerShell UT04

Este documento contiene el script maestro de repaso para el examen de la UT04. Integra todas las prácticas (PR0401 a PR0406) en un único menú interactivo, permitiendo ejecutar y validar cada bloque de lógica de forma aislada, y almacenando los resultados en una lista genérica global para su posterior exportación.

## 1. Estructura Base y Menú (Opciones 1 a 9)
El núcleo del script es un bucle `do-while` que evalúa la variable `$opcion`. Dentro, un `Clear-Host` limpia la consola antes de pintar el menú principal interactivo. Un bloque `switch` redirige el flujo de ejecución hacia el caso numérico introducido. Además, en la cabecera se inicializa la variable global `$listaResultados` (una lista genérica de `PSCustomObject`) para almacenar los datos de forma estructurada.

![Menú Principal Parte 1](repasopowershell1.png)

![Menú Principal Parte 2](repasopowershell2.png)

## 2. Repaso de Comandos Base y Tipos de Datos (PR0401 y PR0402)
Estas opciones (1 y 2 del menú) agrupan el repaso de los comandos esenciales y la canalización de objetos:
* Se demuestra el uso de `Get-Member` para inspeccionar propiedades y la sintaxis de acceso directo `(Comando).Propiedad`.
* Se aplica canalización con `Select-Object` (filtrado de columnas), `Sort-Object -Descending` (ordenación) y `Group-Object` (agrupación).
* Se repasan los tipos dinámicos, la clase estática `[Math]` (métodos `Round`, `Ceiling`, `Floor`), el *slicing* de arrays, las listas dinámicas (`ArrayList` con `.Insert()` y `.Remove()`) y las estructuras de diccionario (`Hashtables`).

![Menú Principal Parte 3](repasopowershell3.png)

![Menú Principal Parte 4](repasopowershell4.png)

## 3. Arsenal de Manipulación de Cadenas (PR0403)
La opción 3 del menú contiene la resolución compactada de los 25 mini-ejercicios empleando métodos nativos de la plataforma .NET:
* Normalización (`.ToUpper()`, `.ToLower()`) y saneamiento (`.Trim()`, `.Replace()`).
* Aislamiento de subcadenas combinando `.Split()` e indexación negativa `[-1]` (ideal para extraer la cola de una ruta).
* Técnicas de extracción posicional (`.Substring()`), evaluación de prefijos (`.StartsWith()`) y homogeneización de longitud rellenando con ceros (`.PadLeft()`).

![Menú Principal Parte 5](repasopowershell5.png)

![Menú Principal Parte 6](repasopowershell6.png)

## 4. Digestión de Logs Legacy (PR0404)
La opción 4 estructura un bloque de texto simulando un archivo de registro obsoleto:
* Itera las líneas cortándolas con expresiones regulares (`-split '\s*::\s*'`) para absorber espacios en blanco irregulares.
* Aplica limpieza condicional filtrando los logs informativos (`[INFO]`) con `continue`.
* Evalúa dinámicamente si la fecha empieza por dos dígitos numéricos para invertirla a formato ISO (`YYYY-MM-DD`).
* Sanea el usuario a minúsculas y reemplaza "root" por "administrator" antes de guardarlo en la `$listaResultados`.

![Menú Principal Parte 7](repasopowershell7.png)

![Menú Principal Parte 8](repasopowershell8.png)

## 5. Anonimización de Logs Web (PR0405)
La opción 5 extrae y sanea URLs bajo normativas de privacidad (GDPR):
* Ignora líneas de éxito evaluando `.Contains("ERR-0200-OK")`.
* Aísla el Método y la Ruta limpia cortando por espacios y truncando por el símbolo `?`.
* Extrae la IP partiendo por corchetes, la segmenta por puntos (`.Split('.')`) y la reconstruye enmascarando el último octeto de forma literal (`***`).

![Menú Principal Parte 9](repasopowershell9.png)

![Menú Principal Parte 10](repasopowershell10.png)

## 6. Saneamiento de Inventario (PR0406)
La opción 6 automatiza la limpieza de registros de hardware desestructurados:
* Omite los registros `RETIRED` verificando la etiqueta de estado.
* Las series (SN) se capitalizan y normalizan a 6 caracteres con `.PadLeft(6, '0')`.
* Normaliza el campo MAC mediante una reducción total: primero elimina todos los separadores posibles (`:`, `-`, `.`) con `.Replace()` para generar una cadena limpia de 12 caracteres, y luego usa el método `.Substring()` para inyectar los dos puntos exactos cada par de letras.

![Menú Principal Parte 11](repasopowershell11.png)

*Nota de código: Como la línea para reconstruir la dirección MAC mediante `Substring` aparece cortada en la imagen por falta de espacio en pantalla, el comando completo utilizado es el siguiente:*
```powershell
$macLimpia = "$($macCruda.Substring(0,2)):$($macCruda.Substring(2,2)):$($macCruda.Substring(4,2)):$($macCruda.Substring(6,2)):$($macCruda.Substring(8,2)):$($macCruda.Substring(10,2))";