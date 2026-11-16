# ==============================================================================
# MEGA-SCRIPT DEFINITIVO POWERSHELL (UT04 COMENTADA EJERCICIO POR EJERCICIO)
# ==============================================================================

# Inicializamos una Lista Genérica global donde guardaremos los objetos de las prácticas 4, 5 y 6
$listaResultados = New-Object System.Collections.Generic.List[PSCustomObject];

$opcion = "";
do {
    Clear-Host;
    Write-Host "==========================================================" -ForegroundColor Cyan;
    Write-Host "        ARSENAL COMPLETO POWERSHELL - EXAMEN UT04         " -ForegroundColor Cyan;
    Write-Host "==========================================================" -ForegroundColor Cyan;
    Write-Host "1) PR0401: Pipeline, Procesos, Servicios, Directorios y Formato";
    Write-Host "2) PR0402: Tipos, Fechas (TimeSpan), Math, ArrayList y Hashtables";
    Write-Host "3) PR0403: Los 25 ejercicios de Cadenas (Substring, Split, PadLeft, ISO)";
    Write-Host "4) PR0404: Limpieza de Logs Legacy (Fechas mixtas, :: y ROOT)";
    Write-Host "5) PR0405: Limpieza de Logs Web (URLs, Enmascarar IP y Errores)";
    Write-Host "6) PR0406: Normalización de Inventario (MACs, Seriales y RETIRED)";
    Write-Host "7) TRAMPAS EXTRA: Bucles de Red/Servicios y Leer/Escribir Ficheros";
    Write-Host "8) Exportar listaResultados a CSV o XML (Con Splatting)";
    Write-Host "9) Salir";
    $opcion = Read-Host "Elige el bloque que necesitas (1-9)";

    switch ($opcion) {
        "1" {
            # ==================================================================
            # PR0401: CANALIZACIÓN, OBJETOS Y FORMATO (16 EJERCICIOS)
            # ==================================================================

            # Ej 1 y 2: Ver qué tipo de objeto (TypeName) y qué propiedades devuelve un comando (Descomentar si lo pide)
            # Get-Service | Get-Member;
            # Get-Process | Get-Member -MemberType Properties;

            # Ej 3: Acceso directo a una sola propiedad usando (Comando).Propiedad -> Ver estado de Windows Update
            Write-Host "Estado de Windows Update: $((Get-Service -Name 'wuauserv' -ErrorAction SilentlyContinue).Status)";

            # Ej 4: Mostrar todos los usuarios locales pero filtrando solo 3 columnas con Select-Object
            Get-LocalUser | Select-Object Name, Enabled, LastLogon | Format-Table -AutoSize;

            # Ej 5: Mostrar absolutamente todas las propiedades de un proceso usando el comodín * (Descomentar si lo pide)
            # Get-Process -Name explorer | Select-Object *;

            # Ej 6: Ordenar procesos por consumo de memoria RAM (WS) de mayor a menor (-Descending)
            Write-Host "`n--- Ej 6: Top 5 Procesos por RAM (WS) ---" -ForegroundColor Yellow;
            Get-Process | Sort-Object -Property WS -Descending | Select-Object -First 5 Id, Name, WS | Format-Table -AutoSize;

            # Ej 7: Agrupar servicios según su tipo de inicio (StartType: Automatic, Manual, Disabled) para contarlos
            Write-Host "`n--- Ej 7 y 8: Agrupaciones con Group-Object ---" -ForegroundColor Yellow;
            Get-Service | Group-Object -Property StartType | Select-Object Count, Name | Format-Table -AutoSize;

            # Ej 8: Agrupar cuentas de usuario locales por múltiples criterios (si están habilitadas y si piden contraseña)
            Get-LocalUser | Group-Object -Property Enabled, PasswordRequired | Select-Object Count, Name | Format-Table -AutoSize;

            # Ej 9: Medir estadísticas (mínimo, máximo, media y suma) del tamaño (Length) de los ficheros de una carpeta
            Write-Host "`n--- Ej 9: Estadísticas de ficheros en C:\Windows (Measure-Object) ---" -ForegroundColor Yellow;
            $stats = Get-ChildItem -Path "C:\Windows" -File | Measure-Object -Property Length -Minimum -Maximum -Average -Sum;
            Write-Host ("Total: {0} - Min: {1} B - Max: {2} MB - Media: {3} KB" -f $stats.Count, $stats.Minimum, [Math]::Round(($stats.Maximum / 1MB), 2), [Math]::Round(($stats.Average / 1KB), 2));

            # Ej 10: Filtrado básico (Sintaxis moderna sin llaves ni $_) -> Servicios que estén 'Running'
            $srvRunning = Get-Service | Where-Object Status -eq 'Running';

            # Ej 11: Filtrado clásico (Sintaxis Scriptblock obligatoria con llaves y $_) -> Usuarios deshabilitados
            $usersDisabled = Get-LocalUser | Where-Object { ($_.Enabled) -eq ($false) };

            # Ej 12: Filtrado con comodines (-like) -> Procesos cuyo nombre empiece por la letra "s"
            $procS = Get-Process | Where-Object Name -like "s*";

            # Ej 13: Filtrado numérico (-ge mayor o igual) -> Procesos con PID mayor o igual a 5000
            $procId = Get-Process | Where-Object Id -ge 5000;

            # Ej 14: Format-Wide (alias fw) -> Mostrar solo nombres de servicios en 4 columnas (Descomentar si lo pide)
            # Get-Service | Format-Wide -Property Name -Column 4;

            # Ej 15: Format-Table (alias ft) -> Tabla con ancho ajustado automáticamente (-AutoSize) (Descomentar si lo pide)
            # Get-Process | Select-Object Id, Name, CPU | Format-Table -AutoSize;

            # Ej 16: Format-List (alias fl) -> Mostrar en lista detallada los archivos de C:\Windows que contengan "boot"
            # Get-ChildItem -Path "C:\Windows" | Where-Object Name -like "*boot*" | Format-List;
            Pause;
        }

        "2" {
            # ==================================================================
            # PR0402: VARIABLES, TIPOS DE DATOS Y COLECCIONES (14 EJERCICIOS)
            # ==================================================================

            # Ej 1: Tipado dinámico -> La variable cambia de tipo automáticamente (de Int32 a String) según lo que guardes
            $recurso = 8080;
            Write-Host "Ej 1 - Tipo 1: $($recurso.GetType().Name)";
            $recurso = "Puerto HTTP";
            Write-Host "Ej 1 - Tipo 2: $($recurso.GetType().Name)";

            # Ej 2: Tipado estático -> Forzar a que una variable sea siempre entera [int] o booleana [bool]
            # Si intentas hacer $maxConexiones = "Cien", da error: No se puede convertir el valor "Cien" al tipo "System.Int32"
            [int]$maxConexiones = 100;
            [bool]$firewallActivo = ($true);

            # Ej 3: Números gigantes de 64 bits (sufijo L o [long]) y alta precisión financiera sin errores de redondeo (sufijo d o [decimal])
            [long]$tamanoBackup = 2199023255552L;
            [decimal]$costeLicencia = 149.95d;
            [decimal]$iva = 31.49d;
            $totalFactura = ($costeLicencia) + ($iva);
            Write-Host "Ej 3 - Total Factura Decimal: $totalFactura";

            # Ej 4: Fechas (DateTime) -> Sacar el año (.Year), sumar 45 días (.AddDays) y medir cuánto tarda algo con [TimeSpan]
            $fechaActual = Get-Date;
            Write-Host "Ej 4 - Año actual: $($fechaActual.Year) - Caduca en 45 días: $($fechaActual.AddDays(45))";
            $inicio = Get-Date;
            Start-Sleep -Seconds 1;
            $fin = Get-Date;
            [TimeSpan]$tiempoTotal = ($fin) - ($inicio);
            Write-Host "Ej 4 - Segundos transcurridos: $($tiempoTotal.TotalSeconds)";

            # Ej 5: Comillas simples (muestran el texto literal sin cambiar variables) vs Comillas dobles (sustituyen variables y subexpresiones $())
            $servicio = "Spooler";
            Write-Host 'Ej 5 - Literal con simples: $servicio';
            Write-Host "Ej 5 - Expandido con dobles: $servicio en el día $($fechaActual.Day)";

            # Ej 6: Operador de formato (-f) -> Rellena los huecos {0}, {1} y {2} con los datos que pongas a la derecha
            $mensajeF = "Ej 6 - El servidor {0} con IP {1} tiene un uso de CPU del {2}%" -f "SRV-WEB01", "10.0.1.15", 85;
            Write-Host ($mensajeF);

            # Ej 7: Limpiar un log sucio quitando espacios (.Trim), cambiando '_' por espacio (.Replace), pasando a mayúsculas y cortando con Split(';')
            $lineaLog = "   error_critico;SRV-DB01;192.168.10.50;Puerto_3306   ";
            $camposLog = $lineaLog.Trim().Replace('_', ' ').ToUpper().Split(';');
            Write-Host "Ej 7 - Tercer elemento (IP): $($camposLog[2])";

            # Ej 8: Búsqueda de patrones con comodines (-like) y Expresiones Regulares (-match para buscar números '\d' y -replace para taparlos con 'X')
            $codigoActivo = "SRV-2026-PROD-99";
            Write-Host "Ej 8 - Empieza por SRV*: $($codigoActivo -like 'SRV*')";
            Write-Host "Ej 8 - Contiene dígitos: $($codigoActivo -match '\d')";
            Write-Host "Ej 8 - Ocultar números: $($codigoActivo -replace '\d', 'X')";

            # Ej 9: Librería matemática [Math] -> Redondeo normal (Round), redondeo hacia arriba (Ceiling), hacia abajo (Floor) y resto de división (%)
            $memoriaLibreMB = 3540;
            $memoriaTotalMB = 16384;
            $porcentaje = (($memoriaLibreMB) / ($memoriaTotalMB)) * 100;
            Write-Host "Ej 9 - Round: $([Math]::Round($porcentaje, 2)) - Ceiling: $([Math]::Ceiling($porcentaje)) - Floor: $([Math]::Floor($porcentaje))";
            Write-Host "Ej 9 - Resto de 16384 % 1024: $(16384 % 1024)";

            # Ej 10: Arrays fijos -> Ver el primer elemento [0], el último [-1], contar cuántos hay (.Count) y extraer un trozo o rango [0..2] (Slicing)
            $nodos = @("Nodo1", "Nodo2", "Nodo3", "Nodo4", "Nodo5");
            Write-Host "Ej 10 - Primero: $($nodos[0]) - Último: $($nodos[-1]) - Total: $($nodos.Count)";
            $subRed = ($nodos[0..2]);

            # Ej 11: ArrayList -> Lista dinámica que exige silenciar el índice al añadir elementos usando [void] o $null =
            $colaImpresion = New-Object System.Collections.ArrayList;
            [void]$colaImpresion.Add("Factura.pdf");
            [void]$colaImpresion.Add("Informe.docx");
            $null = ($colaImpresion.Add("Nomina.pdf"));
            $colaImpresion.Insert(0, "Urgente.pdf"); # Mete el archivo en la posición 0 (al principio)
            $colaImpresion.Remove("Informe.docx");   # Borra Informe.docx de la lista
            if ($colaImpresion.Contains("Nomina.pdf")) {
                Write-Host "Ej 11 - Nomina.pdf sigue en la cola";
            }

            # Ej 12: Listas Genéricas (List[string]) -> La mejor lista: solo admite el tipo indicado, no ensucia la pantalla al hacer .Add() y permite ordenar con .Sort()
            $listaIPs = New-Object System.Collections.Generic.List[string];
            $listaIPs.Add("192.168.1.50");
            $listaIPs.Add("10.0.0.1");
            $listaIPs.Add("172.16.0.10");
            $listaIPs.Sort();
            # Forma 1 de recorrerla (Bucle foreach clásico):
            foreach ($ip in ($listaIPs)) {
                Write-Host "Ej 12 - IP (foreach): $ip";
            }
            # Forma 2 de recorrerla (Por tubería con ForEach-Object usando $_):
            $listaIPs | ForEach-Object {
                Write-Host "Ej 12 - IP $_ tiene $($_.Length) caracteres";
            };

            # Ej 13: Tablas Hash (Diccionarios Clave = Valor) -> Cómo crearla, modificar un valor, añadir una clave nueva, borrar otra (.Remove) y recorrerla (.Keys)
            $fichaServidor = @{
                Hostname = "SRV-AD01";
                IP       = "192.168.1.10";
                RAM_GB   = 32;
                Critico  = ($true);
            };
            $fichaServidor["RAM_GB"] = 64;                      # Modifica valor existente
            $fichaServidor["SO"] = "Windows Server 2022";       # Añade clave nueva
            $fichaServidor.Remove("Critico");                   # Elimina la clave Critico
            foreach ($clave in ($fichaServidor.Keys)) {
                Write-Host "Ej 13 - $clave : $($fichaServidor[$clave])";
            }

            # Ej 14: Convertir una Tabla Hash en un objeto [PSCustomObject] (obligatorio para poder exportarla bien a CSV)
            $objServidor = [PSCustomObject]($fichaServidor);
            Pause;
        }

        "3" {
            # ==================================================================
            # PR0403: MANIPULACIÓN DE CADENAS (LOS 25 MINI-EJERCICIOS)
            # ==================================================================

            # --- BLOQUE 1: Limpieza básica (Ejercicios 1 al 5) ---
            $sys = "Windows Server".ToUpper();                  # Ej 1: Pasar todo a MAYÚSCULAS -> WINDOWS SERVER
            $user = "ADMINISTRATOR".ToLower();                  # Ej 2: Pasar todo a minúsculas -> administrator
            $ip = " 192.168.1.10 ".Trim();                      # Ej 3: Quitar espacios sobrantes de los lados -> 192.168.1.10
            $mac = "00 AA 11 BB 22 CC".Replace(" ", "");        # Ej 4: Eliminar todos los espacios intermedios reemplazándolos por nada -> 00AA11BB22CC
            $long = "P@ssw0rd123".Length;                       # Ej 5: Contar cuántos caracteres tiene la contraseña -> 11

            # --- BLOQUE 2: Reemplazo y sustitución (Ejercicios 6 al 10) ---
            $fecha = "2023.10.05".Replace(".", "-");            # Ej 6: Cambiar puntos por guiones -> 2023-10-05
            $web = "www.miempresa.es".Replace(".es", ".com");   # Ej 7: Cambiar el dominio .es por .com -> www.miempresa.com
            $tarjeta = "1234-5678-9012-3456";
            $tarjetaCensurada = ($tarjeta.Substring(0, 15)) + "XXXX"; # Ej 8: Censurar últimos 4 dígitos quedándonos con los primeros 15 y pegando XXXX
            $rutaWin = "/home/usuario/docs".Replace("/", "\");  # Ej 9: Cambiar barras de Linux (/) a barras de Windows (\)
            $valor = "(Software)".Replace("(", "").Replace(")", ""); # Ej 10: Doble Replace encadenado para quitar los dos paréntesis -> Software

            # --- BLOQUE 3: Extracción por posición con Substring y PadLeft (Ejercicios 11 al 15) ---
            $prefijo = "+34-600111222".Substring(0, 3);         # Ej 11: Extraer desde la posición 0, 3 caracteres -> +34
            $anio = "2024-FACTURA-SEP".Substring(0, 4);         # Ej 12: Extraer los primeros 4 caracteres (año) -> 2024
            $sinPrimera = "E55421".Substring(1);                # Ej 13: Saltarse el primer carácter (empezar en posición 1 hasta el final) -> 55421
            $fichero = "informe.pdf";
            $ext = $fichero.Substring(($fichero.Length) - 3);   # Ej 14: Sacar los últimos 3 caracteres restando 3 a la longitud total -> pdf
            $pad = "7".PadLeft(3, '0');                         # Ej 15: Rellenar con ceros a la izquierda hasta que mida 3 caracteres -> 007

            # --- BLOQUE 4: Troceado con Split y Arrays (Ejercicios 16 al 20) ---
            $email = "pepe.garcia@empresa.com";
            $userMail = ($email.Split('@')[0]);                 # Ej 16: Cortar por la '@' y quedarse la parte izquierda [0] -> pepe.garcia
            $domMail = ($email.Split('@')[1]);                  # Ej 17: Cortar por la '@' y quedarse la parte derecha [1] -> empresa.com
            $path = "C:\Users\Admin\Downloads\instaler.msi";
            $archivo = ($path.Split('\')[-1]);                  # Ej 18: Cortar ruta por '\' y coger el último trozo con [-1] -> instaler.msi
            $unidad = "D:\Datos\Backups".Split('\')[0];         # Ej 19: Cortar ruta por '\' y coger el primer trozo [0] -> D:
            $depto = "Juan;Marketing;Madrid".Split(';')[1];     # Ej 20: Cortar CSV por ';' y coger el del medio [1] -> Marketing

            # --- BLOQUE 5: Aplicaciones prácticas de examen (Ejercicios 21 al 25) ---
            $esAdmin = "ADM_Lopez".StartsWith("ADM");           # Ej 21: Devuelve True si el usuario empieza por "ADM", False si no
            $nom = "JAVIER";
            $nomPropio = ($nom.Substring(0,1).ToUpper()) + ($nom.Substring(1).ToLower()); # Ej 22: 1ª letra en mayúscula + el resto en minúscula -> Javier
            $dn = "CN=Beatriz,OU=Ventas,DC=dominio,DC=local";
            $cn = ($dn.Split(',')[0].Replace("CN=", ""));       # Ej 23: Cortar por ',' para coger "CN=Beatriz" y borrar "CN=" -> Beatriz
            $n = "Fernando";
            $a = "Alonso";
            $iniciales = "$($n.Substring(0,1)).$($a.Substring(0,1))."; # Ej 24: Sacar la primera letra del nombre y apellido con puntos -> F.A.
            $euDate = "31-12-2023";
            $partesF = ($euDate.Split('-'));
            $isoDate = "$($partesF[2])$($partesF[1])$($partesF[0])";   # Ej 25: Invertir fecha DD-MM-YYYY a formato ISO YYYYMMDD sin guiones -> 20231231

            Write-Host "Tarjeta: $tarjetaCensurada - Ext: $ext - Propio: $nomPropio - Iniciales: $iniciales - ISO: $isoDate" -ForegroundColor Green;
            Pause;
        }

        "4" {
            # ==================================================================
            # PR0404: LIMPIEZA DE LOGS DE SERVIDOR LEGACY
            # Qué hay que hacer: Ignorar líneas [INFO], separar por '::', unificar
            # fechas dispares a formato 'yyyy-MM-dd HH:mm', pasar usuarios a minúsculas,
            # cambiar 'root' por 'administrator' y crear objetos para exportar a CSV.
            # ==================================================================

            # Datos de entrada (Si en el examen te da un archivo .txt, cambias esto por: $lineas = Get-Content "archivo.txt")
            $lineas = @(
                "[INFO] ID:8842 :: 2023/11/01_10:00 :: User:admin_01 :: Action:Login_Success",
                "[ERROR] ID:9921 :: 2023/11/01_10:05 :: User:guest_user :: Action:Auth_Fail (Pass)",
                "[WARN] ID:8843 :: 2023-11-01 10:15 :: User:dev_team :: Action:Upload_Limit_Exceeded",
                "[CRITICAL] ID:1001 :: 01-11-2023_10:20 :: User:ROOT :: Action:Service_Stop"
            );
            $listaResultados.Clear();

            foreach ($linea in ($lineas)) {
                $linea = ($linea.Trim());
                if ([string]::IsNullOrWhiteSpace($linea)) { continue; }

                # Requisito 4 (Filtrado): Si la línea empieza por [INFO], la saltamos con 'continue'
                if ($linea.StartsWith("[INFO]")) { continue; }

                # Rompemos la línea usando '::' como separador
                $partes = ($linea -split '\s*::\s*');

                # Requisito 3: Del primer trozo ("[ERROR] ID:9921") sacamos el nivel sin corchetes y el número de ID
                $gravedad = ($partes[0].Split(']')[0].Replace('[', '').Trim());
                $idEvento = ($partes[0].Split(':')[1].Trim());

                # Requisito 1: Normalizar fechas que vienen con '/', '-' o '_' y algunas con el día delante (01-11-2023)
                $fechaSucia = ($partes[1].Replace('/', '-').Replace('_', ' ').Trim());
                $trozosFechaHora = ($fechaSucia.Split(' '));
                $soloFecha = ($trozosFechaHora[0]);
                $soloHora = ($trozosFechaHora[1]);
                
                # Comprobamos si empieza por el día (2 dígitos) en vez del año (4 dígitos); si es así, la giramos
                $numsFecha = ($soloFecha.Split('-'));
                if (($numsFecha[0].Length) -eq 2) {
                    $soloFecha = "$($numsFecha[2])-$($numsFecha[1])-$($numsFecha[0])";
                }
                $fechaISO = "$soloFecha $soloHora";

                # Requisito 2: Limpiar "User:", pasar a minúsculas y si es "root" renombrarlo a "administrator"
                $usuario = ($partes[2].Replace('User:', '').Trim().ToLower());
                if ($usuario -eq 'root') { $usuario = 'administrator'; }

                # Limpiar "Action:"
                $accion = ($partes[3].Replace('Action:', '').Trim());

                # Requisito 5: Guardar en objeto estructurado con los nombres de columna exactos de la práctica
                $obj = [PSCustomObject]@{
                    TimeStamp = ($fechaISO);
                    Severity  = ($gravedad);
                    User      = ($usuario);
                    EventID   = ($idEvento);
                    Action    = ($accion);
                };
                $listaResultados.Add($obj);
            }
            $listaResultados | Format-Table -AutoSize;
            Pause;
        }

        "5" {
            # ==================================================================
            # PR0405: LIMPIEZA DE LOGS WEB Y PRIVACIDAD GDPR
            # Qué hay que hacer: Ignorar peticiones correctas (ERR-0200-OK), separar
            # el método (POST/GET) de la URL, borrar los parámetros basura desde el '?',
            # ocultar el último número de la IP con '***' y aislar el número de error central.
            # ==================================================================

            $lineas = @(
                "POST /api/v1/auth/login?session=a8f93j2&token=expired [IP: 192.168.10.45] [Agent: Mozilla/5.0] [ERR-0040-AUTH]",
                "GET /api/v2/products/search?q=laptop&sort=asc [IP: 10.0.2.15] [Agent: Chrome/110.0] [ERR-0200-OK]",
                "DELETE /api/v1/admin/drop_table?confirm=true&force=1 [IP: 172.16.254.88] [Agent: ScriptBot/1.2] [ERR-0500-SYS]",
                "GET /api/v1/user/profile?id=9921&token=xyz [IP: 192.168.10.102] [Agent: Firefox/109.0] [ERR-0403-FORB]"
            );
            $listaResultados.Clear();

            foreach ($linea in ($lineas)) {
                $linea = ($linea.Trim());
                if ([string]::IsNullOrWhiteSpace($linea)) { continue; }

                # Requisito 4 (Filtrado de seguridad): Ignorar las líneas que tengan ERR-0200-OK
                if ($linea.Contains("ERR-0200-OK")) { continue; }

                # Requisito 1: Separar por espacios para sacar el Método [0] y la URL [1], y cortar la URL en el '?'
                $espacios = ($linea.Split(' '));
                $metodo = ($espacios[0].Trim());
                $urlCompleta = ($espacios[1].Trim());
                $rutaLimpia = ($urlCompleta.Split('?')[0]);

                # Truco: Cortamos por el corchete '[' para sacar fácilmente la IP [1], el Agente [2] y el Error [3]
                $bloquesCorchetes = ($linea.Split('['));

                # Requisito 2 (GDPR): Limpiar la IP, romperla por los puntos '.' y cambiar el último octeto por '***'
                $ipLimpia = ($bloquesCorchetes[1].Replace('IP:', '').Replace(']', '').Trim());
                $octetos = ($ipLimpia.Split('.'));
                $ipEnmascarada = "$($octetos[0]).$($octetos[1]).$($octetos[2]).***";

                # Extraer navegador (Agent)
                $agente = ($bloquesCorchetes[2].Replace('Agent:', '').Replace(']', '').Trim());

                # Requisito 3: De "ERR-0040-AUTH", cortamos por '-' y cogemos el del medio [1] -> "0040"
                $bloqueErr = ($bloquesCorchetes[3].Replace(']', '').Trim());
                $codigoError = ($bloqueErr.Split('-')[1]);

                # Requisito 5: Crear el objeto con las columnas exactas pedidas en la tabla
                $obj = [PSCustomObject]@{
                    Method    = ($metodo);
                    CleanPath = ($rutaLimpia);
                    MaskedIP  = ($ipEnmascarada);
                    ErrorCode = ($codigoError);
                    Agent     = ($agente);
                };
                $listaResultados.Add($obj);
            }
            $listaResultados | Format-Table -AutoSize;
            Pause;
        }

        "6" {
            # ==================================================================
            # PR0406: NORMALIZACIÓN Y SANEAMIENTO DE INVENTARIO DE RED
            # Qué hay que hacer: Nombres de equipo en minúsculas y con guion medio '-',
            # unificar todas las direcciones MAC a formato XX:XX:XX:XX:XX:XX en mayúsculas,
            # rellenar números de serie con ceros a la izquierda hasta 6 letras, y descartar RETIRED.
            # ==================================================================

            $lineas = @(
                "DEV-01 | MAC:00-1A-2B-3C-4D-5E | RAM:512MB | SN:a1b2 | STATUS:ACTIVE",
                "switch_core_02 | MAC:001a.2b3c.4d5f | RAM:2GB | SN:X9Y8Z | STATUS:MAINTENANCE",
                "router-edge-03 | MAC:00-1A-2B-3C-4D-60 | RAM:1024MB | SN:f4e3d2 | STATUS:ACTIVE",
                "core_switch_04 | MAC:00:1a:2b:3c:4d:61 | RAM:4GB | SN:7m8n | STATUS:RETIRED"
            );
            $listaResultados.Clear();

            foreach ($linea in ($lineas)) {
                $linea = ($linea.Trim());
                if ([string]::IsNullOrWhiteSpace($linea)) { continue; }

                # Separamos las 5 columnas usando la barra vertical '|'
                $campos = ($linea.Split('|'));

                # Requisito 1: Nombre del dispositivo en minúsculas y cambiando '_' por '-'
                $device = ($campos[0].Trim().ToLower().Replace('_', '-'));

                # Requisito 2: Dejar la MAC solo con los 12 caracteres en mayúsculas (quitando -, . y :) y agrupar de 2 en 2 con Substring
                $macCruda = ($campos[1].Replace('MAC:', '').Replace('-', '').Replace('.', '').Replace(':', '').Trim().ToUpper());
                $macLimpia = "$($macCruda.Substring(0,2)):$($macCruda.Substring(2,2)):$($macCruda.Substring(4,2)):$($macCruda.Substring(6,2)):$($macCruda.Substring(8,2)):$($macCruda.Substring(10,2))";

                # Requisito 4: Extraer RAM
                $ram = ($campos[2].Replace('RAM:', '').Trim());

                # Requisito 3: Número de serie en mayúsculas y con PadLeft(6, '0') para que tenga siempre 6 caracteres
                $sn = ($campos[3].Replace('SN:', '').Trim().ToUpper().PadLeft(6, '0'));

                # Requisito 5: Extraer estado y descartar el equipo si está 'RETIRED'
                $status = ($campos[4].Replace('STATUS:', '').Trim());
                if ($status -eq 'RETIRED') { continue; }

                # Requisito 6: Crear el objeto limpio
                $obj = [PSCustomObject]@{
                    Device       = ($device);
                    MAC          = ($macLimpia);
                    RAM          = ($ram);
                    SerialNumber = ($sn);
                    Status       = ($status);
                };
                $listaResultados.Add($obj);
            }
            $listaResultados | Format-Table -AutoSize;
            Pause;
        }

        "7" {
            # ==================================================================
            # EJERCICIOS DE LOS APUNTES DE TEORÍA (APARTADO 4: CONTROL DE FLUJO)
            # ==================================================================

            # Ejemplo Apuntes 4.4: Recorrer carpetas de usuarios en C:\Users pero saltar Administrator y Public con 'continue'
            $usuarios = Get-ChildItem "C:\Users" -ErrorAction SilentlyContinue;
            foreach ($u in ($usuarios)) {
                if (($u.Name -eq "Administrator") -or ($u.Name -eq "Public")) { continue; }
                Write-Host "Usuario auditado: $($u.Name)";
            }

            # Ejemplo Apuntes 4.3.3: Bucle 'for' clásico para hacer 4 intentos de Ping (Test-Connection)
            for ($i = 1; $i -le 2; $i++) {
                Write-Host "Intento de ping #$i a 8.8.8.8...";
                Test-Connection -ComputerName "8.8.8.8" -Count 1 -Quiet;
            }
            Pause;
        }

        "8" {
            # ==================================================================
            # EXPORTACIÓN A CSV USANDO SPLATTING (PR0402 Y FINAL DE PR0404/05/06)
            # Qué hace: Empaqueta los parámetros de Export-Csv en una tabla hash @{ }
            # y se los pasa al comando con '@' en lugar de escribir una línea gigante.
            # ==================================================================
            if (($listaResultados.Count) -gt 0) {
                $parametrosCSV = @{
                    Path              = "C:\Cloud_computing\salida_examen.csv";
                    NoTypeInformation = ($true);
                    Encoding          = "UTF8";
                };
                $listaResultados | Export-Csv @parametrosCSV;
                Write-Host "Exportado con éxito a C:\Cloud_computing\salida_examen.csv" -ForegroundColor Green;
            } else {
                Write-Host "Primero ejecuta las opciones 4, 5 o 6 para llenar la lista." -ForegroundColor Red;
            }
            Pause;
        }

        "9" { Write-Host "Saliendo..." -ForegroundColor Cyan; }
        Default { Write-Host "Opción no válida" -ForegroundColor Red; Pause; }
    }
} while ($opcion -ne "9");