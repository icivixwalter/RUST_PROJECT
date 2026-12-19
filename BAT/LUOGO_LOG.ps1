<#
 LUOGO_LOG.ps1 - un solo posto per il nome del registro del navigatore, diverso per ogni luogo (casa, ufficio, ...).
 Regola: 97_REGOLE\REGOLE.md, regola 2.4 Log.
   Il luogo di questo PC sta in LOG\LUOGO_<NOME_PC>.txt (una riga: CASA, UFFICIO, SANGIORNO, ...): lo scrive il navigatore
   a ogni avvio (chiede dove ti trovi; ESC tiene quello attuale). LOG non va su git, quindi ogni PC tiene il suo.
   Se il file manca, il luogo e' il nome del PC (cosi' i log di due PC non si mescolano mai).
 Uso:  $NavLog = & (Join-Path $Radice 'BAT\LUOGO_LOG.ps1') -Radice $Radice            -> percorso di LOG\NAVIGATORE_<LUOGO>_LOG.MD
       $Luogo  = & (Join-Path $Radice 'BAT\LUOGO_LOG.ps1') -Radice $Radice -SoloLuogo -> CASA, UFFICIO, ... ('' se non impostato)
       -Imposta UFFICIO scrive il luogo di questo PC.
 Dai .bat:  for /f "delims=" %%i in ('powershell -NoProfile -ExecutionPolicy Bypass -File "%RADICE%\BAT\LUOGO_LOG.ps1" -Radice "%RADICE%"') do set "NAVLOG=%%i"
 Il registro nasce con un'intestazione Markdown e un blocco di testo: le righe restano una per evento anche nell'anteprima.
#>
param([string]$Radice = '', [switch]$SoloLuogo, [string]$Imposta = '')
if (-not $Radice) { $Radice = Split-Path -Parent $PSScriptRoot }
$dirLog = Join-Path $Radice 'LOG'
New-Item -ItemType Directory -Force -Path $dirLog | Out-Null
$pc = ($env:COMPUTERNAME -replace '[^A-Za-z0-9_]', '_').ToUpper()
$file = Join-Path $dirLog "LUOGO_$pc.txt"
if ($Imposta) {
    # scrive il luogo scelto (lettere, numeri, _): da qui in poi il registro di questo PC e' NAVIGATORE_<LUOGO>_LOG.MD
    $Imposta = $Imposta.Trim().ToUpper()
    if ($Imposta -notmatch '^[A-Z0-9_]{2,20}$') { Write-Error "luogo non valido: $Imposta"; exit 2 }
    Set-Content -Path $file -Value $Imposta -Encoding ASCII
}
# luogo letto dal file del PC; se manca o non e' valido resta vuoto
$luogo = ''
if (Test-Path -LiteralPath $file) { $luogo = ([string](Get-Content -LiteralPath $file -TotalCount 1)).Trim().ToUpper() }
if ($luogo -notmatch '^[A-Z0-9_]{2,20}$') { $luogo = '' }
if ($SoloLuogo) { return $luogo }
if (-not $luogo) { $luogo = $pc }
$log = Join-Path $dirLog "NAVIGATORE_${luogo}_LOG.MD"
if (-not (Test-Path -LiteralPath $log)) {
    # intestazione del registro nuovo; il blocco ``` resta aperto: ogni riga aggiunta dopo si legge come testo a se'
    $t = @("# NAVIGATORE - registro di $luogo (PC $pc)", '', 'Una riga per evento, sempre in aggiunta (97_REGOLE\REGOLE.md, regola 2.4 Log).', '', '```text')
    Set-Content -Path $log -Value $t -Encoding UTF8
}
return $log
