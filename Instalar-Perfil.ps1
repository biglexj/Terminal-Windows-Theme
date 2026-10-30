# Ejecución opcional y segura del puente en Documentos.
# Por defecto NO cambia archivos; solo actúa con -Apply.
param([switch]$Apply)

$repoMain = Join-Path $PSScriptRoot 'Microsoft.PowerShell_profile.ps1'
$bootstrap = Join-Path $PSScriptRoot 'Bootstrap\Microsoft.PowerShell_profile.ps1'
$destination = 'D:\Documentos\PowerShell\Microsoft.PowerShell_profile.ps1'

if (!(Test-Path -LiteralPath $repoMain)) { throw "No se encontró el perfil principal: $repoMain" }
if (!(Test-Path -LiteralPath $bootstrap)) { throw "No se encontró el puente: $bootstrap" }

Write-Host "Repositorio actual: $PSScriptRoot" -ForegroundColor Cyan
Write-Host "Destino (Documentos): $destination" -ForegroundColor Cyan
Write-Host "Perfil activo de esta sesión: $PROFILE" -ForegroundColor Yellow
if ([string]$PROFILE -ne $destination) {
    Write-Warning 'El $PROFILE actual es diferente del destino solicitado. Comprueba si estás en pwsh 7 o Windows PowerShell 5.1.'
}
if (!$Apply) {
    Write-Host 'Vista previa. Si las rutas están bien, ejecuta: .\Instalar-Perfil.ps1 -Apply' -ForegroundColor Green
    return
}

$expectedRoot = 'D:\Proyectos\4. Temas\2. Windows\Terminal Windows'
if ($PSScriptRoot.TrimEnd('\') -ne $expectedRoot) {
    throw "Primero copia los archivos al repositorio final: $expectedRoot"
}
$folder = Split-Path -Parent $destination
if (!(Test-Path -LiteralPath $folder)) { New-Item -Path $folder -ItemType Directory -Force | Out-Null }
if (Test-Path -LiteralPath $destination) {
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $backup = "$destination.backup-$stamp"
    Copy-Item -LiteralPath $destination -Destination $backup -ErrorAction Stop
    Write-Host "Respaldo creado: $backup" -ForegroundColor Yellow
}
Copy-Item -LiteralPath $bootstrap -Destination $destination -Force -ErrorAction Stop
Write-Host 'Puente instalado. Abre una nueva terminal para comprobarlo.' -ForegroundColor Green
