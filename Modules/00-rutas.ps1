# Rutas centrales. Cambia aqui los paths globales (solo una vez).
$Drive = 'D:'
$BiglexProjectsRoot = 'D:\Proyectos\biglexj'
$AuroraProjectRoot = Join-Path $BiglexProjectsRoot 'Aurora---Blog'
$AuroraFrontendRoot = Join-Path $AuroraProjectRoot 'frontend'
$PrismaUpscalerRoot = Join-Path $BiglexProjectsRoot 'prisma-upscaler'
$env:PRISMA_UPSCALER_URL = 'http://192.168.1.251:8085'
$env:POSH_THEMES_PATH = Join-Path $BiglexProfileRoot 'Themes'

# Servidor Aurora por SSH, cambiar si cambia de equipo o ruta.
$AuroraServer = 'biglexj@192.168.1.251'
$AuroraScripts = '/var/www/aurora-blog/scripts/server'
