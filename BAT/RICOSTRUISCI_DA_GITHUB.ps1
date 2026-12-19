<#
 RICOSTRUISCI_DA_GITHUB.ps1 - ricostruisce da GitHub una copia completa di RUST_PROJECT in una cartella NUOVA, senza conflitti
 (voce Z del navigatore; modello: la voce Z del navigatore MSYS e il suo RICOSTRUISCI_LIVELLI.ps1).
 Regole: 97_REGOLE\REGOLE.md, regola 2.1 Ricostruzione su un altro PC.
   1. destinazione: SEMPRE C:\CASA\RUST_PROJECT_NUOVA, in qualunque cartella si trovi il navigatore che la lancia (decisione
      dell'utente, 2026-12-13); la radice in uso NON viene mai toccata. -Destinazione solo per le prove.
      Se esiste ed e' piena senza .git: si ferma, non cancella e non sovrascrive nulla (regola 7).
      Se e' gia' una copia di RUST_PROJECT (ha .git): la completa e la aggiorna (cosi' si usa anche in ufficio dopo un primo git clone).
   2. chiede SI, poi la radice RUST_PROJECT: git clone nella cartella vuota, oppure git pull --ff-only.
   3. le repository di servizio (03_CODICI per primo: contiene il catalogo) e quelle dei macro del catalogo (i micro sono dentro
      la repository del loro macro, decisione dell'utente del 2026-12-16):
      se la cartella manca -> git clone; se ha .git -> git pull --ff-only; se e' piena senza .git -> errore (non si tocca);
      se la repository non esiste su GitHub -> avviso, saltata.
   4. controlli: membri del workspace presenti (senza, cargo non compila), libreria egui_custom (..\RUST_GIACOMO).
   5. CONTROLLO HASH, da solo: la copia appena scaricata (prima della rinomina) contro 95_HASH\HASH_RUST_CASA.txt arrivato da
      GitHub (95_HASH\HASH_RUST.ps1 -Azione Verifica; luogo del PC, a casa PROVA_CASA).
   6. prossimi passi nel log: rinomina a mano (il navigatore gira dentro la radice e non puo' rinominarla), collaudo, avvio del programma generale.
   7. RISULTATO FINALE (controllo hash con DOVE, QUANDO, CONTRO, LUOGO; riepilogo; esito); il log si copia nella copia scaricata
      (LOG\RICOSTRUZIONE) e si apre nel Blocco note (non con -Si).
   Non tornano da GitHub (si copiano a mano se servono): contenuto di SALVATAGGI, LOG, 98_TARGET, cartelle MDB; .claude; file personali.
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\RICOSTRUISCI_DA_GITHUB.ps1 [-Destinazione <cartella>] [-Luogo UFFICIO]
   -UrlRadice  indirizzo di RUST_PROJECT su GitHub (per default l'origin della radice in uso; se non c'e', quello scritto qui sotto)
   -Si         salta la domanda del SI (solo per le prove automatiche)
 Log: LOG\RICOSTRUZIONE\RIC_<data_ora>_LOG.txt della radice in uso e, a fine lavoro, la sua copia nella copia scaricata.
 Uscita: 0 OK, 1 avvisi, 2 errori.
#>
param([string]$Destinazione = '', [string]$UrlRadice = '', [string]$Luogo = 'COPIA', [switch]$Si)
$ErrorActionPreference = 'Continue'
$env:GIT_TERMINAL_PROMPT = '0'   # nessuna richiesta di password a meta' lavoro
$Radice = Split-Path -Parent $PSScriptRoot
# copia nuova sempre qui, ovunque stia il navigatore; indirizzo usato se la cartella del navigatore non ha un origin
$DestinazioneFissa = 'C:\CASA\RUST_PROJECT_NUOVA'
$UrlPredefinito = 'https://github.com/icivixwalter/RUST_PROJECT.git'
if (-not $Destinazione) { $Destinazione = $DestinazioneFissa }
$LogDir = Join-Path $Radice 'LOG\RICOSTRUZIONE'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log = Join-Path $LogDir ('RIC_{0}_LOG.txt' -f (Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'))
$script:Err = 0; $script:Avv = 0
$script:Hash = 'NON VERIFICATO (la ricostruzione si e'' fermata prima)'   # risultato del controllo hash, riportato nel riepilogo
$script:HashInfo = @()   # dove, quando e contro quale file si e' fatto il controllo hash (righe del RISULTATO FINALE)
$dest = ''   # destinazione, nota dopo la lettura dei parametri: serve a Chiudi per copiarci il log
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }
function Errore($m) { $script:Err++; Log "ERRORE: $m" }
function Avviso($m) { $script:Avv++; Log "AVVISO: $m" }
function Chiudi() {
    # riepilogo con il risultato hash, esito, riga nel log del navigatore; poi il log va anche nella copia e si apre
    $rc = 0; if ($script:Avv -gt 0) { $rc = 1 }; if ($script:Err -gt 0) { $rc = 2 }
    Log '=============== RISULTATO FINALE ==============='
    Log "CONTROLLO HASH (copia scaricata contro HASH_RUST_CASA.txt di GitHub): $($script:Hash)"
    foreach ($riga in $script:HashInfo) { Log "    $riga" }
    Log "RIEPILOGO: errori $($script:Err), avvisi $($script:Avv)"
    Log ('ESITO: {0}' -f @('OK', 'OK CON AVVISI', 'ERRORE')[$rc])
    Add-Content -Path (& (Join-Path $Radice 'BAT\LUOGO_LOG.ps1') -Radice $Radice) -Value ('{0} RICOSTRUISCI_DA_GITHUB esito={1} log={2}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $rc, $Log) -Encoding UTF8
    # copia del log dentro la copia scaricata: dopo la rinoma in RUST_PROJECT il risultato resta li' (LOG\RICOSTRUZIONE)
    $aperto = $Log
    if ($dest -and (Test-Path -LiteralPath (Join-Path $dest '.git')) -and $dest.TrimEnd('\') -ine $Radice.TrimEnd('\')) {
        $cartellaCopia = Join-Path $dest 'LOG\RICOSTRUZIONE'
        New-Item -ItemType Directory -Force -Path $cartellaCopia | Out-Null
        Copy-Item -LiteralPath $Log -Destination $cartellaCopia
        $aperto = Join-Path $cartellaCopia (Split-Path -Leaf $Log)
        Write-Host "Risultato copiato anche in: $aperto" -ForegroundColor Cyan
    }
    # il risultato finale si apre nel Blocco note (non con -Si, l'opzione delle prove senza domande)
    if (-not $Si) { Start-Process notepad.exe -ArgumentList ('"' + $aperto + '"') }
    exit $rc
}
function Clona-O-Aggiorna($url, $dir, $nome) {
    # una repository: clone se la cartella manca o e' vuota, pull --ff-only se ha gia' .git; mai forzare, mai cancellare
    if (Test-Path -LiteralPath (Join-Path $dir '.git')) {
        $o = (& git -C $dir pull --ff-only 2>&1) -join ' '
        if ($LASTEXITCODE -eq 0) { Log "${nome}: AGGIORNATA (pull)"; return 'aggiornata' }
        Errore "${nome}: pull non riuscito: $o"; return 'errore'
    }
    if ((Test-Path -LiteralPath $dir) -and @(Get-ChildItem -LiteralPath $dir -Force).Count -gt 0) {
        Errore "${nome}: la cartella $dir esiste, non e' vuota e non ha .git: non la tocco"; return 'errore'
    }
    & git ls-remote $url *> $null
    if ($LASTEXITCODE -ne 0) { Avviso "${nome}: non esiste su GitHub ($url): saltata"; return 'assente' }
    $o = (& git clone --quiet $url $dir 2>&1) -join ' '
    if ($LASTEXITCODE -eq 0) { Log "${nome}: CLONATA"; return 'clonata' }
    Errore "${nome}: clone non riuscito: $o"; return 'errore'
}

Log '=============== RICOSTRUZIONE DA GITHUB ==============='
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Errore 'git non trovato'; Chiudi }
if (-not $UrlRadice) { $UrlRadice = ((& git -C $Radice remote get-url origin 2>$null) | Select-Object -First 1) }
if (-not $UrlRadice) { $UrlRadice = $UrlPredefinito }
if ($UrlRadice -notmatch '^(.*[/\\:])RUST_PROJECT(\.git)?/?$') { Errore "indirizzo di RUST_PROJECT non valido: '$UrlRadice' (usare -UrlRadice)"; Chiudi }
$Base = $Matches[1]   # https://github.com/<account>/ : le altre repository si chiamano RUST_<...>.git
$dest = [IO.Path]::GetFullPath($Destinazione)
# lanciata da dentro RUST_PROJECT_NUOVA (ufficio, dopo un primo git clone): la copia si completa (solo clone e pull --ff-only)
if ($dest.TrimEnd('\') -ieq $Radice.TrimEnd('\')) { Log 'il navigatore e'' dentro la destinazione: completo questa copia' }
else { Log "navigatore in: $Radice (non viene toccato)" }
Log "destinazione: $dest"
Log "GitHub: ${Base}RUST_PROJECT.git"

# 1. destinazione: vuota (o assente) oppure gia' una copia con .git; piena senza .git = stop
$completa = Test-Path -LiteralPath (Join-Path $dest '.git')
if (-not $completa -and (Test-Path -LiteralPath $dest) -and @(Get-ChildItem -LiteralPath $dest -Force).Count -gt 0) {
    Errore "$dest esiste ed e' piena (senza .git): non cancello e non sovrascrivo nulla. Mandala nel cestino a mano, poi rilancia."
    Chiudi
}
Write-Host ''
Write-Host 'COSA FA:' -ForegroundColor Cyan
Write-Host ("  1. {0} {1}" -f $(if ($completa) { 'completa e aggiorna la copia gia'' presente in' } else { 'crea e riempie da GitHub' }), $dest)
Write-Host '  2. radice RUST_PROJECT, poi le repository di servizio e dei macro (con i loro micro dentro): clone o pull --ff-only'
Write-Host '  3. controlli: membri del workspace, egui_custom'
Write-Host "  4. CONTROLLO HASH, da solo: $dest contro HASH_RUST_CASA.txt arrivato da GitHub (prima della rinomina)"
Write-Host '  5. RISULTATO FINALE nel txt che si apre alla fine (Blocco note), copiato anche nella copia scaricata (LOG\RICOSTRUZIONE)'
Write-Host '  NON tornano da GitHub: contenuto di SALVATAGGI, LOG, 98_TARGET, cartelle MDB dei micro; .claude; file personali.'
Write-Host "  La cartella del navigatore ($Radice) non viene toccata. Nulla viene cancellato o sovrascritto."
Write-Host ''
if (-not $Si) {
    $r = Read-Host 'Per procedere digita SI (altro = annulla)'
    if ($r -cne 'SI') { Log 'annullato: SI non digitato, nulla e'' stato toccato'; $script:Avv++; Chiudi }
}

# 2. radice: deve essere la prima, nella cartella ancora vuota
New-Item -ItemType Directory -Force -Path $dest | Out-Null
$e = Clona-O-Aggiorna ($Base + 'RUST_PROJECT.git') $dest 'RUST_PROJECT'
if ($e -ne 'clonata' -and $e -ne 'aggiornata') { Errore 'senza la radice non si puo'' continuare'; Chiudi }

# 3. servizi (03_CODICI per primo: porta il catalogo) e repository dei macro del catalogo (i micro arrivano con il loro macro)
$conti = @{ clonata = 1; aggiornata = 0; assente = 0; errore = 0 }
if ($e -eq 'aggiornata') { $conti.clonata = 0; $conti.aggiornata = 1 }
foreach ($sv in '03_CODICI', '01_MAPPE', '99_PROG', '95_HASH') {
    $x = Clona-O-Aggiorna ($Base + 'RUST_' + $sv + '.git') (Join-Path $dest $sv) ('RUST_' + $sv); $conti[$x]++
}
$csv = Join-Path $dest '03_CODICI\CODICI.csv'
if (-not (Test-Path -LiteralPath $csv)) { Errore "catalogo non trovato ($csv): non so quali repository clonare"; Chiudi }
$righe = @(Import-Csv -Path $csv -Delimiter ';' -Encoding UTF8 | Where-Object { [string]::IsNullOrEmpty($_.IdPadre) } | Sort-Object Cartella)
foreach ($r in $righe) {
    $nome = 'RUST_{0}_{1}' -f $r.Livello, $r.Codice
    $x = Clona-O-Aggiorna ($Base + $nome + '.git') (Join-Path $dest $r.Cartella) $nome; $conti[$x]++
}
Log ("repository: clonate {0}, aggiornate {1}, non su GitHub {2}, errori {3}" -f $conti.clonata, $conti.aggiornata, $conti.assente, $conti.errore)

# 4. controlli della copia
# 4a. membri del workspace: se ne manca uno cargo non compila niente
$toml = Get-Content -LiteralPath (Join-Path $dest 'Cargo.toml') -Raw -Encoding UTF8
$membri = @()
if ($toml -match '(?s)members\s*=\s*\[(.*?)\]') { $membri = @([regex]::Matches($Matches[1], '"([^"]+)"') | ForEach-Object { $_.Groups[1].Value }) }
$mancano = @($membri | Where-Object { -not (Test-Path -LiteralPath (Join-Path $dest ($_ + '\Cargo.toml'))) })
if ($mancano.Count -gt 0) { Errore ("membri del workspace mancanti ({0}): cargo non compila finche' non sono su GitHub: {1}" -f $mancano.Count, ($mancano -join ', ')) }
else { Log "membri del workspace: tutti presenti ($($membri.Count))" }
# 4b. libreria esterna egui_custom (percorso relativo dal programma generale): fuori da RUST_PROJECT, va copiata a parte sull'altro PC
$egui = Join-Path (Split-Path -Parent $dest) 'RUST_GIACOMO\egui_custom'
if (Test-Path -LiteralPath $egui) { Log "egui_custom presente: $egui" } else { Avviso "egui_custom mancante ($egui): il programma generale non compila finche' non c'e' (99_PROG\TODO_99_PROG.md, punto 11)" }
# 4c. impronta: la copia contro il file hash dell'originale di casa (HASH_RUST_CASA.txt, arrivato con RUST_95_HASH)
$hash = Join-Path $dest '95_HASH\HASH_RUST.ps1'
if (Test-Path -LiteralPath $hash) {
    # dove e quando: per il RISULTATO FINALE (il txt che si apre alla fine)
    $commitHash = ((& git -C (Join-Path $dest '95_HASH') log -1 --format='%h del %ci' 2>$null) | Select-Object -First 1)
    $script:HashInfo = @(
        "DOVE      : $dest (copia appena scaricata, prima della rinomina in RUST_PROJECT)",
        "QUANDO    : $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), alla fine dello scarico (voce Z del navigatore)",
        "CONTRO    : $dest\95_HASH\HASH_RUST_CASA.txt, impronta di casa arrivata da GitHub con RUST_95_HASH (commit $commitHash)",
        "LUOGO     : $Luogo (file del confronto: $dest\95_HASH\CONFRONTO_RUST_$Luogo.txt)"
    )
    & powershell -NoProfile -ExecutionPolicy Bypass -File $hash -Azione Verifica -Luogo $Luogo -Radice $dest | ForEach-Object { Log "    hash: $_" }
    $confronto = "$dest\95_HASH\CONFRONTO_RUST_$Luogo.txt"
    if ($LASTEXITCODE -eq 0) { Log 'impronta: la copia e'' IDENTICA all''originale di casa'; $script:Hash = "IDENTICO (dettaglio in $confronto)" }
    elseif ($LASTEXITCODE -eq 1) { Avviso "impronta: ci sono differenze con l'originale di casa (dettaglio in $confronto)"; $script:Hash = "DIFFERENZE (dettaglio in $confronto)" }
    else { Errore 'impronta: verifica non riuscita'; $script:Hash = 'ERRORE: verifica non riuscita' }
} else { Avviso 'RUST_95_HASH non presente: impronta non verificata'; $script:Hash = 'NON VERIFICATO: RUST_95_HASH non scaricata' }

# 5. sostituzione: solo a mano; i passi vanno anche nel log, cosi' sono nel txt che si apre alla fine
$inUso = 'C:\CASA\RUST_PROJECT'
Log "COPIA PRONTA IN: $dest"
Log 'PROSSIMI PASSI, a mano (con navigatore, Sublime e terminali chiusi):'
Log "  1. se esiste, rinomina $inUso  ->  RUST_PROJECT_OLD"
Log "  2. rinomina $dest  ->  RUST_PROJECT"
Log '  3. apri il navigatore della nuova (NAVIGATORE_RUST.bat) e fai il collaudo: menu C, voce 1 (la prima compilazione e'' lunga: 98_TARGET si rifa'')'
Log '  4. avvia il programma generale: menu R, voce 1 (PROGRAMMA DEBUG); deve aprirsi la finestra PROGRAMMA GENERALE'
Log '  5. la vecchia _OLD non si cancella da sola (regola 7): quando sei sicuro la mandi nel cestino tu'
Log '  Il controllo hash NON va ripetuto dopo la rinomina: i file non cambiano (97_REGOLE\REGOLE.md, regola 2.2 File hash)'
Chiudi
