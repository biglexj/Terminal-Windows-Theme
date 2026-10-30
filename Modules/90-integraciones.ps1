# Autocompletado Chocolatey y PowerToys CommandNotFound.
# No importar dos veces desde Documentos y el repositorio.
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
# Mise se habilitara aqui cuando su configuracion y activacion esten listas.
