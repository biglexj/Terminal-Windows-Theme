# Conexion y servicios en el host Linux Aurora
function aurora-ssh {
    if ($args.Count -eq 0) {
        ssh -t $AuroraServer
    } else {
        ssh -t $AuroraServer $args
    }
}
function aurora-start-linux { ssh -t $AuroraServer "bash $AuroraScripts/aurora-start.sh $args" }
function aurora-stop-linux  { ssh -t $AuroraServer "bash $AuroraScripts/aurora-stop.sh $args" }
function aurora-pull-linux  { ssh -t $AuroraServer "bash $AuroraScripts/aurora-pull.sh $args" }
function aurora-check-linux { ssh -t $AuroraServer 'export PATH="$HOME/.bun/bin:$HOME/.local/bin:$PATH"; bun run /var/www/aurora-blog/scripts/check-services.ts' }
