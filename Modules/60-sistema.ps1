# Informacion de sistema, software, puertos y variables de entorno.
function system-info {
    fastfetch
}

function check-space {
    Write-Host "" -ForegroundColor Yellow
    Get-PSDrive -PSProvider FileSystem | Where-Object { $_.Used -ne $null } | ForEach-Object {
        $total = [math]::Round($_.Used / 1GB + $_.Free / 1GB, 1)
        $used  = [math]::Round($_.Used / 1GB, 1)
        $pct   = if ($total -gt 0) { [math]::Round($used / $total * 100) } else { 0 }
        $bar   = "#" * [math]::Floor($pct / 5) + "-" * (20 - [math]::Floor($pct / 5))
        Write-Host "  $($_.Name):  [$bar] $used/$total GB ($pct%)"
    }
}


# Configuracion del perfil (siempre edita la version del repositorio)
function update-profile { . $PROFILE; Write-Host 'Perfil recargado.' -ForegroundColor Green }
function edit-profile { code (Join-Path $BiglexProfileRoot 'Microsoft.PowerShell_profile.ps1') }
function edit-profile-module { param([string]$Name = '00-rutas.ps1'); code (Join-Path $BiglexProfileRoot "Modules/$Name") }

function apps {
    Write-Host "`n╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║              📦 APLICACIONES INSTALADAS (winget)               ║" -ForegroundColor Cyan
    Write-Host "╚════════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan
    winget list --source winget --disable-interactivity
}

function apps-search {
    param([string]$query)
    if ($query) {
        winget search $query --source winget
    } else {
        Write-Host "Uso: apps-search <nombre>" -ForegroundColor Yellow
    }
}

function apps-upgrade {
    Write-Host "🔄 Buscando actualizaciones disponibles..." -ForegroundColor Cyan
    winget upgrade --source winget
}

function apps-install {
    param([string]$app)
    if ($app) {
        winget install $app
    } else {
        Write-Host "Uso: apps-install <nombre-app>" -ForegroundColor Yellow
    }
}

# ===========================
# 🌐 PUERTOS Y SERVICIOS
# ===========================

function ports {
    Write-Host "`n╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Magenta
    Write-Host "║              🌐 PUERTOS EN USO                                ║" -ForegroundColor Magenta
    Write-Host "╚════════════════════════════════════════════════════════════════╝`n" -ForegroundColor Magenta
    netstat -ano | Select-String "LISTENING" | ForEach-Object {
        $line = $_ -split '\s+'
        $port = $line[1] -split ':' | Select-Object -Last 1
        $processId = $line[-1]
        $proc = Get-Process -Id $processId -ErrorAction SilentlyContinue | Select-Object -ExpandProperty ProcessName
        [PSCustomObject]@{
            Puerto = $port
            PID = $processId
            Proceso = $proc
        }
    } | Sort-Object { [int]$_.Puerto } | Format-Table -AutoSize
}

function services {
    Write-Host "`n╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║              ⚙️ SERVICIOS DEL SISTEMA                         ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════════╝`n" -ForegroundColor Green
    Get-Service | Where-Object {$_.Status -eq "Running"} | Select-Object Name, DisplayName, Status | Sort-Object Name | Format-Table -AutoSize
}

function my-ip {
    Write-Host "`n🌐 Tu dirección IP pública:" -ForegroundColor Cyan
    (Invoke-WebRequest -Uri "https://api.ipify.org" -UseBasicParsing).Content
    Write-Host "`n🏠 IPs locales:" -ForegroundColor Yellow
    Get-NetIPAddress -AddressFamily IPv4 | Where-Object {$_.IPAddress -ne "127.0.0.1"} | Select-Object InterfaceAlias, IPAddress | Format-Table -AutoSize
}

# ===========================
# 🛤️ VARIABLES DE ENTORNO / PATH
# ===========================

function path {
    # Abrir editor de variables de entorno del usuario
    rundll32.exe sysdm.cpl,EditEnvironmentVariables
    Write-Host "📂 Abriendo variables de entorno del usuario..." -ForegroundColor Cyan
}

