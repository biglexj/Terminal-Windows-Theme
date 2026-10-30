# Este archivo vive en Documentos; toda la configuracion esta en Git.
$BiglexMainProfile = 'D:\Proyectos\4. Temas\2. Windows\Terminal Windows\Microsoft.PowerShell_profile.ps1'
if (Test-Path -LiteralPath $BiglexMainProfile) {
    . $BiglexMainProfile
} else {
    Write-Warning "No se encontro el perfil versionado: $BiglexMainProfile"
}
