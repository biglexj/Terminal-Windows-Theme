# === codex-go MANAGED ALIASES ===
# Fuente del fork: D:\Proyectos\biglexj\codex-go\
# 'codex-go' se resuelve primero como función (GUI) por precedence sobre el .exe en PATH.
function codex-go {
    $gui = "D:\Proyectos\biglexj\codex-go\codex-go.ps1"
    if (-not (Test-Path $gui)) {
        Write-Host "[codex-go] GUI no encontrada en $gui" -ForegroundColor Red
        return
    }
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File $gui
}
# cg: atajo corto
Set-Alias -Name cg -Value codex-go -Force
# ocgo: atajo al binario (compatible con scripts que esperan 'ocgo')
function ocgo { & "D:\Proyectos\biglexj\codex-go\bin\codex-go.exe" @args }
# === END codex-go MANAGED ALIASES ===
