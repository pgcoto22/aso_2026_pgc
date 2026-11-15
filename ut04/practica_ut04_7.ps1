# =========================================================================
# PRÁCTICA PR0406: Normalización y saneamiento de inventario de red
# =========================================================================

# 1. Datos de entrada
$inventarioCrudo = @"
DEV-01 | MAC:00-1A-2B-3C-4D-5E | RAM:512MB | SN:a1b2 | STATUS:ACTIVE
switch_core_02 | MAC:001a.2b3c.4d5f | RAM:2GB | SN:X9Y8Z | STATUS:MAINTENANCE
router-edge-03 | MAC:00-1A-2B-3C-4D-60 | RAM:1024MB | SN:f4e3d2 | STATUS:ACTIVE
core_switch_04 | MAC:00:1a:2b:3c:4d:61 | RAM:4GB | SN:7m8n | STATUS:RETIRED
"@

# Rompemos el bloque de texto en líneas individuales
$lineas = $inventarioCrudo -split '\r?\n'

$inventarioLimpio = foreach ($linea in $lineas) {
    # Limpiamos posibles espacios fantasma
    $linea = $linea.Trim()
    
    if ($linea -eq "") { continue }

    # Troceamos la línea entera usando la barra vertical '|' como cuchilla principal
    $bloques = $linea.Split('|')

    # --- ESTADO Y FILTRADO (Requisito 4 y 5) ---
    # $bloques[4] contiene: " STATUS:ACTIVE"
    # Quitamos la etiqueta para quedarnos solo con el valor
    $status = $bloques[4].Replace("STATUS:", "").Trim()
    
    # Si el estado es RETIRED, saltamos a la siguiente línea ignorando esta máquina
    if ($status -eq "RETIRED") {
        continue
    }

    # --- NOMBRE DEL DISPOSITIVO (Requisito 1) ---
    # $bloques[0] contiene: "DEV-01 "
    # Pasamos a minúsculas y cambiamos los guiones bajos por guiones medios
    $device = $bloques[0].Trim().ToLower().Replace("_", "-")


    # --- NORMALIZACIÓN DE MAC (Requisito 2) ---
    # $bloques[1] contiene: " MAC:001a.2b3c.4d5f "
    # OJO: No usamos Split(":") porque algunas MACs ya traen dos puntos dentro y nos rompería el texto.
    # Usamos Replace para borrar la etiqueta "MAC:"
    $macSucia = $bloques[1].Replace("MAC:", "").Trim()
    
    # Truco: Borramos todos los separadores posibles (guiones, puntos y dos puntos) y pasamos a mayúsculas.
    # Así conseguimos una cadena pura de 12 letras/números (ej. 001A2B3C4D5F)
    $macPura = $macSucia.Replace("-", "").Replace(".", "").Replace(":", "").ToUpper()
    
    # Ahora que está limpia, usamos el bisturí (Substring) para reconstruirla con el formato oficial XX:XX...
    $mac = $macPura.Substring(0,2) + ":" + $macPura.Substring(2,2) + ":" + $macPura.Substring(4,2) + ":" + 
           $macPura.Substring(6,2) + ":" + $macPura.Substring(8,2) + ":" + $macPura.Substring(10,2)


    # --- LIMPIEZA DE NÚMEROS DE SERIE (Requisito 3) ---
    # $bloques[3] contiene: " SN:a1b2 "
    $snCrudo = $bloques[3].Replace("SN:", "").Trim()
    # Pasamos a mayúsculas y rellenamos por la izquierda con ceros hasta llegar a 6 caracteres
    $serialNumber = $snCrudo.ToUpper().PadLeft(6, '0')


    # --- EXTRACCIÓN DE RAM (Requisito 4) ---
    # $bloques[2] contiene: " RAM:512MB "
    $ram = $bloques[2].Replace("RAM:", "").Trim()


    # --- SALIDA ESTRUCTURADA (Requisito 6) ---
    # Ensamblamos el objeto con los nombres de columna exactos
    [PSCustomObject]@{
        Device       = $device
        MAC          = $mac
        RAM          = $ram
        SerialNumber = $serialNumber
        Status       = $status
    }
}

# Exportamos a CSV respetando la codificación UTF-8
$inventarioLimpio | Export-Csv "inventario_red.csv" -NoTypeInformation -Encoding UTF8

# Mostramos por pantalla la tabla resultante
$inventarioLimpio | Format-Table