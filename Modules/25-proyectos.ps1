# Alias de navegacion rapida a proyectos en D:\Proyectos\biglexj
# Agrega o edita proyectos en $script:BiglexProjectMap (Carpeta -> Alias).
# Nota: el comando 'aurora' vive en Managed/aurora.ps1 (sin argumentos navega a Aurora---Blog
# y con subcomandos ejecuta el CLI de Aurora).

$script:BiglexProjectMap = [ordered]@{
    # --- Aurora ---
    'Aurora---Blog'           = @('aurora-blog')
    'Aurora---Blog\frontend'  = @('aurora-frontend-cd')
    'Aurora---Blog\backend'   = @('aurora-backend-cd')
    'Aurora---Blog\AuroraHub' = @('aurora-hub-cd')
    'Aurora-Codex-Provider'   = @('aurora-codex')
    'Aurora-Gemini-Provider'  = @('aurora-gemini')
    'AuroraHub'               = @('aurorahub')

    # --- Prisma ---
    'Prisma'                  = @('prisma')
    'Prisma-GPUI'             = @('prisma-gpui')
    'Prisma-Upscaler'         = @('prisma-upscaler', 'prisma-up', 'upscaler')
    'Prisma-Voice-Studio'     = @('prisma-voice', 'prisma-voice-studio')

    # --- Lienzo ---
    'Lienzo--Gallery'         = @('lienzo', 'lienzo-gallery')

    # --- Ely ---
    'ElyIntelligence'         = @('ely', 'elyintelligence')
    'Ely-Tesia'               = @('ely-tesia')
    'ElyX'                    = @('elyx')

    # --- DaVinci ---
    'DaVinci-Exportador'      = @('davinci-exportador')
    'DaVinciFlow'             = @('davinciflow')

    # --- Otros proyectos ---
    'biglexj'                 = @('biglexj')
    'Docs'                    = @('docs')
    'Gallery-DL-GUI'          = @('gallery-dl-gui')
    'Locuras En El Tiempo'    = @('locuras')
    'Luna---Fetch'            = @('luna', 'luna-fetch')
    'LyraFlow'                = @('lyra', 'lyraflow')
    'mi-historia'             = @('mi-historia')
    'MouziFlow'               = @('mouzi', 'mouziflow')
    'Nubix'                   = @('nubix')
    'Pixi---Store'            = @('pixi', 'pixi-store')
    'Scripts'                 = @('scripts')
    'Synapse'                 = @('synapse')
    'WinTTS'                  = @('wintts')
}

foreach ($entry in $script:BiglexProjectMap.GetEnumerator()) {
    $targetPath = Join-Path $BiglexProjectsRoot $entry.Key
    foreach ($aliasName in $entry.Value) {
        $action = {
            if (Test-Path -LiteralPath $targetPath) {
                Set-Location -LiteralPath $targetPath
            } else {
                Write-Warning "No se encontro la carpeta del proyecto: $targetPath"
            }
        }.GetNewClosure()

        Set-Item -Path "Function:global:$aliasName" -Value $action
    }
}

function proyectos {
    Write-Host "`n📂 ALIAS DE PROYECTOS ($BiglexProjectsRoot)" -ForegroundColor Cyan
    Write-Host "  aurora                         -> Aurora---Blog (CLI + navegacion en Managed/aurora.ps1)" -ForegroundColor DarkCyan
    foreach ($entry in $script:BiglexProjectMap.GetEnumerator()) {
        $aliasesText = ($entry.Value -join ', ').PadRight(30)
        Write-Host "  $aliasesText -> $($entry.Key)" -ForegroundColor Gray
    }
    Write-Host ""
}
