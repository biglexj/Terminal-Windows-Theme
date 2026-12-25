# Autocompletado Chocolatey y PowerToys CommandNotFound.
# No importar dos veces desde Documentos y el repositorio.
# Mise: integrar herramientas y entorno en las terminales nuevas.
# Las tareas también funcionan con -NoProfile: mise carga su configuración.
if (Get-Command mise -CommandType Application -ErrorAction SilentlyContinue) {
    mise activate pwsh | Out-String | Invoke-Expression
}

if ($env:BIGLEX_PROFILE_MINIMAL -eq '1') { return }
if ($env:ChocolateyInstall) {
    $chocoProfile = Join-Path $env:ChocolateyInstall 'helpers/chocolateyProfile.psm1'
    if (Test-Path -LiteralPath $chocoProfile) {
        Import-Module $chocoProfile -ErrorAction SilentlyContinue
    }
}
if (Get-Module -ListAvailable -Name Microsoft.WinGet.CommandNotFound) {
    Import-Module Microsoft.WinGet.CommandNotFound -ErrorAction SilentlyContinue
}
