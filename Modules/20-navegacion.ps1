# Navegacion por carpetas. Todas las rutas base vienen de 00-rutas.ps1
function .. { Set-Location ".." }
function ... { Set-Location "..\.." }
function .... { Set-Location "..\..\.." }

function bjpro { Set-Location "$Drive\Proyectos" }
function bjpros { Set-Location "$Drive\Proyectos\biglexj" }
function bjdes { Set-Location "$Drive\Descargas" }
function bjdoc { Set-Location "$Drive\Documentos" }
function bjimg { Set-Location "$Drive\Imágenes" }
function bjmus { Set-Location "$Drive\Música" }
function bjvid { Set-Location "$Drive\Vídeos" }
function bjass { Set-Location "$Drive\Assets" }
function bjdav { Set-Location "$Drive\Vídeos\DaVinci Resolve" }
function bjyt { Set-Location "$Drive\Imágenes\YouTube" }
function bjmarca { Set-Location "$Drive\Imágenes\Proyectos\Marca" }
function docs { Set-Location "$Drive\Proyectos\biglexj\Docs" }
# --- Navegación rápida Aurora ---
function aurora-frontend-cd { Set-Location $AuroraFrontendRoot }
function aurora-backend-cd  { Set-Location (Join-Path $AuroraProjectRoot "backend") }
function aurora-hub-cd      { Set-Location (Join-Path $AuroraProjectRoot "AuroraHub") }

# Prisma Upscaler
function upscaler { Set-Location $PrismaUpscalerRoot }
function upscale {
    param([Parameter(ValueFromRemainingArguments = $true)]$ArgsList)
    $bin = (Join-Path $PrismaUpscalerRoot "bin\upscale.exe")
    if (Test-Path $bin) {
        & $bin @ArgsList
    } else {
        prisma-upscaler-cli @ArgsList
    }
}
