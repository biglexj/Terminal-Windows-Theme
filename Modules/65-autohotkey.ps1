# AutoHotkey y consulta de atajos.
function ahk {
    code "D:\Proyectos\4. Temas\2. Windows\AutoHotKey\biglexj.ahk"
}

function ahk-reload {
    if (Test-Path "D:\Proyectos\4. Temas\2. Windows\AutoHotKey\biglexj.ahk") {
        Start-Process "D:\Proyectos\4. Temas\2. Windows\AutoHotKey\biglexj.ahk"
        Write-Host "🔄 Configuración de AutoHotkey recargada" -ForegroundColor Green
    } else {
        Write-Host "❌ No se encontró el archivo AHK" -ForegroundColor Red
    }
}

function ahk-status {
    $proc = Get-Process -Name "AutoHotkey*" -ErrorAction SilentlyContinue
    if ($proc) {
        Write-Host "✅ AutoHotkey está activo (PID: $($proc.Id))" -ForegroundColor Green
    } else {
        Write-Host "❌ AutoHotkey no está en ejecución" -ForegroundColor Red
    }
}

function ahk-alias {
    $ahkPath = "D:\Proyectos\4. Temas\2. Windows\AutoHotKey\biglexj.ahk"
    if (!(Test-Path $ahkPath)) { Write-Host "No se encontro el archivo AHK" -ForegroundColor Red; return }

    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "    ATAJOS AUTOHOTKEY - BIGLEX J" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""

    $lines = Get-Content $ahkPath
    $currentSection = ""

    foreach ($line in $lines) {
        $line = $line.Trim()

        if ($line -match '^;\s*={3,}$') { continue }
        if ($line -match '^;\s*(ATAJOS PARA APLICACIONES|ATAJOS DE CARPETAS|CONTROLES MULTIMEDIA|GESTI[ÓO]N DEL ENTORNO|EXPANSI[ÓO]N DE TEXTO|EXPANSI[ÓO]N PARA STREAMING|POWER USER|CHAT Y STREAMING|UTILIDADES DE DESARROLLO|SOCIAL MEDIA|ATAJOS AURORA|ELY VOICE PIPELINE)') {
            $currentSection = $line -replace '^;\s*', ''
            Write-Host ""
            Write-Host ">> $currentSection" -ForegroundColor Yellow
            Write-Host ("--" * 30) -ForegroundColor DarkGray

            if ($currentSection -eq "Ely Voice Pipeline") {
                Write-Host ("  " + "Ctrl + Alt + Shift + I".PadRight(26)) -ForegroundColor Cyan -NoNewline
                Write-Host "-> Iniciar Ely Intelligence" -ForegroundColor White
                Write-Host ("  " + "Ctrl + Alt + Shift + O".PadRight(26)) -ForegroundColor Cyan -NoNewline
                Write-Host "-> Detener Ely Intelligence" -ForegroundColor White
                Write-Host ("  " + "Ctrl + Shift + E".PadRight(26)) -ForegroundColor Cyan -NoNewline
                Write-Host "-> Activar/Silenciar Micrófono" -ForegroundColor White
                Write-Host ("  " + "Ctrl + Shift + W".PadRight(26)) -ForegroundColor Cyan -NoNewline
                Write-Host "-> Activar/Desactivar Capturas (Visión)" -ForegroundColor White
                Write-Host ("  " + "Ctrl + Shift + Q".PadRight(26)) -ForegroundColor Cyan -NoNewline
                Write-Host "-> Captura de pantalla manual" -ForegroundColor White
                Write-Host ("  " + "Ctrl + Shift + Alt + K".PadRight(26)) -ForegroundColor Cyan -NoNewline
                Write-Host "-> Bloquear/Liberar atajos (E, W, Q)" -ForegroundColor White
            }
        }

        if ($line -match '^([#!^<>+*~$]*[^:\s]+)\s*::(.*)') {
            $key  = $Matches[1]
            if ($key -eq "^!+i") { continue }
            $rest = $Matches[2].Trim()
            $desc = ""
            if ($rest -match ';.*?-\s*(.+)$')  { $desc = $Matches[1].Trim() }
            elseif ($rest -match ';(.+)$')        { $desc = $Matches[1].Trim() }

            $mods = @()
            if ($key -match '\^') { $mods += "Ctrl" }
            if ($key -match '!')  { $mods += "Alt" }
            if ($key -match '\+') { $mods += "Shift" }
            if ($key -match '#')  { $mods += "Win" }
            $baseKey = if ($key -match '[a-zA-Z0-9_]+$') { $Matches[0].ToUpper() } else { [string]$key[-1] }
            $keyDisplay = if ($mods.Count -gt 0) { ($mods -join " + ") + " + " + $baseKey } else { $baseKey }

            if ($desc) {
                Write-Host ("  " + $keyDisplay.PadRight(26)) -ForegroundColor Cyan -NoNewline
                Write-Host "-> $desc" -ForegroundColor White
            }
        }

        if ($line -match '^:.*:([^:]+)::(.+)$') {
            $trigger     = $Matches[1]
            $replacement = $Matches[2]
            if ($replacement -match 'SendText\("(.+)"\)') { $replacement = $Matches[1] -replace "``n", " " }
            if ($replacement.Length -gt 45) { $replacement = $replacement.Substring(0, 42) + "..." }
            Write-Host ("  ::" + $trigger + "::").PadRight(22) -ForegroundColor White -NoNewline
            Write-Host "-> $replacement" -ForegroundColor DarkGray
        }
    }
    Write-Host ""
    Write-Host "  ahk = editar | ahk-reload = recargar" -ForegroundColor Cyan
    Write-Host ""
}

function ahk-shortcuts { ahk-alias }
