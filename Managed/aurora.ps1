# === AURORA MANAGED ALIASES (Windows) ===
# Se debe generar desde setup-windows-aliases.ps1.
# Fuente de verdad para estos comandos: Managed/aurora.ps1.
# AVISO: al integrar en el equipo, cambiar el destino del generador a ESTE archivo,
# nunca a $PROFILE ni al perfil principal del repositorio.

$AURORA_ROOT_WIN = $AuroraProjectRoot
$AURORA_SCRIPTS = Join-Path $AURORA_ROOT_WIN 'scripts\server'

function Invoke-AuroraBun {
    param(
        [Parameter(Mandatory = $true)][string]$ScriptName,
        [Parameter(ValueFromRemainingArguments = $true)][string[]]$ScriptArgs
    )
    Set-Location -LiteralPath $AURORA_ROOT_WIN
    bun run $ScriptName @ScriptArgs
}

# Comandos directos. Conservan los nombres utilizados en Windows.
function check-aurora         { Invoke-AuroraBun 'check' @args }
function aurora-check         { Invoke-AuroraBun 'check' @args }
function aurora-gemini-check  { Invoke-AuroraBun 'gemini-check' @args }
function bun-gemini-check     { aurora-gemini-check @args }
function gemini-check         { aurora-gemini-check @args }
function aurora-dev           { Invoke-AuroraBun 'dev' @args }
function aurora-web           { Invoke-AuroraBun 'web' @args }
function aurora-web-host      { Invoke-AuroraBun 'web:host' @args }
function aurora-frontend      { Invoke-AuroraBun 'frontend' @args }
function aurora-host          { Invoke-AuroraBun 'host' @args }
function aurora-frontend-host { Invoke-AuroraBun 'frontend:host' @args }
function aurora-backend       { Invoke-AuroraBun 'backend' @args }
function aurora-hub           { Invoke-AuroraBun 'aurora' @args }
function aurora-app           { Invoke-AuroraBun 'aurora' @args }
function aurora-ely           { Invoke-AuroraBun 'ely' @args }

function aurora-pull {
    $original = Get-Location
    try {
        Set-Location -LiteralPath $AURORA_ROOT_WIN
        Write-Host '🔄 Sincronizando superproyecto Aurora...' -ForegroundColor Cyan
        git pull
        if ($LASTEXITCODE -ne 0) {
            Write-Warning 'git pull falló; se canceló la sincronización de submódulos.'
            return
        }
        Write-Host '🔄 Sincronizando submódulos recursivamente...' -ForegroundColor Cyan
        git submodule sync --recursive
        if ($LASTEXITCODE -ne 0) { Write-Warning 'git submodule sync falló.'; return }
        git submodule update --init --recursive
        if ($LASTEXITCODE -ne 0) { Write-Warning 'git submodule update falló.'; return }
        Write-Host '📊 Estado de los submódulos:' -ForegroundColor Yellow
        git submodule status --recursive
    } finally {
        Set-Location -LiteralPath $original.Path
    }
}

function aurora-build {
    $buildFile = Join-Path $AURORA_SCRIPTS 'aurora-build.ps1'
    if (!(Test-Path -LiteralPath $buildFile)) { Write-Warning "No se encontró: $buildFile"; return }
    $buildArgs = @()
    if ($args.Count -gt 0) { $buildArgs = @('-Target', $args[0]) }
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $buildFile @buildArgs
}
Set-Alias -Name aurorabuild -Value aurora-build -Force

function aurora-start {
    $file = Join-Path $AURORA_SCRIPTS 'aurora-start.ps1'
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $file @args
}
function aurora-stop {
    $file = Join-Path $AURORA_SCRIPTS 'aurora-stop.ps1'
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $file @args
}

function aurora {
    if ($args.Count -eq 0) {
        Set-Location -LiteralPath $AURORA_ROOT_WIN
        return
    }

    $subcmd = $args[0].ToLowerInvariant().Trim()
    $rest = if ($args.Count -gt 1) { @($args[1..($args.Count - 1)]) } else { @() }

    # Tabla única para evitar funciones duplicadas dentro del despachador.
    $scripts = @{
        'dev' = 'dev'
        'web' = 'web'
        'web:host' = 'web:host'; 'web-host' = 'web:host'
        'frontend' = 'frontend'; 'front' = 'frontend'; 'fe' = 'frontend'
        'host' = 'host'; 'dev:host' = 'host'
        'frontend:host' = 'frontend:host'; 'frontend-host' = 'frontend:host'
        'backend' = 'backend'; 'api' = 'backend'
        'hub' = 'aurora'; 'app' = 'aurora'
        'ely' = 'ely'
        'preview' = 'preview'; 'preview:host' = 'preview:host'
        'check' = 'check'; 'status' = 'check'
    }

    if ($scripts.ContainsKey($subcmd)) {
        Invoke-AuroraBun $scripts[$subcmd] @rest
        return
    }

    switch ($subcmd) {
        'pull' { aurora-pull; return }
        'build' { aurora-build @rest; return }
        'start' { aurora-start @rest; return }
        'stop' { aurora-stop @rest; return }
        'restart' {
            aurora-stop @rest
            Start-Sleep -Seconds 1
            aurora-start @rest
            return
        }
        'cd' {
            $dest = if ($rest.Count -gt 0) { $rest[0].ToLowerInvariant().Trim() } else { '' }
            $folders = @{
                'frontend' = 'frontend'; 'front' = 'frontend'
                'backend' = 'backend'; 'back' = 'backend'
                'hub' = 'AuroraHub'
                'supabase' = 'supabase'
                'docs' = 'docs'
            }
            if ($folders.ContainsKey($dest)) {
                Set-Location -LiteralPath (Join-Path $AURORA_ROOT_WIN $folders[$dest])
            } else {
                Set-Location -LiteralPath $AURORA_ROOT_WIN
            }
            return
        }
        'root' { Set-Location -LiteralPath $AURORA_ROOT_WIN; return }
        'help' {
            Write-Host ''
            Write-Host '🌌 AURORA CLI (Windows)' -ForegroundColor Cyan
            Write-Host 'Uso: aurora <subcomando> [args]'
            Write-Host 'Desarrollo: dev, web, web:host, frontend, front, fe, host, frontend:host, backend, api, hub, app, ely, preview, preview:host' -ForegroundColor Green
            Write-Host 'Gestión: check, status, pull, build [target], start [servicio], stop [servicio], restart [servicio]' -ForegroundColor Green
            Write-Host 'Navegación: cd [frontend|backend|hub|supabase|docs], root'
            Write-Host 'Acceso directo: aurora-web, aurora-frontend, aurora-backend, aurora-ely, aurora-check, aurora-pull'
            return
        }
        default {
            Write-Warning "Subcomando desconocido: '$subcmd'. Usa 'aurora help'."
            return
        }
    }
}

Set-Alias -Name ely-core -Value aurora-ely -Option AllScope
# === END AURORA MANAGED ALIASES ===
