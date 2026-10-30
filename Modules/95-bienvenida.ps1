if ($env:BIGLEX_PROFILE_MINIMAL -eq '1') { return }
# Pantalla al iniciar. Desactivar definiendo BIGLEX_PROFILE_BANNER=0.
if ($env:BIGLEX_PROFILE_BANNER -ne '0') {

    function Show-MatrixBanner {
        param([string]$Banner)

        $lines = @($Banner -split '\r?\n')
        $frames = 12
        $noise = @('░', '▒', '▓', '#', '+', '*')
        $rng = [Random]::new()

        $animate = $env:BIGLEX_PROFILE_ANIMATION -ne '0'

        try {
            if ($Host.UI.RawUI.WindowSize.Width -lt 72) {
                $animate = $false
            }
        } catch {
            $animate = $false
        }

        if (-not $animate) {
            foreach ($line in $lines) {
                Write-Host $line -ForegroundColor Green
            }
            return
        }

        # Marco superior
        foreach ($line in $lines[0..1]) {
            Write-Host $line -ForegroundColor Green
        }

        # Las seis filas del logo ASCII
        $logo = @($lines[2..7])
        $levels = @()

        foreach ($line in $logo) {
            $rowLevels = [int[]]::new($line.Length)

            for ($i = 0; $i -lt $line.Length; $i++) {
                $rowLevels[$i] = $rng.Next(1, $frames + 1)
            }

            $levels += ,$rowLevels
        }

        # Construcción progresiva
        for ($frame = 1; $frame -le $frames; $frame++) {

            if ($frame -gt 1) {
                Write-Host "`e[6A" -NoNewline
            }

            for ($row = 0; $row -lt 6; $row++) {
                $output = [System.Text.StringBuilder]::new()

                for ($col = 0; $col -lt $logo[$row].Length; $col++) {
                    $char = $logo[$row][$col]

                    if ($char -eq ' ') {
                        $value = ' '
                    }
                    elseif ($levels[$row][$col] -le $frame) {
                        $value = $char
                    }
                    else {
                        $value = $noise[$rng.Next($noise.Count)]
                    }

                    [void]$output.Append($value)
                }

                Write-Host $output.ToString() -ForegroundColor Green
            }

            if ($frame -lt $frames) {
                Start-Sleep -Milliseconds 40
            }
        }

        # Resto del banner sin animación
        for ($i = 8; $i -lt $lines.Count; $i++) {
            Write-Host $lines[$i] -ForegroundColor Green
        }
    }

    $banner = @'
╔═════════════════════════════════════════════════════════════════╗
║                        W E L C O M E   T O                      ║
║      ─────────────────────────────────────────────────────      ║
║                                                                 ║
║      ██████╗ ██╗ ██████╗ ██╗     ███████╗██╗  ██╗      ██╗      ║
║      ██╔══██╗██║██╔════╝ ██║     ██╔════╝╚██╗██╔╝      ██║      ║
║      ██████╔╝██║██║  ███╗██║     █████╗   ╚███╔╝       ██║      ║
║      ██╔══██╗██║██║   ██║██║     ██╔══╝   ██╔██╗       ██║      ║
║      ██████╔╝██║╚██████╔╝███████╗███████╗██╔╝ ██╗   ██╗██║      ║
║      ╚═════╝ ╚═╝ ╚═════╝ ╚══════╝╚══════╝╚═╝  ╚═╝   ╚═╝╚═╝      ║
║                                                                 ║
║           CLI Version 3.0.0 • Build: CREATOR-EDITION            ║
║                                                                 ║
║     🎨 Content Creator | 💻 Developer | 🎵 JPop Enthusiast      ║
║     🦀 Rust • Astro • Python | 🎬 DaVinci • Blender • OBS       ║
║                                                                 ║
║              > Ready to create amazing content...               ║
║                                                                 ║
╚═════════════════════════════════════════════════════════════════╝
'@
    # Mostrar el banner en verde sin cambiar su ASCII original
    Show-MatrixBanner -Banner $banner
    if (Get-Command Get-CimInstance -ErrorAction SilentlyContinue) {
        Show-SystemInfoTable
    }
}
Write-Host "`nTerminal Biglex J cargada. Comandos: help | aliases" -ForegroundColor Cyan
$ProfileDuration = ((Get-Date) - $ProfileStartTime).TotalMilliseconds
Write-Host ("Perfil cargado en {0:N0} ms" -f $ProfileDuration) -ForegroundColor DarkGray
