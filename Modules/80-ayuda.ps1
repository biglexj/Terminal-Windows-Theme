# Referencia centralizada de comandos, sin bloques extensos duplicados.
function Show-Help {
    $sections = [ordered]@{
        'NAVEGACION' = @('.. / ... / ....', 'bjpro / bjpros / bjdes / bjdoc / bjimg / bjmus / bjvid', 'bjass / bjdav / bjyt / bjmarca', 'proyectos = listar todos los alias de proyectos (prisma, prisma-up, lienzo, aurora, ...)', 'aurora cd frontend|backend|hub|supabase|docs')
        'GIT Y BUN' = @('gs / ga / gc / gp / gpl / bj-sync', 'dev / build / start', 'bi o bun-install = bun install', 'install = winget install')
        'ECOSISTEMA' = @('update-apps = verificar GitHub y actualizar catálogo', 'update-apps -Check = solo consultar', 'update-apps -App luna-fetch = una app', 'Ctrl + Alt + Shift + U = actualizar desde AutoHotkey')
        'AURORA WINDOWS' = @('aurora help', 'aurora dev|web|frontend|backend|hub|ely', 'aurora check|pull|build|start|stop|restart', 'aurora-ssh / aurora-start-linux / aurora-stop-linux / aurora-check-linux')
        'SCRIPTS' = @('new-project / init-docs', 'clonar-est / crear-sub / undo-org / renombrar-it', 'sfx-gen / wav2flac / metadata-extract / metadata-merge / metadata-sync', 'crear-est-python / crear-est-html / crear-est-backend', 'yt-notion-sync / screaming')
        'CREATIVIDAD' = @('color-palette / bgm / open-biglexj / open-youtube')
        'SISTEMA' = @('system-info / check-space / ports / services / my-ip', 'apps / apps-search / apps-upgrade / install', 'path / path-admin / path-show / env-show')
        'PERSONALIZACION' = @('update-profile / edit-profile / edit-profile-module', 'ahk / ahk-reload / ahk-status / ahk-alias', 'codex-go / cg / ocgo')
    }
    Write-Host "`n📚 BIGLEX J - REFERENCIA DEL PERFIL" -ForegroundColor Cyan
    foreach ($heading in $sections.Keys) {
        Write-Host "`n$heading" -ForegroundColor Yellow
        foreach ($item in $sections[$heading]) { Write-Host "  $item" -ForegroundColor Gray }
    }
    Write-Host "`nNota: Get-Help sigue disponible para ayuda nativa de PowerShell." -ForegroundColor DarkGray
}
function Show-Aliases {
    Write-Host "`n🚀 Comandos Biglex J por categoria (usa help para detalles)" -ForegroundColor Cyan
    foreach ($name in @('aurora', 'aurora-dev', 'aurora-web', 'aurora-frontend', 'aurora-backend', 'aurora-check', 'server', 'gs', 'ga', 'gc', 'gp', 'gpl', 'dev', 'build', 'start', 'bi', 'install', 'update-apps', 'new-project', 'init-docs', 'ahk', 'bgm', 'edit-profile', 'edit-profile-module')) {
        if (Get-Command $name -ErrorAction SilentlyContinue) { Write-Host "  $name" -ForegroundColor Gray }
    }
}
