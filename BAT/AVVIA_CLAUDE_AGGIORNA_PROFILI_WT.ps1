# AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1
# Crea o aggiorna i profili di Windows Terminal di RUST_PROJECT. Si generano dal DISCO: un profilo per la radice
# ("RUST_PROJECT") e uno per ogni cartella di livello (NN_CODICE) e per BAT. Quando nasce un livello nuovo basta
# rilanciare lo script (o la voce del navigatore) e compare il suo profilo.
# Ogni profilo: cartella di avvio, etichetta (tabTitle) = nome del livello, colore, comando "claude".
#
# Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1 [-Prova]
#   -Prova  mostra cosa scriverebbe, senza toccare settings.json.
# Tocca solo i profili con guid 5a7d3000-... (anche per toglierli se la cartella non esiste piu'); gli altri (anche i vecchi "ACCESS ...") restano uguali.
# Prima di scrivere fa un backup di settings.json e, se il file risultante non e' valido, lo ripristina.
# Log: LOG\PROFILI_WT\WT_<data_ora>_LOG.txt. Uscita: 0 OK, 2 errore.
param([switch]$Prova)
$ErrorActionPreference = 'Stop'
$Radice = Split-Path -Parent $PSScriptRoot
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\PROFILI_WT'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "WT_${Stamp}_LOG.txt"
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }

$settingsPath = Join-Path $env:LOCALAPPDATA 'Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json'
if (-not (Test-Path $settingsPath)) { Log "ERRORE: settings.json non trovato: $settingsPath"; exit 2 }

# Comando di avvio: cartella di lavoro = startingDirectory, poi Claude Code.
$cmdLine = '%SystemRoot%\System32\cmd.exe /k chcp 65001 >nul & set CLAUDE_CODE_DISABLE_TERMINAL_TITLE=1 & claude'

# Colori (tabColor): uno per livello, stabile nel tempo. I livelli non elencati usano il grigio scuro.
$coloreRadice = '#CE422B'
$colori = @{
    '01' = '#828282'; '02' = '#8D6E63'; '03' = '#F2C94C'; '04' = '#27AE60'; '05' = '#F2994A'
    '06' = '#2F80ED'; '07' = '#9B51E0'; '08' = '#F06292'; '09' = '#56CCF2'; '96' = '#BDBDBD'
    '97' = '#4F4F4F'; '99' = '#16A085'; 'BAT' = '#A1887F'
}
function Guid-Per($sigla) {
    # sigla = 2 caratteri esadecimali: livello (es. 04), 'aa' radice, 'ba' BAT
    '{5a7d3000-3c4b-4e8a-9f10-7b2c3d4e5f' + $sigla + '}'
}

$defs = New-Object System.Collections.Generic.List[object]
$defs.Add([pscustomobject]@{ guid = (Guid-Per 'aa'); name = 'RUST_PROJECT'; tabTitle = 'RUST_PROJECT'; tabColor = $coloreRadice; startingDirectory = $Radice })
Get-ChildItem -LiteralPath $Radice -Directory | Where-Object { $_.Name -match '^\d\d_' -and $_.Name -ne '98_TARGET' } | Sort-Object Name | ForEach-Object {
    $n = $_.Name.Substring(0, 2)
    $col = $colori[$n]; if (-not $col) { $col = '#4F4F4F' }
    $defs.Add([pscustomobject]@{ guid = (Guid-Per $n); name = "RUST $($_.Name)"; tabTitle = $_.Name; tabColor = $col; startingDirectory = $_.FullName })
}
$bat = Join-Path $Radice 'BAT'
if (Test-Path $bat) { $defs.Add([pscustomobject]@{ guid = (Guid-Per 'ba'); name = 'RUST BAT'; tabTitle = 'BAT'; tabColor = $colori['BAT']; startingDirectory = $bat }) }

$profilesToWrite = foreach ($d in $defs) {
    [pscustomobject]@{
        guid = $d.guid; name = $d.name; tabTitle = $d.tabTitle; tabColor = $d.tabColor
        startingDirectory = $d.startingDirectory; commandline = $cmdLine; hidden = $false
        font = [pscustomobject]@{ size = 14 }
    }
}
Log "profili da scrivere: $($profilesToWrite.Count)"
foreach ($p in $profilesToWrite) { Log ('  {0,-22} {1}  {2}' -f $p.name, $p.tabColor, $p.startingDirectory) }
if ($Prova) { Log 'PROVA: settings.json non toccato.'; Log 'ESITO: OK (prova)'; exit 0 }

$backupPath = "$settingsPath.bak-$Stamp"
Copy-Item -LiteralPath $settingsPath -Destination $backupPath
Log "backup creato: $backupPath"
try {
    $json = Get-Content -LiteralPath $settingsPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $defGuids = @($profilesToWrite | ForEach-Object { $_.guid })
    # tolgo anche i profili RUST (guid 5a7d3000-...) che non si generano piu' (cartella rinominata o tolta)
    $kept = @($json.profiles.list | Where-Object { ($defGuids -notcontains $_.guid) -and (-not ([string]$_.guid).StartsWith('{5a7d3000-')) })
    $json.profiles.list = @($kept) + @($profilesToWrite)
    $out = $json | ConvertTo-Json -Depth 32
    [System.IO.File]::WriteAllText($settingsPath, $out, (New-Object System.Text.UTF8Encoding($false)))
    $null = Get-Content -LiteralPath $settingsPath -Raw -Encoding UTF8 | ConvertFrom-Json
    Log 'settings.json aggiornato e valido.'
    Log 'Per usare un profilo: wt -p "RUST_PROJECT"  (oppure AVVIA_CLAUDE_RUST_PROJECT.bat nella cartella madre, oppure il navigatore).'
    Log 'ESITO: OK'
    exit 0
}
catch {
    Copy-Item -LiteralPath $backupPath -Destination $settingsPath -Force
    Log "ERRORE: settings.json non valido, ripristinato il backup. Dettaglio: $($_.Exception.Message)"
    Log 'ESITO: ERRORE'
    exit 2
}
