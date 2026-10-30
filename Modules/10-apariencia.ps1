# Tema / iconos / PSReadLine. Se aplican solo si estan disponibles.
if ($env:BIGLEX_PROFILE_MINIMAL -eq '1') { return }

$ompTheme = Join-Path $env:POSH_THEMES_PATH 'biglexj.omp.json'
if ((Get-Command oh-my-posh -ErrorAction SilentlyContinue) -and (Test-Path $ompTheme)) {
    try { oh-my-posh init pwsh --config $ompTheme | Invoke-Expression }
    catch { Write-Warning "Oh My Posh: $($_.Exception.Message)" }
}
if (Get-Module -ListAvailable -Name Terminal-Icons) {
    Import-Module Terminal-Icons -ErrorAction SilentlyContinue
}
if (Get-Module -ListAvailable -Name PSReadLine) {
    Import-Module PSReadLine -ErrorAction SilentlyContinue
    # Las predicciones en lista requieren una version compatible de PSReadLine.
    try {
        Set-PSReadLineOption -PredictionViewStyle ListView -ErrorAction Stop
        Set-PSReadLineOption -PredictionSource History -ErrorAction Stop
    } catch { }
    try {
        Set-PSReadLineOption -HistorySearchCursorMovesToEnd
        Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
        Set-PSReadLineKeyHandler -Key 'Ctrl+d' -Function DeleteChar
        Set-PSReadLineKeyHandler -Key 'Ctrl+w' -Function BackwardDeleteWord
    } catch { }
}