function path-admin {
    # Abrir editor de variables de entorno del sistema (requiere admin)
    Start-Process "SystemPropertiesAdvanced.exe" -Verb RunAs
    Write-Host "🔐 Abriendo variables de entorno del sistema (Admin)..." -ForegroundColor Yellow
}

function path-show {
    # Mostrar PATH actual dividido por secciones
    Write-Host "`n╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║              🛤️ VARIABLES DE ENTORNO (PATH)                   ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════════╝`n" -ForegroundColor Green

    Write-Host "👤 PATH DEL USUARIO:" -ForegroundColor Yellow
    $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
    if ($userPath) {
        $userPath -split ";" | Where-Object { $_ } | ForEach-Object {
            Write-Host "  • $_" -ForegroundColor Gray
        }
    }

    Write-Host "`n🔐 PATH DEL SISTEMA:" -ForegroundColor Yellow
    $sysPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
    if ($sysPath) {
        $sysPath -split ";" | Where-Object { $_ } | ForEach-Object {
            Write-Host "  • $_" -ForegroundColor DarkGray
        }
    }
}

function env-show {
    # Mostrar todas las variables de entorno
    Write-Host "`n╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Magenta
    Write-Host "║              🌐 VARIABLES DE ENTORNO                          ║" -ForegroundColor Magenta
    Write-Host "╚════════════════════════════════════════════════════════════════╝`n" -ForegroundColor Magenta

    Write-Host "👤 VARIABLES DEL USUARIO:" -ForegroundColor Yellow
    [Environment]::GetEnvironmentVariables("User") | Format-Table -AutoSize

    Write-Host "`n🔐 VARIABLES DEL SISTEMA:" -ForegroundColor Yellow
    [Environment]::GetEnvironmentVariables("Machine") | Format-Table -AutoSize
}

function Show-SystemInfoTable {
    # Calcular uptime correctamente
    $lastBootTime = (Get-CimInstance -ClassName Win32_OperatingSystem).LastBootUpTime
    $uptime = (Get-Date) - $lastBootTime

    # Formatear los valores antes de crear la tabla
    $data = @(
        @{ Label = " S.O";       Value = (Get-CimInstance -Class Win32_OperatingSystem).Caption },
        @{ Label = " Equipo";    Value = $env:COMPUTERNAME },
        @{ Label = " Usuario";   Value = $env:USERNAME },
        @{ Label = " Uptime";    Value = "{0:dd}d {0:hh}h {0:mm}m" -f $uptime },
        @{ Label = " Fecha";     Value = Get-Date -Format 'dd/MM/yyyy HH:mm' },
        @{ Label = " PowerShell";Value = "v$($PSVersionTable.PSVersion.Major).$($PSVersionTable.PSVersion.Minor)" }
    )

    # Usar el mismo ancho que el banner (67 caracteres)
    $tableWidth = 67
    $colors = @('Green', 'Yellow', 'Magenta', 'Blue', 'Cyan', 'Red')

    # Línea superior
    Write-Host ("┌" + "─" * ($tableWidth - 2) + "┐") -ForegroundColor $colors[0]

    # Filas de datos
    $data | ForEach-Object -Begin { $i = 0 } -Process {
        $row = $_
        $textColor = $colors[$i % $colors.Length]
        $borderColor = $colors[0]

        $left = $row.Label.PadRight(20)
        $right = $row.Value

        # Calcular espacios para llenar exactamente el ancho de la tabla
        $contentLength = $left.Length + 3 + $right.Length
        $padding = $tableWidth - $contentLength - 2
        if ($padding -lt 0) { $padding = 0 }

        # Línea de contenido
        Write-Host "│" -ForegroundColor $borderColor -NoNewline
        Write-Host "$left | $right" -ForegroundColor $textColor -NoNewline
        Write-Host (" " * $padding) -NoNewline
        Write-Host "│" -ForegroundColor $borderColor
        $i++
    }

    # Línea inferior
    Write-Host ("└" + "─" * ($tableWidth - 2) + "┘") -ForegroundColor $colors[0]
}

# Compatibilidad: antes "install" terminaba resolviendo a WinGet.
