# Git y Bun en cualquier repositorio.
function touch {
    param([string]$Path)
    if (!(Test-Path $Path)) {
        New-Item -ItemType File -Path $Path | Out-Null
        Write-Host "✅ Archivo creado: $Path" -ForegroundColor Green
    } else {
        (Get-Item $Path).LastWriteTime = Get-Date
        Write-Host "🔄 Archivo actualizado: $Path" -ForegroundColor Yellow
    }
}

# Git shortcuts con feedback visual
function gs {
    git status
    Write-Host "📊 Estado del repositorio mostrado" -ForegroundColor Cyan
}

function ga {
    param([string]$files = ".")
    git add $files
    Write-Host "➕ Archivos agregados al staging" -ForegroundColor Green
}

function gc {
    param([string]$message)
    if ($message) {
        git commit -m $message
        Write-Host "💾 Commit realizado: $message" -ForegroundColor Green
    } else {
        Write-Host "❌ Necesitas un mensaje de commit" -ForegroundColor Red
    }
}

function gp {
    git push
    Write-Host "🚀 Cambios enviados al repositorio remoto" -ForegroundColor Green
}

function gpl {
    git pull
    Write-Host "⬇️  Cambios descargados del repositorio remoto" -ForegroundColor Blue
}

function bj-sync {
    param([string]$message = "Syncing changes from terminal")
    git pull
    git add .
    git commit -m $message
    git push
    Write-Host "✅ Sincronización completa" -ForegroundColor Green
}


# Bun (se conserva "install" para WinGet, que era la ultima definicion
# efectiva en el perfil original).
function dev { bun run dev @args }
function build { bun run build @args }
function start { bun start @args }
function bun-install { bun install @args }

# Versiones del ecosistema: actualiza el catálogo, sin publicar aplicaciones.
function Update-EcosystemApps {
    [CmdletBinding()]
    param(
        [string[]]$App,
        [switch]$Check,
        [string]$ReportPath
    )
    $auditScript = Join-Path $BiglexProjectsRoot 'Scripts/scripts/audit-ecosystem.ps1'
    if (-not (Test-Path -LiteralPath $auditScript)) {
        $auditScript = Join-Path $BiglexProjectsRoot 'Scripts/audit-ecosystem.ps1'
    }
    if (-not (Test-Path -LiteralPath $auditScript)) {
        throw "No se encontró el auditor de apps: $auditScript"
    }
    $options = @{ UpdateCatalog = -not $Check }
    if ($App) { $options.App = $App }
    if ($ReportPath) { $options.ReportPath = $ReportPath }
    & $auditScript @options
}
