<#
 GENERA_BAT_GIT.ps1 - scrive in ogni cartella del catalogo (macro e micro) e nei servizi 01, 03, 95, 99 i bat git
 della cartella: GIT_<COD>_<ATTIVITA>.BAT. I micro non hanno una repository propria (2026-12-16): i loro bat lavorano sulla
 repository del macro, con stato, commit e report limitati alla cartella del micro (push e pull: tutta la repository del macro). Ogni bat e' di poche righe e richiama BAT\GIT_REPOSITORY.ps1 con la sua cartella:
 la logica resta in un solo posto (principi 1 e 2); i bat sono file generati, non si modificano a mano (si rigenera).
 Il navigatore li aggancia: dentro una cartella, voce G (97_REGOLE\REGOLE.md, capitolo 1 NAVIGATORE). Regole git in 97_REGOLE\REGOLE.md, regola 2.1 Git.
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\GENERA_BAT_GIT.ps1 [-Radice <albero>]
 Un bat GIT_*.BAT che non e' piu' tra quelli generati non si cancella (regola 7): si segnala come avviso.
 Log: LOG\GIT\GENERA_BAT_GIT_<data_ora>_LOG.txt. Uscita: 0 OK, 1 avvisi, 2 errore.
#>
param([string]$Radice = '')
$ErrorActionPreference = 'Continue'
if (-not $Radice) { $Radice = Split-Path -Parent $PSScriptRoot }
$LogDir = Join-Path $Radice 'LOG\GIT'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log = Join-Path $LogDir ('GENERA_BAT_GIT_{0}_LOG.txt' -f (Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'))
$script:Err = 0; $script:Avv = 0
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }

# le attivita': nome nel file, azione di GIT_REPOSITORY.ps1 (con opzioni), descrizione nel bat di un macro o servizio e in quello di un micro
$attivita = @(
    @('1_STATO',         'Stato',        'stato git della repository, micro compresi (sola lettura)', 'stato git della sola cartella del micro (sola lettura)'),
    @('2_SALVA',         'Salva -Chiedi', 'commit (chiede il messaggio) e push con SI, micro compresi', 'commit dei soli file del micro (chiede il messaggio) e push con SI della repository del macro'),
    @('3_PULL',          'Pull',         'pull da GitHub (solo --ff-only, solo se non ci sono commit da inviare), micro compresi', 'pull da GitHub di tutta la repository del macro (solo --ff-only)'),
    @('4_REPORT_COMMIT', 'ReportCommit', 'report dei commit, collettivi e singoli', 'report dei commit che toccano la cartella del micro'),
    @('5_REPORT_PUSH',   'ReportPush',   'report dei push, collettivi e singoli', 'report dei push della repository del macro'),
    @('6_APRI_GITHUB',   'GitHub',       'apre nel browser la pagina GitHub della cartella', 'apre nel browser la cartella del micro nella repository GitHub del macro'),
    @('7_CREA_GITHUB',   'Crea',         'dalla cartella a GitHub: git init, .gitignore, origin e pagina per creare la repository vuota', 'crea su GitHub la repository del macro (se manca): git init, .gitignore, origin e pagina del sito')
)

# cartelle: quelle del catalogo che esistono e le cartelle di servizio con repository propria (come GIT_REPOSITORY.ps1)
$csv = Join-Path $Radice '03_CODICI\CODICI.csv'
if (-not (Test-Path $csv)) { Log "ERRORE: catalogo non trovato: $csv"; exit 2 }
$cartelle = @()
$cat = @(Import-Csv -Path $csv -Delimiter ';' -Encoding UTF8)
foreach ($r in $cat) {
    # un micro usa la repository del suo macro: la riga del catalogo che ha per cartella la prima parte del percorso
    $mac = $cat | Where-Object { $_.Cartella -eq ($r.Cartella -split '\\')[0] } | Select-Object -First 1
    $micro = -not [string]::IsNullOrEmpty($r.IdPadre)
    $nome = if ($micro -and $mac) { 'RUST_{0}_{1} (micro {2})' -f $mac.Livello, $mac.Codice, $r.Codice } else { 'RUST_{0}_{1}' -f $r.Livello, $r.Codice }
    $cartelle += [pscustomobject]@{ Rel = $r.Cartella; Cod = $r.Codice; Nome = $nome; Micro = $micro }
}
foreach ($sv in '01_MAPPE', '03_CODICI', '95_HASH', '99_PROG') { $cartelle += [pscustomobject]@{ Rel = $sv; Cod = ($sv.Substring(3)); Nome = ('RUST_' + $sv); Micro = $false } }

$scritti = 0
foreach ($c in ($cartelle | Sort-Object Rel)) {
    $dir = Join-Path $Radice $c.Rel
    if (-not (Test-Path -LiteralPath $dir -PathType Container)) { Log "$($c.Rel): cartella non esiste (micro solo proposto): saltata"; continue }
    # percorso dello script relativo al bat: un ..\ per ogni livello di cartella
    $su = '..\' * (($c.Rel -split '\\').Count)
    $attesi = @()
    foreach ($a in $attivita) {
        $file = 'GIT_{0}_{1}.BAT' -f $c.Cod, $a[0]
        $attesi += $file
        $righe = @(
            '@echo off',
            ('REM {0} - {1} ({2}): {3}.' -f $file, $c.Nome, $c.Rel, $(if ($c.Micro) { $a[3] } else { $a[2] })),
            'REM Generato da BAT\GENERA_BAT_GIT.ps1: non modificare a mano. La logica e'' in BAT\GIT_REPOSITORY.ps1 (97_REGOLE\REGOLE.md, regola 2.1 Git).',
            ('powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0{0}BAT\GIT_REPOSITORY.ps1" -Azione {1} -Cartella "{2}"' -f $su, $a[1], $c.Rel),
            'if not defined NAVIGATORE_RUST pause'
        )
        $f = Join-Path $dir $file
        $nuovo = ($righe -join "`r`n") + "`r`n"
        $vecchio = if (Test-Path -LiteralPath $f) { [IO.File]::ReadAllText($f) } else { '' }
        if ($nuovo -ne $vecchio) { [IO.File]::WriteAllText($f, $nuovo, [Text.Encoding]::ASCII); $scritti++ }
    }
    # bat GIT_*.BAT rimasti da una generazione precedente: non si cancellano (regola 7), si segnalano
    foreach ($x in (Get-ChildItem -LiteralPath $dir -File -Filter 'GIT_*.BAT' | Where-Object { $attesi -notcontains $_.Name })) {
        Log "AVVISO: $($c.Rel)\$($x.Name) non e' piu' generato: toglierlo a mano se non serve"; $script:Avv++
    }
    Log ("{0,-28} {1} bat GIT_{2}_*.BAT" -f $c.Rel, $attivita.Count, $c.Cod)
}
Log "bat scritti o aggiornati: $scritti (gli altri erano gia' uguali)"
$rc = 0; if ($script:Avv -gt 0) { $rc = 1 }
Log ('ESITO: {0}' -f @('OK', 'OK CON AVVISI')[$rc])
exit $rc
