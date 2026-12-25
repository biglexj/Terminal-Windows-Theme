# BIGLEX J - Perfil principal versionado
# Entrada unica de configuracion. No colocar funciones aqui.
$ProfileStartTime = Get-Date
$BiglexProfileRoot = $PSScriptRoot

# Evita banners/modulos pesados al ejecutar pruebas o scripts -NoProfile
$script:BiglexModules = @(
    'Modules/00-rutas.ps1',
    'Modules/10-apariencia.ps1',
    'Modules/20-navegacion.ps1',
    'Modules/25-proyectos.ps1',
    'Modules/30-desarrollo.ps1',
    'Managed/aurora.ps1',
    'Modules/40-aurora-ssh.ps1',
    'Modules/50-herramientas.ps1',
    'Modules/60-sistema.ps1',
    'Modules/65-autohotkey.ps1',
    'Modules/70-creatividad.ps1',
    'Managed/codex-go.ps1',
    'Modules/80-ayuda.ps1',
    'Modules/85-aliases.ps1',
    'Modules/90-integraciones.ps1',
    'Modules/95-bienvenida.ps1'
)

foreach ($module in $script:BiglexModules) {
    $file = Join-Path $BiglexProfileRoot $module
    if (Test-Path -LiteralPath $file) {
        . $file
    } else {
        Write-Warning "No se encontro modulo del perfil: $file"
    }
}
