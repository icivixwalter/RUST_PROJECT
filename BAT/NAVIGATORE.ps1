<#
 NAVIGATORE.ps1 - navigatore di RUST_PROJECT (menu a frecce).
 Uso:  NAVIGATORE_RUST.bat nella cartella madre (unico ingresso; oppure powershell -File BAT\NAVIGATORE.ps1)
 Tasti:  Su/Giu scelgono, Invio apre o esegue, ESC sale di un livello, 0 o Home torna al generale,
         numeri e lettere accanto alle voci le eseguono subito, ? apre l'aiuto delle voci del menu, Q esce.
         Nel generale (livello 0): ESC, 0 e Q escono.
 In cima: il TITOLO del livello in cui ci si trova; sotto, il PERCORSO completo; in fondo, i tasti.
 Interruttore $ConfermaSI (qui sotto): con $false basta scegliere la voce e premere Invio; con $true le voci che modificano file chiedono SI. Ogni voce scrive una riga nel registro del luogo, LOG\NAVIGATORE_<LUOGO>_LOG.MD (CASA, UFFICIO, ...: BAT\LUOGO_LOG.ps1);
 gli script richiamati hanno il loro log in LOG\<funzione>\.
 Prova senza console: -Tasti "Down,Down,Enter,Esc"  (simula i tasti, mostra le schermate, NON esegue le voci).
#>
param([string]$Tasti = '')
$ErrorActionPreference = 'Continue'
$Radice = Split-Path -Parent $PSScriptRoot
$Bat    = Join-Path $Radice 'BAT'
# registro del navigatore: uno per luogo (LOG\NAVIGATORE_CASA_LOG.MD, ..._UFFICIO_LOG.MD); il luogo si fissa all'avvio (ciclo principale)
$LuogoLog = Join-Path $Bat 'LUOGO_LOG.ps1'
$Luogo = ''
$NavLog = Join-Path $Radice ('LOG\NAVIGATORE_' + ($env:COMPUTERNAME -replace '[^A-Za-z0-9_]', '_').ToUpper() + '_LOG.MD')
New-Item -ItemType Directory -Force -Path (Split-Path $NavLog) | Out-Null
$Versione = '2026.12.14'
$ConfermaSI = $false   # $false = nei menu basta la selezione e Invio (il messaggio resta a video); $true = le voci che modificano file chiedono di scrivere SI
$Simula = ($Tasti -ne '')
$Coda = New-Object System.Collections.Queue
if ($Simula) { foreach ($t in ($Tasti -split ',')) { $Coda.Enqueue($t.Trim()) } }
$su = [string][char]0x2191; $giu = [string][char]0x2193

# ---------------------------------------------------------------- catalogo e descrizioni
$cat = @{}
$csv = Join-Path $Radice '03_CODICI\CODICI.csv'
if (Test-Path $csv) { foreach ($r in (Import-Csv -Path $csv -Delimiter ';' -Encoding UTF8)) { $cat[$r.Cartella] = $r } }
$descTop = @{ '01_MAPPE'='mappa HTML'; '02_BASE'='librerie comuni'; '03_CODICI'='catalogo dei codici'; '96_LIB'='librerie di servizio'
    '97_REGOLE'='regole in dettaglio'; '95_HASH'='file hash di controllo (impronta del progetto)'; '99_PROG'='PROGRAMMA GENERALE e consegna al cliente'; 'BAT'='bat e script di servizio'; 'LOG'='log dei bat'
    'SALVATAGGI'='salvataggi per crate' }
$coloriLiv = @{ '01'='Gray'; '02'='DarkYellow'; '03'='Yellow'; '04'='Green'; '05'='DarkYellow'; '06'='Blue'; '07'='Magenta'; '08'='DarkMagenta'
    '09'='Cyan'; '96'='Gray'; '97'='DarkGray'; '99'='DarkCyan' }
$nascoste = @('src', '.git', 'target', '.cargo', '98_TARGET')

function Rel($p) { if ($p.Length -le $Radice.Length) { return '' } $p.Substring($Radice.Length + 1) }
function Descrizione($p) {
    $rel = Rel $p
    if ($cat.ContainsKey($rel)) { return $cat[$rel].NomeEsteso }
    $n = Split-Path $p -Leaf
    if ($descTop.ContainsKey($n)) { return $descTop[$n] }
    return ''
}
function ColoreNodo($p) {
    $rel = Rel $p
    if ($rel -eq '') { return 'Red' }
    $top = ($rel -split '\\')[0]
    if ($top -match '^(\d\d)_' -and $coloriLiv.ContainsKey($Matches[1])) { return $coloriLiv[$Matches[1]] }
    return 'DarkGray'
}

# ---------------------------------------------------------------- ingresso e uscita
function Leggi-Tasto {
    if ($Simula) {
        if ($Coda.Count -eq 0) { return [pscustomobject]@{ Nome = 'Fine'; Char = '' } }
        $t = $Coda.Dequeue()
        if ($t -eq 'Space') { $t = ' ' }
        if ($t.Length -eq 1) { return [pscustomobject]@{ Nome = ''; Char = $t } }
        return [pscustomobject]@{ Nome = $t; Char = '' }
    }
    $k = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')
    $nome = switch ($k.VirtualKeyCode) { 38 {'Up'} 40 {'Down'} 37 {'Left'} 39 {'Right'} 13 {'Enter'} 27 {'Esc'} 36 {'Home'} 35 {'End'} 33 {'PageUp'} 34 {'PageDown'} default {''} }
    $c = ''; if ($nome -eq '' -and $k.Character -ne [char]0) { $c = [string]$k.Character }
    return [pscustomobject]@{ Nome = $nome; Char = $c }
}
function Scegli-Lista($titolo, [string[]]$opz, [int]$cur = 0) {
    # scelta con le frecce: Su/Giu, Invio sceglie, ESC o Q annulla. Ritorna l'indice scelto oppure -1.
    # Una riga che comincia con [X] (una lettera) si sceglie anche premendo X: per esempio [T] = tutti.
    # $cur: riga su cui parte il cursore (l'elenco dell'aiuto riparte dalla voce appena letta).
    if ($cur -lt 0 -or $cur -ge $opz.Count) { $cur = 0 }
    while ($true) {
        Pulisci
        Write-Host ('  ' + $titolo + '  ') -ForegroundColor Black -BackgroundColor Yellow
        Write-Host ''
        $h = 40; try { $h = $Host.UI.RawUI.WindowSize.Height } catch {}
        $vis = [Math]::Max(6, $h - 8)
        $ini = [Math]::Max(0, [Math]::Min($cur - [int]($vis / 2), $opz.Count - $vis)); $fin = [Math]::Min($opz.Count, $ini + $vis)
        if ($ini -gt 0) { Write-Host "   ... ($ini sopra)" -ForegroundColor DarkGray }
        for ($i = $ini; $i -lt $fin; $i++) {
            if ($i -eq $cur) { Write-Host ('> ' + $opz[$i].PadRight(76)) -ForegroundColor Black -BackgroundColor White } else { Write-Host ('  ' + $opz[$i]) }
        }
        if ($fin -lt $opz.Count) { Write-Host "   ... ($($opz.Count - $fin) sotto)" -ForegroundColor DarkGray }
        Write-Host ''
        $lettere = @($opz | ForEach-Object { if ($_ -match '^\[([A-Z])\] ') { $Matches[1] } })
        Write-Host ("$su$giu scegli   Invio conferma   ESC o Q annulla" + $(if ($lettere) { '   lettera: ' + ($lettere -join ', ') })) -ForegroundColor Green
        $k = Leggi-Tasto
        if ($k.Nome -eq 'Fine' -or $k.Nome -eq 'Esc' -or $k.Char -ieq 'q') { return -1 }
        elseif ($k.Nome -eq 'Up') { $cur = ($cur - 1 + $opz.Count) % $opz.Count }
        elseif ($k.Nome -eq 'Down') { $cur = ($cur + 1) % $opz.Count }
        elseif ($k.Nome -eq 'Home') { $cur = 0 }
        elseif ($k.Nome -eq 'End') { $cur = $opz.Count - 1 }
        elseif ($k.Nome -eq 'Enter') { return $cur }
        elseif ($k.Char -match '^[A-Za-z]$') {
            # lettera di una riga [X]: sceglie quella riga
            for ($j = 0; $j -lt $opz.Count; $j++) { if ($opz[$j].StartsWith('[' + ([string]$k.Char).ToUpper() + '] ')) { return $j } }
        }
    }
}
function Pausa {
    if ($Simula) { return }
    Write-Host ''
    Write-Host 'Premi un tasto per tornare al menu (Invio o 0)...' -ForegroundColor DarkGray
    $null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')
}
function Chiedi-SI($msg) {
    Write-Host "$msg" -ForegroundColor Yellow
    if (-not $ConfermaSI) { return $true }
    $r = Read-Host 'Scrivi SI per procedere (altro = annulla)'
    return ($r -ceq 'SI')
}
function Naviga-Log($voce, $esito) {
    Add-Content -Path $NavLog -Value ('{0} NAVIGATORE voce="{1}" esito={2}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $voce, $esito) -Encoding UTF8
}
function Esegui-Script($file, $argomenti) {
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $Bat $file) @argomenti | Out-Host
    return $LASTEXITCODE
}
function Esegui-Bat($comando) { & cmd /c $comando | Out-Host; return $LASTEXITCODE }

# ---------------------------------------------------------------- azioni
function Esegui-Cargo($comando) {
    # esegue un comando cargo nella radice: ogni riga compare subito a video (grigio) e si raccoglie per il log
    $righe = New-Object System.Collections.Generic.List[string]
    Push-Location $Radice
    & cmd /c ($comando + ' 2>&1') | ForEach-Object { $r = [string]$_; $righe.Add($r); Write-Host "    $r" -ForegroundColor DarkGray }
    $rc = $LASTEXITCODE
    Pop-Location
    return [pscustomobject]@{ Codice = $rc; Testo = ($righe -join "`r`n") }
}
function Az-Collaudo {
    $dir = Join-Path $Radice 'LOG\COLLAUDO'; New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $log = Join-Path $dir ('COL_{0}_LOG.txt' -f (Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'))
    $passi = @(@('cargo fmt --check', 'fmt'), @('cargo clippy --workspace -- -D warnings', 'clippy'), @('cargo test --workspace', 'test'))
    $peggiore = 0
    foreach ($p in $passi) {
        Write-Host ("STATO  [COLL]  " + $p[1] + ' ...') -ForegroundColor Cyan
        $esito = Esegui-Cargo $p[0]
        $rc = $esito.Codice; $out = $esito.Testo
        Add-Content -Path $log -Value ("=== " + $p[0] + " (codice $rc) ===`r`n" + $out) -Encoding UTF8
        if ($rc -eq 0) { Write-Host ("  OK     " + $p[1]) -ForegroundColor Green } else { Write-Host ("  ERRORE " + $p[1]) -ForegroundColor Red; ($out -split "`n" | Select-Object -Last 8) | ForEach-Object { Write-Host "    $_" }; $peggiore = 2 }
    }
    Write-Host "ESITO: $(if ($peggiore -eq 0) { 'OK' } else { 'ERRORE' })   log: $log"
    return $peggiore
}
function Az-Compila($profilo) {
    # Avvia il programma generale in un profilo, compilando prima solo le modifiche (cargo e' incrementale: senza modifiche finisce in pochi secondi).
    #   debug   = per controllare gli errori: compila le ultime modifiche, apre il programma generale con la finestra dei log
    #   release = versione definitiva: se ci sono modifiche non ancora compilate in release le compila, poi apre il programma generale
    $rel = ($profilo -eq 'release')
    $dir = Join-Path $Radice 'LOG\COMPILA'; New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $log = Join-Path $dir ('CMP_{0}_{1}_LOG.txt' -f $profilo, (Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'))
    $cmd = if ($rel) { 'cargo build --workspace --release' } else { 'cargo build --workspace' }
    Write-Host ("STATO  [COMPILA]  $profilo`: controllo le modifiche e compilo solo se serve ($cmd) ...") -ForegroundColor Cyan
    $esito = Esegui-Cargo $cmd
    $rc = $esito.Codice; $out = $esito.Testo
    Add-Content -Path $log -Value ("=== $cmd (codice $rc) ===`r`n" + $out) -Encoding UTF8
    if ($rc -ne 0) { Write-Host '  ERRORE di compilazione: il programma generale NON si avvia (si aprirebbe la versione vecchia)' -ForegroundColor Red; ($out -split "`n" | Select-Object -Last 12) | ForEach-Object { Write-Host "    $_" }; Write-Host "log: $log"; return 2 }
    $compilati = @($out -split "`r?`n" | Where-Object { $_ -match '^\s*Compiling ' }).Count
    if ($compilati -eq 0) { Write-Host "  OK     nessuna modifica dall'ultima compilazione in $profilo" -ForegroundColor Green }
    else { Write-Host "  OK     compilate le ultime modifiche in $profilo ($compilati crate)" -ForegroundColor Green }
    $master = Join-Path $Radice "98_TARGET\$profilo\programma_generale.exe"
    if (Test-Path $master) {
        Write-Host ("  Avvio programma generale ($profilo, compilato il {0:dd/MM/yyyy HH:mm}): $master" -f (Get-Item $master).LastWriteTime) -ForegroundColor Cyan
        Start-Process $master
    } else { Write-Host "  programma_generale.exe non trovato in 98_TARGET\$profilo" -ForegroundColor Yellow }
    Write-Host "log: $log"
    return 0
}
function Az-ScannerMdb {
    $mdb = (Read-Host 'Percorso del .mdb da scansionare (vuoto = annulla)').Trim().Trim('"')
    if ($mdb -eq '') { return 1 }
    return (Esegui-Script 'SCANNER_MDB.ps1' @('-Mdb', $mdb))
}
# Ricollegamento delle tabelle collegate di un macro (BAT\RICOLLEGA_MDB.ps1): prima la prova, poi con SI le modifiche
function Az-RicollegaMdb {
    $mac = (Read-Host 'Cartella del macro, per esempio 05_COND (vuoto = annulla)').Trim().Trim('"')
    if ($mac -eq '') { return 1 }
    $rc = Esegui-Script 'RICOLLEGA_MDB.ps1' @('-Cartella', $mac, '-Prova')
    if (-not (Chiedi-SI 'Ricollego le tabelle come nella prova.')) { return $rc }
    $arg = @('-Cartella', $mac)
    if (Chiedi-SI 'Tolgo anche i collegamenti senza origine nel macro (ROTTO nella prova).') { $arg += '-TogliRotti' }
    return (Esegui-Script 'RICOLLEGA_MDB.ps1' $arg)
}
# Copia Access -> SQLite di un micro (BAT\AGGIORNA_ACCESS_SQLITE.ps1, regola 6.7): codice vuoto = solo ricognizione
function Az-AggiornaSqlite {
    $cod = (Read-Host 'Codice del micro da copiare, per esempio ANAG (vuoto = solo ricognizione)').Trim().ToUpper()
    if ($cod -eq '') { return (Esegui-Script 'AGGIORNA_ACCESS_SQLITE.ps1' @()) }
    return (Esegui-Script 'AGGIORNA_ACCESS_SQLITE.ps1' @('-Micro', $cod))
}
function Az-Claude($nodoPath) {
    $rel = Rel $nodoPath
    $bat = Join-Path $Radice 'AVVIA_CLAUDE_RUST_PROJECT.bat'   # nella cartella madre (avvio diretto)
    if ($rel -eq '') { Start-Process -FilePath $bat -WindowStyle Hidden; return 0 }
    $top = ($rel -split '\\')[0]
    if ($top -match '^\d\d_' -or $top -eq 'BAT') {
        $arg = $top; if ($top -eq 'BAT') { $arg = 'BAT' }
        if ($rel -eq $top) { Start-Process -FilePath $bat -ArgumentList $arg -WindowStyle Hidden } else { Start-Process -FilePath $bat -ArgumentList $arg, ('"' + $nodoPath + '"') -WindowStyle Hidden }
    } else { Start-Process -FilePath $bat -ArgumentList 'RUST_PROJECT', ('"' + $nodoPath + '"') -WindowStyle Hidden }
    return 0
}
function Az-Salva($arg, $testo) {
    if (-not (Chiedi-SI "Salvo $testo in SALVATAGGI (incrementale, non cancella nulla).")) { Write-Host 'Annullato.'; return 1 }
    # il bat alla fine apre da se' SALVATAGGIO_<LUOGO>_LOG.MD (riepilogo del giro) nel Blocco note
    return (Esegui-Bat ('""' + (Join-Path $Bat 'SALVATAGGIO_LOCALE_7ZIP.BAT') + '" ' + $arg + ' NOPAUSE"'))
}
function Az-SalvaConsole {
    # console interattiva del bat: il bat mostra il suo menu e chiede lui cosa salvare (senza NOPAUSE)
    $p = Start-Process -FilePath 'cmd.exe' -ArgumentList ('/c ""' + (Join-Path $Bat 'SALVATAGGIO_LOCALE_7ZIP.BAT') + '""') -Wait -NoNewWindow -PassThru
    return $p.ExitCode
}
function Ultimo-Salvataggio($nome) {
    # la cartella MDB di un micro (04_CASA\04_SPES\MDB) ha l'archivio 04_SPES_MDB_Backup
    $parti = $nome -split '\\'
    if ($parti.Count -ge 2 -and $parti[-1] -eq 'MDB') { $nome = $parti[-2] + '_MDB' }
    $d = Join-Path $Radice ('SALVATAGGI\' + $nome + '_Backup')
    if (-not (Test-Path $d)) { return 'mai salvata' }
    $u = Get-ChildItem -LiteralPath $d -Directory -ErrorAction SilentlyContinue | Sort-Object Name | Select-Object -Last 1
    if (-not $u) { return 'mai salvata' }
    return ($u.Name -replace '^.*_Backup_', '')
}
function Riepilogo-Salva {
    # percorso del riepilogo dell'ultimo giro di salvataggio: lo scrive il bat e lo riscrive a ogni giro (i log con la data restano come storico)
    # un riepilogo per luogo: il luogo si ricava dal registro del navigatore (NAVIGATORE_<LUOGO>_LOG.MD, nome dato da LUOGO_LOG.ps1)
    $luogo = ([IO.Path]::GetFileNameWithoutExtension($NavLog)) -replace '^NAVIGATORE_', '' -replace '_LOG$', ''
    return (Join-Path $Radice ('LOG\SALVATAGGI_LOCALI\SALVATAGGIO_' + $luogo + '_LOG.MD'))
}
function Az-UltimoLog {
    $f = Riepilogo-Salva
    if (-not (Test-Path -LiteralPath $f)) { Write-Host 'Nessun salvataggio ancora fatto con il riepilogo.' -ForegroundColor Yellow; return 1 }
    Write-Host $f -ForegroundColor Cyan; Write-Host ''
    Get-Content -LiteralPath $f | ForEach-Object {
        $c = 'Gray'; if ($_ -match 'ESITO: ERRORE') { $c = 'Red' } elseif ($_ -match 'ESITO: OK CON AVVISI') { $c = 'Yellow' } elseif ($_ -match 'ESITO: OK') { $c = 'Green' }
        Write-Host $_ -ForegroundColor $c
    }
    return 0
}
function Az-NuovoMicro($livello, $padre) {
    $cod = (Read-Host 'Codice del micro (3 o 4 lettere maiuscole, oppure DFnn/TBnn/UTnn; vuoto = annulla)').Trim()
    if ($cod -eq '') { return 1 }
    $a = @('-Codice', $cod)
    $esiste = $cat.Values | Where-Object { $_.Codice -eq $cod }
    if (-not $esiste) {
        if (-not $livello) { $livello = (Read-Host 'Livello del progetto (04-09)').Trim() }
        if (-not $padre)   { $padre   = (Read-Host 'Codice del padre (es. CASA)').Trim() }
        $nome = (Read-Host 'Nome esteso').Trim()
        $a += @('-Livello', $livello, '-Padre', $padre, '-Nome', $nome)
    }
    $null = Esegui-Script 'NUOVO_MICRO.ps1' $a
    if (Chiedi-SI 'Eseguo davvero (crea cartella e file, aggiorna catalogo e workspace)?') { return (Esegui-Script 'NUOVO_MICRO.ps1' ($a + '-Esegui')) }
    Write-Host 'Annullato: nessun file scritto.'; return 1
}
function Az-Mostra($file, $righe) {
    if (-not (Test-Path $file)) { Write-Host "Non esiste: $file" -ForegroundColor Yellow; return 1 }
    Write-Host $file -ForegroundColor Cyan; Write-Host ''
    Get-Content -Path $file -Encoding UTF8 -TotalCount $righe | ForEach-Object { Write-Host $_ }
    return 0
}
function Az-MasterPlan($id, $rigenera) {
    $html = Join-Path $Radice '01_MAPPE\MAPPA_GENERALE.html'
    if (-not $rigenera -and (Test-Path $html)) {
        # aggiornamento automatico: rigenera se un .md, il catalogo o il generatore sono piu recenti dell'HTML
        $orahtml = (Get-Item $html).LastWriteTime
        $fonti = @(Get-Item (Join-Path $Radice '03_CODICI\CODICI.csv'), (Join-Path $Radice '01_MAPPE\genera_mappe.py'), (Join-Path $Radice '01_MAPPE\modello_mappa.html'), (Join-Path $Radice '01_MAPPE\parole_chiave.csv') -ErrorAction SilentlyContinue)
        $fonti += Get-ChildItem -LiteralPath (Join-Path $Radice 'BAT') -File -Include *.ps1, *.bat -ErrorAction SilentlyContinue   # la pagina NAVIGATORE nasce da questi
        $fonti += Get-ChildItem -LiteralPath $Radice -File -Include *.md -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne 'README_APPUNTI_PERSONALI.md' }
        foreach ($d in Get-ChildItem -LiteralPath $Radice -Directory | Where-Object { $_.Name -match '^\d\d_' -and $_.Name -ne '98_TARGET' }) {
            $fonti += Get-ChildItem -LiteralPath $d.FullName -Recurse -File -Include *.md -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notmatch '\\(src|target|TEMPLATE_MICRO)\\' }
        }
        $nuovi = @($fonti | Where-Object { $_.LastWriteTime -gt $orahtml } | Sort-Object LastWriteTime -Descending)
        if ($nuovi.Count -gt 0) {
            Write-Host ('>>> MAPPA DA AGGIORNARE: {0} file piu recenti dell''HTML (ultimo: {1}). La rigenero ora.' -f $nuovi.Count, $nuovi[0].FullName.Substring($Radice.Length + 1)) -ForegroundColor Yellow
            $rigenera = $true
        }
    }
    if ($rigenera -or -not (Test-Path $html)) {
        Write-Host 'Genero la mappa (Python)...' -ForegroundColor Cyan
        & python (Join-Path $Radice '01_MAPPE\genera_mappe.py') | Out-Host
        if ($LASTEXITCODE -ne 0) { return $LASTEXITCODE }
    }
    $url = 'file:///' + ($html -replace '\\', '/')
    if ($id) { $url += '#' + $id }
    Start-Process $url
    return 0
}
function Az-MasterLivello {
    # mappa di un solo livello: <cartella>\MAPPA_<cartella>.html (generato insieme al generale)
    $elenco = @(Get-ChildItem -LiteralPath $Radice -Directory | Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName ('MAPPA_' + $_.Name + '.html')) } | ForEach-Object { $_.Name })
    if ($elenco.Count -eq 0) { Write-Host 'Nessuna mappa di livello trovata: rigenerare la mappa (voce 2).' -ForegroundColor Yellow; return 1 }
    $i = Scegli-Lista 'MAPPA DI UN LIVELLO: scegli il livello' $elenco
    if ($i -lt 0) { return 1 }
    $n = $elenco[$i]
    $f = Join-Path $Radice "$n\MAPPA_$n.html"
    if (-not (Test-Path -LiteralPath $f)) { Write-Host "Non esiste: $f" -ForegroundColor Yellow; return 1 }
    Start-Process ('file:///' + ($f -replace '\\', '/'))
    return 0
}
function Stato-Rep($dir) {
    # stato di una repository per l'elenco del menu GIT: modifiche da salvare, commit da inviare, collegata o no a GitHub
    $st = [pscustomobject]@{ Git = $false; Mod = 0; Inv = 0; Origin = $false }
    if (-not (Test-Path -LiteralPath (Join-Path $dir '.git'))) { return $st }
    $st.Git = $true
    $st.Mod = @(& git -C $dir status --porcelain 2>$null | Where-Object { $_ }).Count
    & git -C $dir remote get-url origin *> $null; $st.Origin = ($LASTEXITCODE -eq 0)
    & git -C $dir rev-parse --verify -q HEAD *> $null
    if ($LASTEXITCODE -ne 0) { return $st }
    # mai inviata e non collegata: tutti i commit sono da inviare (il SALVA collega l'origin da solo)
    if (-not $st.Origin) { $st.Inv = [int](& git -C $dir rev-list --count HEAD); return $st }
    # commit da inviare: dopo l'ultimo push, oppure tutti se la repository non e' mai stata inviata
    & git -C $dir rev-parse --abbrev-ref '@{u}' *> $null
    if ($LASTEXITCODE -eq 0) { $st.Inv = [int](& git -C $dir rev-list --count '@{u}..HEAD') } else { $st.Inv = [int](& git -C $dir rev-list --count HEAD) }
    return $st
}
function Testo-Stato($st) {
    # come si legge lo stato nell'elenco
    if (-not $st.Git) { return '(senza repository: si salta)' }
    $p = @()
    if ($st.Mod -eq 1) { $p += '1 modifica' } elseif ($st.Mod -gt 1) { $p += "$($st.Mod) modifiche" }
    if ($st.Inv -gt 0) { $p += "$($st.Inv) commit da inviare" }
    if (-not $st.Origin) { $p += 'non collegata a GitHub' }
    if ($p.Count -eq 0) { return 'a posto' }
    return ($p -join ', ')
}
function Az-GitRep($azione) {
    # una repository, un progetto (macro con i suoi micro dentro, 2026-12-16) o T = tutte: BAT\GIT_REPOSITORY.ps1.
    # Si elencano solo le cartelle di primo livello: i micro non hanno una repository propria (un micro da solo: voce G nella sua cartella).
    # Il PUSH chiede sempre SI nello script (regola 9), anche con $ConfermaSI spento.
    Write-Host 'Leggo lo stato delle repository...' -ForegroundColor DarkGray
    $cart = @($cat.Keys) + @('01_MAPPE', '03_CODICI', '99_PROG', '95_HASH')
    $cart = @($cart | Where-Object { $_ -notmatch '\\' -and (Test-Path -LiteralPath (Join-Path $Radice $_) -PathType Container) } | Sort-Object)
    # righe: la radice, poi i macro e i servizi in ordine di cartella
    $righe = @([pscustomobject]@{ Sc = 'RADICE'; Etichetta = 'RUST_PROJECT (la sola radice)'; St = (Stato-Rep $Radice) })
    foreach ($c in $cart) {
        $liv = ($c -split '\\').Count - 1
        $righe += [pscustomobject]@{ Sc = $c; Etichetta = (('   ' * $liv) + (Split-Path $c -Leaf)); St = (Stato-Rep (Join-Path $Radice $c)) }
    }
    $mod = ($righe | ForEach-Object { $_.St.Mod } | Measure-Object -Sum).Sum
    $inv = ($righe | ForEach-Object { $_.St.Inv } | Measure-Object -Sum).Sum
    $opz = @(('[T] TUTTI'.PadRight(34) + "$mod modifiche, $inv commit da inviare")) + @($righe | ForEach-Object { '    ' + $_.Etichetta.PadRight(30) + (Testo-Stato $_.St) })
    $tit = @{ Salva = 'SALVA SU GIT'; Pull = 'PULL'; Inizializza = 'INIZIALIZZA'; Remote = 'COLLEGA ORIGIN'; Unisci = 'UNISCI I MICRO AL MACRO' }[$azione]
    $i = Scegli-Lista "$tit`: scegli il progetto (i suoi micro sono dentro la sua repository) o T = tutti" $opz
    if ($i -lt 0) { return 1 }
    $sc = if ($i -eq 0) { 'T' } else { $righe[$i - 1].Sc }
    # le righe interessate dalla scelta: per sapere se c'e' qualcosa da salvare
    $scelte = if ($sc -eq 'T') { $righe } elseif ($sc -eq 'RADICE') { @($righe[0]) } else { @($righe | Where-Object { $_.Sc -eq $sc -or $_.Sc -like ($sc + '\*') }) }
    $arg = @('-Azione', $azione)
    if ($sc -ceq 'T') { $arg += '-Tutte' } else { $arg += @('-Cartella', $sc) }
    if ($azione -eq 'Salva') {
        $m = ($scelte | ForEach-Object { $_.St.Mod } | Measure-Object -Sum).Sum
        $n = ($scelte | ForEach-Object { $_.St.Inv } | Measure-Object -Sum).Sum
        if ($m -eq 0 -and $n -eq 0) { Write-Host 'Niente da salvare: nessuna modifica e nessun commit da inviare.' -ForegroundColor Yellow; return 1 }
        Write-Host "Repository: $(@($scelte).Count)   modifiche: $m   commit da inviare: $n" -ForegroundColor Cyan
        if ($m -gt 0) {
            $msg = (Read-Host 'Messaggio del commit (vuoto = annulla)').Trim()
            if ($msg -eq '') { Write-Host 'Messaggio vuoto: annullato.' -ForegroundColor Yellow; return 1 }
            $arg += @('-Messaggio', $msg)
        }
    }
    if ($azione -eq 'Remote') {
        $pr = (Read-Host 'Account GitHub (proprietario delle repository)').Trim()
        if ($pr -eq '') { return 1 }
        $arg += @('-Proprietario', $pr)
    }
    if ($azione -in @('Inizializza', 'Remote') -and -not (Chiedi-SI "$azione su $sc.")) { return 1 }
    return (Esegui-Script 'GIT_REPOSITORY.ps1' $arg)
}
function Az-BatGit($path) {
    # i bat git della cartella (GIT_<COD>_*.BAT, generati da BAT\GENERA_BAT_GIT.ps1): si sceglie con le frecce e si lancia quello
    $bat = @(Get-ChildItem -LiteralPath $path -File -Filter 'GIT_*.BAT' | Sort-Object Name)
    if ($bat.Count -eq 0) { Write-Host 'Nessun bat GIT_*.BAT in questa cartella: generarli con il menu H, voce B.' -ForegroundColor Yellow; return 1 }
    # descrizione: seconda riga del bat, dopo i due punti
    $opz = @($bat | ForEach-Object { $d = ''; $r = @(Get-Content -LiteralPath $_.FullName -TotalCount 2); if ($r.Count -ge 2 -and $r[1] -match ':\s*(.+)$') { $d = $Matches[1] }; '{0,-32} {1}' -f $_.Name, $d })
    $i = Scegli-Lista "GIT DI QUESTA CARTELLA ($(Rel $path)): scegli il bat" $opz
    if ($i -lt 0) { return 1 }
    # NAVIGATORE_RUST: il bat non fa la sua pausa, c'e' gia' quella del navigatore
    $env:NAVIGATORE_RUST = '1'
    & cmd /c ('"' + $bat[$i].FullName + '"') | Out-Host
    $rc = $LASTEXITCODE
    Remove-Item Env:\NAVIGATORE_RUST -ErrorAction SilentlyContinue
    return $rc
}
function Az-Ricostruisci {
    # voce Z: copia completa da GitHub in C:\CASA\RUST_PROJECT_NUOVA (BAT\RICOSTRUISCI_DA_GITHUB.ps1, che chiede SI)
    # il luogo e' quello del PC (scelto all'avvio); a casa la copia e' una prova (PROVA_CASA)
    $luogo = $Luogo; if ($luogo -eq 'CASA') { $luogo = 'PROVA_CASA' }
    if (-not $luogo) {
        $lu = @('UFFICIO', 'SANGIORNO', 'CASA (prova a casa)', 'ALTRO (scrivo il nome)')
        $i = Scegli-Lista 'RICOSTRUZIONE DA GITHUB: dove ti trovi? (serve al confronto dell''impronta)' $lu
        if ($i -lt 0) { return 1 }
        $luogo = @('UFFICIO', 'SANGIORNO', 'PROVA_CASA')[[Math]::Min($i, 2)]
        if ($i -eq 3) { $luogo = (Read-Host 'Nome del luogo (lettere e numeri)').Trim().ToUpper(); if ($luogo -eq '') { return 1 } }
    }
    return (Esegui-Script 'RICOSTRUISCI_DA_GITHUB.ps1' @('-Luogo', $luogo))
}
function Az-Hash($azione) {
    # impronta del progetto (95_HASH\HASH_RUST.ps1): Genera = a casa (originale); Verifica = su un PC ospite, confronta con HASH_RUST_CASA.txt
    $luogo = 'CASA'
    # Verifica: il luogo e' quello del PC (scelto all'avvio), senza richiederlo; a casa e' PROVA_CASA come nella voce Z
    # (per esempio dopo la rinomina di RUST_PROJECT_NUOVA in RUST_PROJECT), cosi' CONFRONTO_RUST_CASA non confronta l'originale con se stesso
    if ($azione -eq 'Verifica' -and $Luogo -eq 'CASA') { $luogo = 'PROVA_CASA' }
    elseif ($azione -eq 'Verifica' -and $Luogo) { $luogo = $Luogo }
    elseif ($azione -eq 'Verifica') {
        $lu = @('UFFICIO', 'SANGIORNO', 'ALTRO (scrivo il nome)')
        $i = Scegli-Lista 'VERIFICA HASH: dove ti trovi?' $lu
        if ($i -lt 0) { return 1 }
        if ($i -lt 2) { $luogo = $lu[$i] } else { $luogo = (Read-Host 'Nome del luogo (lettere e numeri)').Trim().ToUpper(); if ($luogo -eq '') { return 1 } }
    }
    $sc = Join-Path $Radice '95_HASH\HASH_RUST.ps1'
    if (-not (Test-Path -LiteralPath $sc)) { Write-Host '95_HASH\HASH_RUST.ps1 non trovato.' -ForegroundColor Red; return 2 }
    & powershell -NoProfile -ExecutionPolicy Bypass -File $sc -Azione $azione -Luogo $luogo -Radice $Radice | Out-Host
    return $LASTEXITCODE
}
function Az-GitTutte {
    # stato di RUST_PROJECT (la radice) e di ogni cartella del catalogo che ha un proprio .git (sola lettura)
    $cartelle = @('') + @($cat.Keys | Sort-Object)
    $trovate = 0
    foreach ($c in $cartelle) {
        $dir = if ($c -eq '') { $Radice } else { Join-Path $Radice $c }
        if (-not (Test-Path -LiteralPath (Join-Path $dir '.git'))) { continue }
        $trovate++
        $nome = if ($c -eq '') { 'RUST_PROJECT' } else { 'RUST_{0}_{1}' -f $cat[$c].Livello, $cat[$c].Codice }
        Write-Host ("--- $nome  ($(if ($c -eq '') { '.' } else { $c }))") -ForegroundColor Cyan
        & git -C $dir status --short --branch | Out-Host
    }
    if ($trovate -eq 0) { Write-Host 'Nessuna cartella ha ancora una repository (.git): le repository separate non sono state create (vedi la voce 1).' -ForegroundColor Yellow }
    return 0
}
function Az-Git { Push-Location $Radice; & git status --short --branch | Out-Host; $rc = $LASTEXITCODE; Pop-Location; return $rc }
function Az-NonCostruita($nome, $note) { Write-Host "$nome - non ancora costruita." -ForegroundColor Yellow; Write-Host $note; return 1 }
# Sublime Text: file personali di Sublime (oggi README_APPUNTI_PERSONALI.md); altre procedure si aggiungono come voci del menu T
$Sublime = @('C:\Program Files\Sublime Text\sublime_text.exe', 'C:\Program Files\Sublime Text 3\sublime_text.exe') | Where-Object { Test-Path $_ } | Select-Object -First 1
function Az-RiordinaAppunti($prova) {
    if ($prova) { return (Esegui-Script 'RIORDINA_APPUNTI.ps1' @('-Prova')) }
    if (-not (Chiedi-SI 'Riordino la sezione IDEE di README_APPUNTI_PERSONALI.md (copia in SALVATAGGI\RADICE_Backup; il resto del file non cambia). Se il file e'' aperto in Sublime con modifiche non salvate, salvale prima.')) { Write-Host 'Annullato.'; return 1 }
    return (Esegui-Script 'RIORDINA_APPUNTI.ps1' @())
}
function Az-ApriSublime($file) {
    if (-not $Sublime) { Write-Host 'Sublime Text non trovato in C:\Program Files.' -ForegroundColor Yellow; return 1 }
    Start-Process -FilePath $Sublime -ArgumentList ('"' + $file + '"'); return 0
}

# ---------------------------------------------------------------- voci di un nodo
function Voce($chiave, $testo, $blocco) { [pscustomobject]@{ Tipo = 'azione'; Chiave = $chiave; Testo = $testo; Path = ''; Blocco = $blocco } }
function Con-Aiuto($voce, [string]$regola, [string[]]$righe) {
    # aiuto breve di una voce (97_REGOLE\REGOLE.md, regola 1.1, punto 8): al massimo 30 righe, si legge dalla voce ? AIUTO DI QUESTO MENU
    # (Menu-Aiuto); solo i punti essenziali, la spiegazione completa resta nella regola indicata (regola d'oro 6). Vale per ogni voce.
    $voce | Add-Member -NotePropertyName Aiuto -NotePropertyValue $righe
    $voce | Add-Member -NotePropertyName Regola -NotePropertyValue $regola
    return $voce
}
# voce ? di ogni menu: apre l'elenco degli aiuti delle voci di quel menu (gestita nel ciclo principale, non e' un'azione da registrare)
function Voce-Aiuto { [pscustomobject]@{ Tipo = 'aiuto'; Chiave = '?'; Testo = 'AIUTO DI QUESTO MENU: elenco delle voci, Invio mostra l''aiuto di una voce'; Path = ''; Blocco = $null } }
function Menu-Aiuto($voci) {
    # elenco delle voci del menu -> Invio mostra l'aiuto della voce -> un tasto torna all'elenco, ESC torna al menu.
    # Ritorna l'indice (nel menu) dell'ultima voce letta, cosi' il menu riparte da li'; -1 se non se ne e' letta nessuna.
    $idx = @(); $opz = @()
    for ($i = 0; $i -lt $voci.Count; $i++) {
        $x = $voci[$i]
        if ($x.Tipo -in @('sep', 'aiuto', 'torna', 'esci', 'cartella')) { continue }
        $segno = '        '; if (-not $x.PSObject.Properties['Aiuto']) { $segno = '(manca) ' }
        $idx += $i; $opz += ('{0}[{1}] {2}' -f $segno, $x.Chiave, $x.Testo)
    }
    if ($opz.Count -eq 0) { return -1 }
    $cur = 0; $letta = -1
    while ($true) {
        $c = Scegli-Lista 'AIUTO DI QUESTO MENU: scegli la voce (Invio mostra l''aiuto, ESC torna al menu)' $opz $cur
        if ($c -lt 0) { return $letta }
        $cur = $c; $letta = $idx[$c]; $x = $voci[$letta]
        Pulisci
        Write-Host ('  AIUTO [{0}]  ' -f $x.Chiave) -ForegroundColor Black -BackgroundColor DarkCyan
        Write-Host ('  ' + $x.Testo) -ForegroundColor Cyan
        Write-Host ''
        if ($x.PSObject.Properties['Aiuto']) {
            foreach ($r in $x.Aiuto) { if ($r -match '^[A-Z][A-Z ,]+:') { Write-Host $r -ForegroundColor Cyan } else { Write-Host $r -ForegroundColor Gray } }
            Write-Host ''
            Write-Host ('Spiegazione completa: ' + $x.Regola) -ForegroundColor DarkYellow
        } else {
            Write-Host 'Aiuto non ancora scritto (TODO.md, NAVIGATORE, punto 0).' -ForegroundColor Yellow
        }
        Write-Host ''
        Write-Host 'Un tasto torna all''elenco   ESC torna al menu' -ForegroundColor Green
        $k = Leggi-Tasto
        if ($k.Nome -eq 'Fine' -or $k.Nome -eq 'Esc') { return $letta }
    }
}
# aiuto della voce Z (riassunto di 97_REGOLE\REGOLE.md, capitolo 2 PROCESSO, sezione Ricostruzione: se la regola cambia, si aggiorna anche qui)
$AiutoZ = @(
    'A COSA SERVE: avere su questo PC (ufficio, San Giorno, PC nuovo) una copia completa del progetto presa da GitHub,',
    '  senza toccare la copia in uso. CASA è l''origine di tutto: la Z porta qui l''ultimo lavoro salvato a casa.',
    '',
    'COSA FA, in ordine:',
    '  1. mostra la schermata COSA FA e chiede SI; il luogo è quello scelto all''avvio (a casa PROVA_CASA)',
    '  2. destinazione SEMPRE C:\CASA\RUST_PROJECT_NUOVA, ovunque sia il navigatore che la lancia',
    '  3. scarica da GitHub, per ogni repository: cartella assente o vuota -> git clone; con .git -> git pull --ff-only;',
    '     piena senza .git -> ERRORE, non si tocca (regola 7); non esistente su GitHub -> avviso, saltata',
    '     ordine: radice RUST_PROJECT, servizi (03_CODICI per primo: porta il catalogo; poi 01, 99, 95_HASH),',
    '     poi i macro del catalogo RUST_<NN>_<COD>, che portano con sé i loro micro',
    '  4. controlla la copia: membri del workspace presenti (se ne manca uno cargo non compila: errore)',
    '     e libreria egui_custom in C:\CASA\RUST_GIACOMO (se manca: avviso, il programma generale non compila)',
    '  5. CONTROLLO HASH, da solo: sulla cartella NUOVA, prima della rinomina, contro 95_HASH\HASH_RUST_CASA.txt',
    '     appena arrivato da GitHub (l''impronta dell''ultimo SALVA di casa). Dopo la rinomina NON si ripete.',
    '  6. scrive LOG\RICOSTRUZIONE\RIC_<data_ora>_LOG.txt (copiato anche nella NUOVA) e lo apre nel Blocco note:',
    '     RISULTATO FINALE con CONTROLLO HASH IDENTICO / DIFFERENZE / NON VERIFICATO, DOVE, QUANDO, CONTRO, LUOGO,',
    '     riepilogo ed ESITO (0 OK, 1 avvisi, 2 errori)',
    '',
    'DOPO, a mano (navigatore, Sublime e terminali CHIUSI: il navigatore gira dentro la radice e non può rinominarla):',
    '  a. C:\CASA\RUST_PROJECT  ->  RUST_PROJECT_OLD  (se esiste)',
    '  b. C:\CASA\RUST_PROJECT_NUOVA  ->  RUST_PROJECT',
    '  c. NAVIGATORE_RUST.bat della nuova, poi collaudo: menu C, voce 1 (la prima compilazione è lunga)',
    '  d. avvio del programma generale: menu R, voce 1: deve aprirsi la finestra PROGRAMMA GENERALE',
    '  e. la _OLD non si cancella da sola: nel cestino a mano, quando sei sicuro',
    '',
    'NON TORNANO da GitHub: SALVATAGGI, LOG, 98_TARGET (si ricompila), cartelle MDB dei micro,',
    '  .claude (hook della finestra ATTIVITA CLAUDE: si ricreano) e i file personali.'
)
function Sep($testo) { [pscustomobject]@{ Tipo = 'sep'; Chiave = ''; Testo = $testo; Path = ''; Blocco = $null } }

function Az-SalvaVarie($nomi) {
    $txt = ($nomi -join ', ')
    if (-not (Chiedi-SI "Salvo in SALVATAGGI (incrementale, non cancella nulla): $txt")) { Write-Host 'Annullato.'; return 1 }
    # un giro solo: il bat riceve tutte le cartelle, scrive SALVATAGGIO_<LUOGO>_LOG.MD e alla fine lo apre (codice 0 OK, 1 avvisi, 2 errore)
    $elenco = ($nomi | ForEach-Object { '"' + $_ + '"' }) -join ' '
    return (Esegui-Bat ('""' + (Join-Path $Bat 'SALVATAGGIO_LOCALE_7ZIP.BAT') + '" ' + $elenco + ' NOPAUSE"'))
}
function Menu-Salva {
    # sottomenu SALVA CARTELLE: T tutti, Spazio seleziona, G salva le selezionate, Invio/ESC torna al principale
    $cart = @(Get-ChildItem -LiteralPath $Radice -Directory | Where-Object { $_.Name -match '^\d\d_' -and $_.Name -ne '98_TARGET' } | Sort-Object Name | ForEach-Object { $_.Name })
    $cart += 'BAT'
    # database Access dei micro (cartelle MDB): salvataggio separato, solo quando si sceglie (97_REGOLE\REGOLE.md, capitolo 5 ACCESS)
    $cart += @(Get-ChildItem -LiteralPath $Radice -Directory | Where-Object { $_.Name -match '^\d\d_' -and $_.Name -ne '98_TARGET' } |
        ForEach-Object { Get-ChildItem -LiteralPath $_.FullName -Directory -Recurse -Filter 'MDB' -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notmatch '\\target\\' } } |
        ForEach-Object { $_.FullName.Substring($Radice.Length).TrimStart('\') } | Sort-Object)
    $marc = @{}; $cur = 0; $msg = ''
    while ($true) {
        Pulisci
        Write-Host '  SALVA CARTELLE  |  salvataggi per crate in SALVATAGGI  ' -ForegroundColor Black -BackgroundColor Yellow
        Write-Host ('  ' + (Join-Path $Radice 'SALVATAGGI')) -ForegroundColor Cyan
        Write-Host ''
        Write-Host '  [T] TUTTI: ogni cartella 01-99 una per una e la radice (le cartelle MDB no: si spuntano a parte)' -ForegroundColor Yellow
        Write-Host '  [U] tutto il progetto in un archivio (no MDB)  [R] solo la radice (cartelle e file liberi)'
        Write-Host '  [C] console del bat (scegli tu)                [V] apri SALVATAGGI   [L] ultimo salvataggio'
        Write-Host ''
        Write-Host '  -- SELEZIONE (Spazio spunta, G salva le spuntate, X toglie le spunte) --' -ForegroundColor DarkYellow
        for ($i = 0; $i -lt $cart.Count; $i++) {
            $m = '[ ]'; if ($marc.ContainsKey($cart[$i])) { $m = '[x]' }
            $riga = ('{0} {1,-26} ultimo salvataggio: {2}' -f $m, $cart[$i], (Ultimo-Salvataggio $cart[$i]))
            if ($i -eq $cur) { Write-Host ('> ' + $riga.PadRight(76)) -ForegroundColor Black -BackgroundColor White } else { Write-Host ('  ' + $riga) }
        }
        Write-Host ''
        if ($msg) { Write-Host ('  ' + $msg) -ForegroundColor Green; $msg = '' }
        Write-Host "  $su$giu scegli   Spazio spunta   G salva le spuntate   T tutti   INVIO o ESC torna al menu principale" -ForegroundColor DarkGray
        $k = Leggi-Tasto
        if ($k.Nome -eq 'Fine' -or $k.Nome -eq 'Enter' -or $k.Nome -eq 'Esc' -or $k.Char -ieq 'q') { return 0 }
        elseif ($k.Nome -eq 'Up') { $cur = ($cur - 1 + $cart.Count) % $cart.Count }
        elseif ($k.Nome -eq 'Down') { $cur = ($cur + 1) % $cart.Count }
        elseif ($k.Char -eq ' ') { $n = $cart[$cur]; if ($marc.ContainsKey($n)) { $marc.Remove($n) } else { $marc[$n] = $true } }
        elseif ($k.Char -ieq 'x') { $marc = @{} }
        elseif ($k.Char -ieq 'g') {
            $sc = @($cart | Where-Object { $marc.ContainsKey($_) })
            if ($sc.Count -eq 0) { $msg = 'Nessuna cartella spuntata: usa Spazio.' }
            elseif ($Simula) { Naviga-Log ('SALVA selezione ' + ($sc -join ',')) 'simulato'; $msg = 'simulato: salverei ' + ($sc -join ', ') }
            else { Pulisci; $rc = Az-SalvaVarie $sc; Naviga-Log ('SALVA selezione ' + ($sc -join ',')) $rc; Pausa; if ($rc -eq 0) { $marc = @{} } }
        }
        else {
            $azione = $null; $testo = ''
            switch -CaseSensitive -Regex ($k.Char.ToUpper()) {
                '^T$' { $azione = { $h = Az-Hash 'Genera'; if ($h -isnot [int]) { $h = 2 }; Az-Salva ('A HASH' + [Math]::Max(0, [Math]::Min($h, 2))) 'tutte le cartelle e la radice' }; $testo = 'SALVA TUTTI' }
                '^U$' { $azione = { Az-Salva 'TUTTO' 'tutto il progetto in un solo archivio' }; $testo = 'SALVA TUTTO in un archivio' }
                '^R$' { $azione = { Az-Salva 'RADICE' 'la radice (file liberi, .git, .cargo, BAT)' }; $testo = 'SALVA RADICE' }
                '^C$' { $azione = { Az-SalvaConsole }; $testo = 'Console salva cartelle' }
                '^V$' { $azione = { Start-Process explorer.exe (Join-Path $Radice 'SALVATAGGI'); 0 }; $testo = 'Apri SALVATAGGI' }
                '^L$' { $azione = { Az-UltimoLog }; $testo = 'Ultimo salvataggio: riepilogo del giro' }
            }
            if ($azione) {
                if ($Simula) { Naviga-Log $testo 'simulato'; $msg = 'simulato: ' + $testo }
                else { Pulisci; Write-Host ('ESEGUO: ' + $testo) -ForegroundColor Cyan; $rc = 2; try { $o = & $azione; if ($o -is [int]) { $rc = $o } elseif ($o -is [array] -and $o[-1] -is [int]) { $rc = $o[-1] } } catch { Write-Host ('ERRORE: ' + $_.Exception.Message) -ForegroundColor Red }; Naviga-Log $testo $rc; Pausa }
            }
        }
    }
}
function Macro($chiave, $testo) { [pscustomobject]@{ Tipo = 'macro'; Chiave = $chiave; Testo = $testo; Path = ''; Blocco = $null } }
function Torna($testo) { [pscustomobject]@{ Tipo = 'torna'; Chiave = '0'; Testo = $testo; Path = ''; Blocco = $null } }
# Menu principale: una lettera per menu (maiuscola o minuscola). Invio apre il sottomenu.
function Voci-Radice {
    $v = New-Object System.Collections.Generic.List[object]
    $v.Add((Sep 'AZIONI RAPIDE (una lettera)'))
    $v.Add((Con-Aiuto (Voce 'M' 'AVVIO MAPPA: la aggiorna se serve e la apre nel browser' { Az-MasterPlan '' $false }) '97_REGOLE\REGOLE.md, regola 2.8 Mappa' @(
        'A COSA SERVE: aprire la mappa HTML sempre aggiornata, con un tasto.',
        'COSA FA, in ordine:',
        '  1. confronta 01_MAPPE\MAPPA_GENERALE.html con le sue fonti: i .md di radice e livelli, CODICI.csv,',
        '     il generatore e il suo modello, parole_chiave.csv, gli script .ps1 e .bat di BAT (pagina NAVIGATORE)',
        '  2. se una fonte è più recente scrive MAPPA DA AGGIORNARE con il file più nuovo e la rigenera (Python)',
        '  3. apre la mappa nel browser',
        'NON CHIEDE NULLA. Log della rigenerazione in LOG\MAPPE.',
        'La mappa spiega e basta: da lì non parte nessun programma, ogni avvio si fa dal navigatore.',
        'È la stessa voce di menu P, voce 1 (tenuta qui per comodità). Per forzare la rigenerazione: menu P, voce 2.')))
    $v.Add((Con-Aiuto (Voce 'Z' 'RICOSTRUZIONE DA GITHUB: crea o completa C:\CASA\RUST_PROJECT_NUOVA (la copia in uso non si tocca); chiede SI; alla fine controllo hash e risultato nel Blocco note' { Az-Ricostruisci }) '97_REGOLE\REGOLE.md, regola 2.1 Ricostruzione' $AiutoZ))
    $v.Add((Sep 'MENU (lettera o frecce + Invio)'))
    $v.Add((Con-Aiuto (Macro 'P' 'MAPPE: altre voci, rigenerazione forzata, specifiche del navigatore') '97_REGOLE\REGOLE.md, regola 2.8 Mappa' @(
        'MENU P MAPPE: le pagine HTML generate che spiegano il progetto (non si modificano a mano).',
        '  1 apri: rigenera da solo se una fonte è più recente, poi apre nel browser',
        '  2 rigenera sempre, poi apre: dopo modifiche a TODO, DONE, regole, catalogo o navigatore',
        '  3 pagina NAVIGATORE: menu, voci, file, programmi e log (anche 97_REGOLE\NAVIGATORE_VOCI.md)',
        '  4 TODO e 5 DONE generali, per argomento',
        '  6 CLAUDE: principi, regole d''oro, indice per argomento',
        '  7 PIANO di progetto e decisioni, 8 CATALOGO dei codici',
        '  9 mappa di un solo livello (04_CASA, 05_COND, ...)',
        'Generatore: 01_MAPPE\genera_mappe.py; log in LOG\MAPPE.',
        'La mappa spiega, il navigatore avvia (regola 6 del navigatore).')))
    $v.Add((Con-Aiuto (Macro 'R' 'RUST: avvia il programma generale in DEBUG (controllo errori) o in RELEASE (versione definitiva)') '97_REGOLE\REGOLE.md, capitolo 1 NAVIGATORE, sezione Avvio del programma generale e dei micro' @(
        'MENU R RUST: avvio del programma generale (99_PROG\programma_generale), il programma con la finestra PROGRAMMA GENERALE.',
        'Le due voci compilano SOLO SE SERVE: cargo confronta il codice con l''ultima compilazione;',
        '  senza modifiche finisce in pochi secondi ("nessuna modifica"), con modifiche dice quanti crate ha compilato.',
        '  1 PROGRAMMA DEBUG: 98_TARGET\debug\programma_generale.exe, di prova, più lento, con la finestra nera dei log accanto',
        '  2 PROGRAMMA RELEASE: 98_TARGET\release\programma_generale.exe, definitivo, veloce, senza finestra nera (quello del cliente)',
        'LA FINESTRA: titolo; barra dei menu e delle icone con la label del progetto, che si sposta (maniglia ⠿:',
        '  in alto, in basso, libera) e si ridimensiona (70-200%); menu ad albero a sinistra con casella combinata',
        '  (parti di parola, frecce su/giù, Invio; freccia rossa chiude, gialla apre); al centro 12 schede:',
        '  Pagina, Rate TARI (da SQLite), Griglia (prova) ed Esplora SQLite (i database di 50_SQLI\DATI, sola',
        '  lettura), con il navigatore dei record << < [n] di N > >> + -.',
        '  In SERVIZI la funzione AGGIORNA ACCESS -> SQLITE (per ora ricognizione dei database).',
        'ORDINE: dopo una modifica prima la 1 (controllo errori), poi la 2 quando è tutto a posto.',
        'Se la compilazione fallisce il programma generale NON si avvia (si aprirebbe la versione vecchia):',
        '  a video le ultime righe dell''errore, log completo in LOG\COMPILA.',
        'Il collaudo (fmt, clippy, test) sta nel menu C.')))
    $v.Add((Con-Aiuto (Macro 'C' 'COLLAUDO E CONTROLLI: fmt, clippy, test e controllo livelli') 'CLAUDE.md, sezione Collaudo' @(
        'MENU C COLLAUDO E CONTROLLI: i controlli da fare prima di dichiarare finito un lavoro.',
        '  1 collaudo: cargo fmt --check, cargo clippy --workspace -- -D warnings, cargo test --workspace',
        '    (le righe di cargo in diretta; log in LOG\COLLAUDO)',
        '  2 controllo dei livelli: il catalogo 03_CODICI\CODICI.csv contro le cartelle su disco (sola lettura;',
        '    log in LOG\LIVELLI)',
        'Se un controllo non è stato eseguito si dice; se un test fallisce si riporta l''output.')))
    $v.Add((Con-Aiuto (Macro 'K' 'CATALOGO E MICRO: catalogo dei codici, raccordi, nuovo micro, Access ---> SQLite') '97_REGOLE\REGOLE.md, capitolo 4 NOMI e 97_REGOLE\REGOLE.md, capitolo 5 ACCESS' @(
        'MENU K CATALOGO E MICRO: il catalogo dei codici e i database Access dei micro.',
        'La fonte è 03_CODICI\CODICI.csv (in git): identità = (livello, codice), una riga per macro e per micro.',
        '  1 controlla il catalogo (sola lettura)',
        '  2 genera i raccordi CODICI_<COD>.MD nelle cartelle dei micro',
        '  3 ricrea 03_CODICI.mdb dal csv (vista di lavoro in Access; il vecchio va in SALVATAGGI)',
        '  4 nuovo micro: cartella dal modello, riga nel catalogo, crate nel workspace',
        '  5 scanner Access: inventario e controllo dei nomi di un .mdb (su una copia, sola lettura)',
        '  6 ricollega Access: tabelle collegate di un macro verso i database del macro stesso',
        '  7 AGGIORNA ACCESS ---> SQLITE: i database SQLite dei micro dai loro .mdb (oggi ricognizione)',
        'Le voci che scrivono mostrano prima cosa faranno. Ordine tipico dopo un micro nuovo: 4, poi 3.')))
    $v.Add((Con-Aiuto (Macro 'S' 'SALVATAGGI: salva cartelle, apri SALVATAGGI') '97_REGOLE\REGOLE.md, regola 2.3 Salvataggi locali' @(
        'MENU S SALVATAGGI: copie locali del progetto in SALVATAGGI (non su git; non sostituiscono commit e push).',
        '  1 SALVA CARTELLE: sottomenu (T tutti, selezione con Spazio e G, U tutto in un archivio, R radice, console)',
        '  2 apre la cartella SALVATAGGI',
        'COME SALVA: un archivio incrementale al giorno per crate, SALVATAGGI\<NOME>_Backup\<NOME>_Backup_<AAAA_MM_GG>,',
        '  zip fatto con 7-Zip e rinominato .GE614; non salva 98_TARGET, SALVATAGGI, LOG.',
        '  Le cartelle MDB (database Access, grandi) si salvano a parte, solo quando si spuntano.',
        'DOVE SI LEGGE: LOG\SALVATAGGI_LOCALI\SALVATAGGIO_<LUOGO>_LOG.MD, il riepilogo del giro, si apre da solo.',
        'Non si cancella mai un salvataggio di un giorno precedente (regola d''oro 7): il vecchio nel cestino a mano.')))
    $v.Add((Con-Aiuto (Macro 'G' 'CLAUDE E AMBIENTE: Claude, profili, log, finestra ATTIVITA') '97_REGOLE\REGOLE.md, capitolo 2 PROCESSO, sezione Schede di Windows Terminal e Claude' @(
        'MENU G CLAUDE E AMBIENTE: gli strumenti di lavoro.',
        '  1 apre Claude in una nuova scheda di Windows Terminal, nella radice',
        '  2 aggiorna i profili di Windows Terminal (uno per livello, con il suo colore; backup di settings.json)',
        '  3 git status della sola radice (tutte le repository: menu H, voce 3)',
        '  4 apre la cartella LOG',
        '  5 finestra ATTIVITA CLAUDE: orologio e attività di Claude, in una finestra a parte',
        'Claude di un livello o di un micro: menu L, dentro la cartella, voce C.')))
    $v.Add((Con-Aiuto (Macro 'H' 'GIT: SALVA = commit + push di un progetto (con i suoi micro) o T = tutti, pull, report, GitHub') '97_REGOLE\REGOLE.md, regola 2.1 Git, regola 2.2 File hash' @(
        'MENU H GIT: salvare il lavoro su GitHub e controllarlo.',
        'REPOSITORY: una per ogni macro, con dentro i suoi micro (RUST_04_CASA, ...), RUST_PROJECT per la radice',
        '  e i servizi RUST_01_MAPPE, RUST_03_CODICI, RUST_99_PROG, RUST_95_HASH. Tutte pubbliche.',
        'LAVORO DI TUTTI I GIORNI:',
        '  1 SALVA SU GIT = commit + push (il push sempre con SI) di un progetto o T = tutti',
        '  2 PULL --ff-only (prima del pull il push), 3 STATO in dettaglio',
        '  4 REPORT COMMIT e 5 REPORT PUSH, dal più recente',
        'IMPOSTAZIONE (una volta): 6 piano e prerequisiti, 7 inizializza, U unisci i micro al macro,',
        '  8 collega origin, B rigenera i bat git delle cartelle',
        'HASH: 9 crea l''impronta di casa, A verifica questa copia contro quella di casa.',
        'REGOLE: commit solo su richiesta, push solo con SI, mai --force; in ufficio niente commit (regola d''oro 8).')))
    $v.Add((Con-Aiuto (Macro 'T' 'SUBLIME TEXT: riordina gli appunti personali (sezione IDEE), apri in Sublime') 'BAT\RIORDINA_APPUNTI.ps1 (intestazione)' @(
        'MENU T SUBLIME TEXT: il file personale README_APPUNTI_PERSONALI.md (non va su git, non è una fonte).',
        '  1 RIORDINA la sezione ## IDEE: rinumera argomenti (## NN) e idee (### NN.MM), il resto non cambia',
        '  2 PROVA del riordino: mostra cosa cambierebbe, senza scrivere',
        '  3 apre il file in Sublime Text',
        'Idea nuova: "### TITOLO" in fondo al suo argomento; argomento nuovo: "## NOME"; lo script mette i numeri.')))
    $v.Add((Con-Aiuto ([pscustomobject]@{ Tipo = 'livelli'; Chiave = 'L'; Testo = 'LIVELLI E CARTELLE: naviga 01, 02, 03... e i loro micro'; Path = ''; Blocco = $null }) '97_REGOLE\REGOLE.md, regola 1.5 Uso' @(
        'MENU L LIVELLI E CARTELLE: le cartelle del progetto, lette dal disco (crescono da sole).',
        'MUOVERSI: Invio entra in una cartella, ESC sale di un livello, 0 o Home torna al menu principale, Q esce.',
        'DENTRO UNA CARTELLA, le azioni (alcune solo dove servono):',
        '  C Claude in quella cartella, S salva la cartella, M sua pagina nella mappa,',
        '  G bat git della cartella, E Esplora risorse, D TODO del livello, R raccordo CODICI_<COD>.MD,',
        '  N nuovo micro dentro il macro',
        'Con ? dentro la cartella, la spiegazione di ognuna.')))
    $v.Add((Sep 'AIUTO E USCITA'))
    $v.Add((Voce-Aiuto))
    $v.Add(([pscustomobject]@{ Tipo = 'esci'; Chiave = 'Q'; Testo = 'ESCI dal navigatore'; Path = ''; Blocco = $null }))
    return $v
}
# Sottomenu di un menu principale. Ogni menu finisce con la voce 0 ESCI (torna al menu principale; vale anche ESC).
function Voci-Macro($chiave) {
    $v = New-Object System.Collections.Generic.List[object]
    switch ($chiave) {
        'P' {
            $v.Add((Sep 'MAPPE'))
            $v.Add((Con-Aiuto (Voce '1' 'Avvia la mappa: la aggiorna se serve e la apre nel browser' { Az-MasterPlan '' $false }) '97_REGOLE\REGOLE.md, regola 2.8 Mappa' @(
                'COSA FA: se una fonte (.md, catalogo, generatore, script di BAT) è più recente dell''HTML lo rigenera,',
                '  poi apre 01_MAPPE\MAPPA_GENERALE.html nel browser. Non chiede nulla.',
                'Stessa voce dell''azione rapida M del menu principale.')))
            $v.Add((Con-Aiuto (Voce '2' 'Rigenera la mappa (forzato, dopo modifiche a TODO, DONE, regole, catalogo) e aprila' { Az-MasterPlan '' $true }) '97_REGOLE\REGOLE.md, regola 2.8 Mappa' @(
                'COSA FA: rigenera SEMPRE (01_MAPPE\genera_mappe.py), anche senza fonti più recenti, poi apre.',
                'SCRIVE: 01_MAPPE\MAPPA_GENERALE.html (generale), <NN_PROGETTO>\MAPPA_<NN_PROGETTO>.html per',
                '  ogni progetto (fuori da git) e 97_REGOLE\NAVIGATORE_VOCI.md (voci e aiuti del navigatore).',
                'A VIDEO: i file scritti, gli AVVISI (per esempio una voce del navigatore senza aiuto) ed ESITO.',
                'Log in LOG\MAPPE.',
                'QUANDO: dopo modifiche a TODO, DONE, regole, catalogo o navigatore.',
                'DOPO: controlla che la novità compaia nelle pagine (lista di chiusura del navigatore, passo 4).')))
            $v.Add((Con-Aiuto (Voce '3' 'Apri la pagina NAVIGATORE (specifiche dei menu)' { Az-MasterPlan '_s_navigatore' $false }) '97_REGOLE\REGOLE.md, capitolo 1 NAVIGATORE' @(
                'Apre nel browser SERVIZI > NAVIGATORE: i menu e le voci con file, programmi e log (aggiorna prima se serve).',
                'È la versione HTML di 97_REGOLE\NAVIGATORE_VOCI.md (generato).')))
            $v.Add((Con-Aiuto (Voce '4' 'Apri TODO generale (attivita da fare)' { Az-MasterPlan '_s_todo' $false }) '97_REGOLE\REGOLE.md, regola 2.8 Mappa' @(
                'Apre nel browser la pagina del TODO generale (TODO.md della radice, per argomento); aggiorna prima se serve.')))
            $v.Add((Con-Aiuto (Voce '5' 'Apri DONE generale (cosa e fatto)' { Az-MasterPlan '_s_done' $false }) '97_REGOLE\REGOLE.md, regola 2.8 Mappa' @(
                'Apre nel browser la pagina del DONE generale (DONE.md della radice, per argomento); aggiorna prima se serve.')))
            $v.Add((Con-Aiuto (Voce '6' 'Apri CLAUDE: regole di programmazione e tabella dei menu' { Az-MasterPlan '_s_claude' $false }) '97_REGOLE\REGOLE.md, regola 2.8 Mappa' @(
                'Apre nel browser la pagina di CLAUDE.md: principi, regole d''oro, indice per argomento; aggiorna prima se serve.')))
            $v.Add((Con-Aiuto (Voce '7' 'Apri il PIANO di progetto e le decisioni' { Az-MasterPlan '_s_piano' $false }) '97_REGOLE\REGOLE.md, regola 2.8 Mappa' @(
                'Apre nel browser PIANO_PROGETTO_RUST.md: fasi e decisioni (aperte e prese); aggiorna prima se serve.')))
            $v.Add((Con-Aiuto (Voce '8' 'Apri il CATALOGO CODICI (tutti i progetti e i micro)' { Az-MasterPlan '_s_catalogo' $false }) '97_REGOLE\REGOLE.md, capitolo 4 NOMI' @(
                'Apre nel browser il catalogo dei codici (03_CODICI\CODICI.csv): tutti i progetti e i micro; aggiorna prima se serve.')))
            $v.Add((Con-Aiuto (Voce '9' 'Apri la mappa di UN livello (04_CASA, 05_COND, ...): chiede il livello' { Az-MasterLivello }) '97_REGOLE\REGOLE.md, regola 2.8 Mappa' @(
                'CHIEDE il livello (elenco con le frecce) e apre <livello>\MAPPA_<livello>.html.',
                'Se l''elenco è vuoto: rigenera con la voce 2 (le pagine di livello nascono insieme al generale).')))
        }
        'C' {
            $v.Add((Sep 'COLLAUDO E CONTROLLI'))
            $v.Add((Con-Aiuto (Voce '1' 'Collaudo: fmt, clippy, test' { Az-Collaudo }) 'CLAUDE.md, sezione Collaudo; 97_REGOLE\REGOLE.md, capitolo 3 RUST' @(
                'COSA FA, in ordine (tutti e tre, anche se uno fallisce):',
                '  1. cargo fmt --check: il codice del workspace è formattato come vuole rustfmt (non modifica nulla; mai --all, che tocca egui_custom)',
                '  2. cargo clippy --workspace -- -D warnings: il controllore del codice; ogni avviso è un errore',
                '     (controlla anche i commenti //! e /// richiesti dalla regola d''oro 11)',
                '  3. cargo test --workspace: tutti i test',
                'A VIDEO: le righe di cargo in diretta; per ogni passo OK o ERRORE con le ultime righe dell''errore.',
                'DOVE SCRIVE: LOG\COLLAUDO\COL_<data_ora>_LOG.txt con l''output completo; in fondo ESITO OK o ERRORE.',
                'QUANDO: prima di dichiarare finito un lavoro. Un passo fallito si corregge; se si dichiara, con l''output.',
                'La prima volta (o dopo la Z) è lunga: 98_TARGET si ricompila.')))
            $v.Add((Con-Aiuto (Voce '2' 'Controlla i livelli: catalogo contro cartelle su disco' { Esegui-Script 'CONTROLLA_LIVELLI.ps1' @() }) 'CLAUDE.md (Regole dei microprogetti) e 97_REGOLE\REGOLE.md, capitolo 4 NOMI' @(
                'COSA FA: confronta il catalogo (03_CODICI\CODICI.csv) con le cartelle su disco. Non modifica nulla.',
                'ERRORI: cartella o Cargo.toml mancanti per un ATTIVO, crate con nome diverso, cartella NN_XXXX fuori catalogo,',
                '  TODO_/DONE_ mancanti, un CLAUDE.md fuori dalla radice. AVVISI: micro proposti non ancora creati.',
                'DOVE SCRIVE: LOG\LIVELLI\LIV_<data_ora>_LOG.txt. Esito 0 OK, 1 avvisi, 2 errore.')))
        }
        'R' {
            $v.Add((Sep 'RUST: AVVIO DEL PROGRAMMA GENERALE (compila solo se serve)'))
            $v.Add((Con-Aiuto (Voce '1' 'PROGRAMMA DEBUG: per controllare gli errori. Compila le ultime modifiche e avvia il programma generale (con la finestra dei log)' { Az-Compila 'debug' }) '97_REGOLE\REGOLE.md, capitolo 1 NAVIGATORE, sezione Avvio del programma generale e dei micro' @(
                'A COSA SERVE: controllare gli errori dopo una modifica.',
                'COSA FA, in ordine:',
                '  1. cargo build --workspace: compila solo le modifiche (senza modifiche: pochi secondi)',
                '  2. a video "nessuna modifica dall''ultima compilazione" oppure quanti crate ha compilato',
                '  3. avvia 98_TARGET\debug\programma_generale.exe: di prova, più lento, con la finestra nera dei log accanto',
                'Se la compilazione fallisce il programma generale NON si avvia (si aprirebbe la versione vecchia):',
                '  a video le ultime 12 righe dell''errore.',
                'DOVE SCRIVE: LOG\COMPILA\CMP_debug_<data_ora>_LOG.txt.',
                'Il programma generale scrive debug nel titolo e nella barra in alto (in colore di avviso).',
                'In alto: titolo, poi barra dei menu e delle icone (si sposta con la maniglia ⠿); al centro 12 schede.',
                'DOPO: se è tutto a posto, voce 2 PROGRAMMA RELEASE.')))
            $v.Add((Con-Aiuto (Voce '2' 'PROGRAMMA RELEASE: versione definitiva. Se ci sono modifiche le compila in release, poi avvia il programma generale' { Az-Compila 'release' }) '97_REGOLE\REGOLE.md, capitolo 1 NAVIGATORE, sezione Avvio del programma generale e dei micro' @(
                'A COSA SERVE: la versione definitiva, quella del cliente.',
                'COSA FA, in ordine:',
                '  1. cargo build --workspace --release: compila solo se ci sono modifiche non ancora compilate in release',
                '  2. avvia 98_TARGET\release\programma_generale.exe: veloce, senza finestra nera',
                'Se la compilazione fallisce il programma generale NON si avvia: a video le ultime righe dell''errore.',
                'DOVE SCRIVE: LOG\COMPILA\CMP_release_<data_ora>_LOG.txt.',
                'Il programma generale scrive release nel titolo e nella barra in alto (in verde).',
                'QUANDO: dopo la voce 1, quando con il debug è tutto a posto. La prima release è lunga.')))
        }
        'K' {
            $v.Add((Sep 'CATALOGO E MICRO'))
            $v.Add((Con-Aiuto (Voce '1' 'Controlla il catalogo dei codici' { Esegui-Script 'GENERA_RACCORDI.ps1' @('-SoloControlli') }) '97_REGOLE\REGOLE.md, capitolo 4 NOMI' @(
                'COSA FA: controlla 03_CODICI\CODICI.csv senza scrivere nulla (GENERA_RACCORDI.ps1 -SoloControlli).',
                'ERRORI: (livello, codice) o crate doppi, padre mancante, cartella incoerente con livello e padre, cicli, formato dei codici.',
                'AVVISI: cartella o crate non ancora creati (micro solo proposto).',
                'DOVE SCRIVE: LOG\RACCORDI\RAC_<data_ora>_LOG.txt. Esito 0 OK, 1 avvisi, 2 errore.')))
            $v.Add((Con-Aiuto (Voce '2' 'Genera i raccordi CODICI_<COD>.MD' { if (Chiedi-SI 'Scrivo i raccordi nelle cartelle dei micro.') { Esegui-Script 'GENERA_RACCORDI.ps1' @() } else { 1 } }) '97_REGOLE\REGOLE.md, capitolo 4 NOMI' @(
                'COSA FA: gli stessi controlli della voce 1; senza errori scrive CODICI_<COD>.MD in ogni cartella che esiste.',
                '  Un raccordo scritto a mano (senza intestazione GENERATO) non si tocca. I raccordi non si modificano: si cambia il csv.',
                'DOVE SCRIVE: le cartelle dei micro; log in LOG\RACCORDI.',
                'QUANDO: dopo ogni modifica a CODICI.csv.')))
            $v.Add((Con-Aiuto (Voce '3' 'Ricrea 03_CODICI.mdb dal csv (il vecchio va in SALVATAGGI)' { if (Chiedi-SI 'Ricreo il catalogo .mdb.') { Esegui-Script 'CREA_CATALOGO_MDB.ps1' @('-Ricrea') } else { 1 } }) '97_REGOLE\REGOLE.md, capitolo 5 ACCESS' @(
                'COSA FA: ricrea 03_CODICI\03_CODICI.mdb dallo schema, importa CODICI.csv e controlla che coincidano.',
                '  Il vecchio .mdb non si cancella: va in SALVATAGGI\03_CODICI_Backup. Il .mdb è una vista: la fonte è il csv.',
                'DOVE SCRIVE: LOG\CATALOGO\CAT_<data_ora>_LOG.txt.',
                'QUANDO: dopo una riga nuova nel catalogo (per esempio dopo la voce 4).')))
            $v.Add((Con-Aiuto (Voce '4' 'Nuovo micro' { Az-NuovoMicro '' '' }) '97_REGOLE\REGOLE.md, capitolo 4 NOMI e CLAUDE.md (Regole dei microprogetti)' @(
                'CHIEDE, in ordine:',
                '  1. il codice: 3 o 4 lettere maiuscole (unico dentro il macro), oppure DFnn / TBnn / UTnn',
                '  2. se il codice non è ancora nel catalogo: livello del progetto (04-09), codice del padre, nome esteso',
                'COSA FA:',
                '  1. PROVA: mostra cosa farebbe, senza scrivere nulla',
                '  2. alla conferma: crea la cartella e i file dal modello 02_BASE\TEMPLATE_MICRO,',
                '     aggiunge la riga a 03_CODICI\CODICI.csv (se nuovo) e il crate ai members di Cargo.toml,',
                '     rigenera i raccordi CODICI_<COD>.MD e prova cargo check -p <crate>',
                'Non cancella e non sovrascrive mai un file. Un codice già nel catalogo si completa soltanto.',
                'DOVE SCRIVE: LOG\NUOVO_MICRO\NMI_<data_ora>_LOG.txt.',
                'DOPO: menu K, voce 3 (il .mdb del catalogo non si aggiorna da solo); i bat git con menu H, voce B.')))
            $v.Add((Con-Aiuto (Voce '5' 'Scanner Access: inventario e controllo nomi di un .mdb (lavora su una copia)' { Az-ScannerMdb }) '97_REGOLE\REGOLE.md, regola 5.4 Lettura della struttura (scanner)' @(
                'CHIEDE: il percorso del .mdb.',
                'COSA FA: lavora su una copia in %TEMP%, in sola lettura: inventario degli oggetti e controllo dei nomi.',
                'DOVE SCRIVE: 03_CODICI\OGGETTI\OGGETTI_<mdb>.csv (in git). Il database non si modifica.')))
            $v.Add((Con-Aiuto (Voce '6' 'Ricollega Access: le tabelle collegate di un macro verso i suoi database (prima una prova)' { Az-RicollegaMdb }) '97_REGOLE\REGOLE.md, capitolo 5 ACCESS' @(
                'REGOLA: ogni tabella collegata punta al database del macro in cui la tabella è locale (il proprietario),',
                '  mai a un altro macro o a cartelle fuori dal progetto.',
                'CHIEDE: la cartella del macro (per esempio 05_COND).',
                'COSA FA, in ordine:',
                '  1. PROVA (-Prova): elenca cosa cambierebbe, senza toccare i database',
                '  2. alla conferma ricollega le tabelle come nella prova',
                '  3. ultima domanda: togliere anche i collegamenti senza origine nel macro (ROTTO nella prova)',
                'QUANDO: dopo aver spostato o rinominato un database del macro; una tabella che sta fuori',
                '  si importa prima nel database di un micro del macro, che ne diventa il proprietario.')))
            $v.Add((Con-Aiuto (Voce '7' 'AGGIORNA ACCESS ---> SQLITE: copia i dati di un micro nel database SQLite del macro' { Az-AggiornaSqlite }) '97_REGOLE\REGOLE.md, regola 6.7 Sincronizzazione Access -> SQLite' @(
                'A COSA SERVE: portare i dati Access di un micro nel database SQLite del suo macro',
                '  (50_SQLI\DATI\<NN>_<MACRO>.sqlite, uno per macro), da cui li leggono il programma generale e le finestre Rust.',
                'CHIEDE: il codice del micro (per esempio ANAG); Invio vuoto = solo RICOGNIZIONE di tutti i micro.',
                'COSA FA con un micro che ha SQLITE_COPIA.csv nella sua cartella (oggi: ANAG):',
                '  1. legge con DAO, in sola lettura, le tabelle Access elencate nel file',
                '  2. in una sola transazione: record nuovi inseriti, diversi aggiornati, tolti in Access ATTIVO = 0',
                '  3. controllo finale tabella per tabella; se qualcosa non torna non salva niente',
                'RICOGNIZIONE: dice micro per micro COPIA PRONTA, DA PREPARARE (manca SQLITE_COPIA.csv) o SOLO SQLITE.',
                'PRIMA: chiudi il programma generale e le finestre Rust che usano il database.',
                'STESSA FUNZIONE nel programma generale (solo ricognizione): SERVIZI > AGGIORNA ACCESS -> SQLITE, pulsante Avvia.',
                'DOVE SCRIVE: LOG\SQLITE\SQL_<data_ora>_LOG.txt. Esito 0 fatto, 2 errore.')))
        }
        'S' {
            $v.Add((Sep 'SALVATAGGI'))
            $v.Add((Con-Aiuto ((Voce '1' 'SALVA CARTELLE: menu di salvataggio (T tutti, selezione di piu cartelle, console)' { Menu-Salva }) | Add-Member -NotePropertyName Sim -NotePropertyValue $true -PassThru) '97_REGOLE\REGOLE.md, regola 2.3 Salvataggi locali, regola 2.4 Log' @(
                'Apre il sottomenu SALVA CARTELLE (BAT\SALVATAGGIO_LOCALE_7ZIP.BAT): per ogni cartella la data',
                '  dell''ultimo salvataggio.',
                'TASTI:',
                '  T TUTTI: prima crea l''impronta HASH, poi salva ogni cartella 01-99 una per una e la radice',
                '    (le cartelle MDB no); in cima al riepilogo il blocco HASH = OK',
                '  Spazio spunta una riga, G salva le spuntate (anche le cartelle ...\MDB), X toglie le spunte',
                '  U tutto il progetto in un archivio solo (no MDB), R solo la radice (file liberi, .git, .cargo, BAT)',
                '  C console del bat (scegli tu), V apre SALVATAGGI, L rilegge il riepilogo dell''ultimo giro',
                '  Invio o ESC torna al menu',
                'DOVE SCRIVE: SALVATAGGI\<NOME>_Backup\<NOME>_Backup_<AAAA_MM_GG>\ (archivio .GE614 incrementale del giorno);',
                '  riepilogo del giro in LOG\SALVATAGGI_LOCALI\SALVATAGGIO_<LUOGO>_LOG.MD, aperto nel Blocco note,',
                '  con una riga per cartella (esito, avvisi, errori, log) ed ESITO DEL GIRO.',
                'Non cancella e non sovrascrive mai un archivio di un giorno precedente.')))
            $v.Add((Con-Aiuto (Voce '2' 'Apri la cartella SALVATAGGI' { Start-Process explorer.exe (Join-Path $Radice 'SALVATAGGI'); 0 }) '97_REGOLE\REGOLE.md, regola 2.3 Salvataggi locali' @(
                'Apre SALVATAGGI in Esplora risorse. Il vecchio si manda nel cestino solo a mano (regola d''oro 7).')))
        }
        'H' {
            $v.Add((Sep 'GIT: SALVARE IL LAVORO - il commit attiva anche il push (con SI); i micro sono dentro la repository del macro'))
            $v.Add((Con-Aiuto (Voce '1' 'SALVA SU GIT = COMMIT + PUSH (T = collettivo, oppure un progetto: il macro con i suoi micro dentro): messaggio, commit, poi push con SI' { Az-GitRep 'Salva' }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'CHIEDE, in ordine:',
                '  1. il progetto: un macro (con tutti i suoi micro dentro), la sola radice RUST_PROJECT, o T = tutti;',
                '     accanto a ognuno lo stato: modifiche, commit da inviare, non collegata a GitHub',
                '  2. il messaggio del commit (solo se ci sono modifiche; vuoto = annulla)',
                'COSA FA, in ordine:',
                '  1. commit delle repository scelte (con T: anche l''impronta HASH, prima di RUST_95_HASH)',
                '  2. mostra cosa parte e dove, poi PUSH solo se scrivi SI',
                '     senza SI i commit restano locali e partono con il prossimo SALVA (anche senza modifiche nuove)',
                '  3. una repository senza origin si collega da sola; se non esiste su GitHub si salta e alla fine',
                '     compare nell''elenco da creare, con il suo bat GIT_<COD>_7_CREA_GITHUB.BAT',
                'RIFIUTA il commit se un micro ha ancora un suo .git (menu H, voce U) o se manca il blocco .gitignore.',
                'DOVE SCRIVE: LOG\GIT\GIT_<LUOGO>_LOG.MD, riscritto a ogni SALVA e aperto nel Blocco note:',
                '  tabella REPOSITORY / COMMIT / PUSH, totali, ESITO, avvisi ed errori. Storico in GIT_Salva_*_LOG.txt.',
                'Mai --force. In ufficio niente commit (regola d''oro 8).')))
            $v.Add((Con-Aiuto (Voce '2' 'PULL: di un progetto o T = tutti; solo --ff-only e solo senza commit da inviare' { Az-GitRep 'Pull' }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'CHIEDE: il progetto (macro con i suoi micro, radice) o T = tutti.',
                'COSA FA: git pull --ff-only di ogni repository scelta.',
                'RIFIUTA (e non tocca nulla) se ci sono commit da inviare (prima del pull il push),',
                '  modifiche locali o storie diverse da GitHub.',
                'QUANDO: in ufficio o a San Giorno per avere il lavoro salvato a casa.',
                '  La sola radice si aggiorna già all''avvio del navigatore (fuori casa); i macro con questa voce o con la Z.',
                'DOPO: menu H, voce A (verifica hash) per controllare che la copia sia uguale a quella di casa.')))
            $v.Add((Con-Aiuto (Voce '3' 'STATO in dettaglio: i file modificati di ogni repository (sola lettura)' { Az-GitTutte }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'Sola lettura: git status di RUST_PROJECT e di ogni repository dei macro, con i file modificati.')))
            $v.Add((Sep 'REPORT: cosa e'' stato salvato (dal piu recente; COLLETTIVO = piu repository insieme)'))
            $v.Add((Con-Aiuto (Voce '4' 'REPORT COMMIT: i salvataggi, collettivi e singoli, con le repository e i codici dei commit' { Esegui-Script 'GIT_REPOSITORY.ps1' @('-Azione', 'ReportCommit', '-Tutte') }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'Sola lettura: i commit dal più recente, con repository e codici; COLLETTIVO = stesso messaggio, stesso giorno,',
                '  in più repository. Il report resta anche in LOG\GIT.')))
            $v.Add((Con-Aiuto (Voce '5' 'REPORT PUSH: gli invii a GitHub, collettivi e singoli, con quanti commit per repository' { Esegui-Script 'GIT_REPOSITORY.ps1' @('-Azione', 'ReportPush', '-Tutte') }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'Sola lettura: gli invii a GitHub dal più recente, con quanti commit per repository;',
                '  COLLETTIVO = invii a meno di 5 minuti l''uno dall''altro. Il report resta anche in LOG\GIT.')))
            $v.Add((Sep 'REPOSITORY SU GITHUB (si imposta una volta)'))
            $v.Add((Con-Aiuto (Voce '6' 'Piano delle repository RUST_<NN>_<COD> (una per macro, micro dentro) e controllo dei prerequisiti: sola lettura' { Esegui-Script 'GITHUB_PIANO.ps1' @() }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'Sola lettura: le repository RUST_<NN>_<COD> previste dal catalogo e cosa manca (git, origin, micro da unire).',
                'Non crea, non fa commit e non fa push. Log: LOG\GITHUB\GHB_<data_ora>_LOG.txt.')))
            $v.Add((Con-Aiuto (Voce '7' 'Inizializza le repository: git init per cartella e blocco .gitignore dal catalogo (una o T = tutte; nessun commit)' { Az-GitRep 'Inizializza' }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'CHIEDE: una cartella o T = tutte.',
                'COSA FA: git init dove manca e blocco .gitignore generato dal catalogo. Nessun commit.',
                'QUANDO: una volta, per un macro o un servizio nuovo.')))
            $v.Add((Con-Aiuto (Voce 'U' 'UNISCI I MICRO AL MACRO: il .git di un micro (vecchia regola) va in SALVATAGGI\GIT_MICRO_Backup, poi .gitignore del macro (nessun commit)' { Az-GitRep 'Unisci' }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'COSA FA: il .git di un micro della vecchia regola non si cancella, va in SALVATAGGI\GIT_MICRO_Backup;',
                '  poi riscrive il .gitignore del macro. Nessun commit.',
                'QUANDO: se il commit di un macro rifiuta perché un micro ha ancora un suo .git.')))
            $v.Add((Con-Aiuto (Voce '8' 'Collega origin su GitHub (una o T = tutte): dopo aver creato la repository sul sito; chiede l''account' { Az-GitRep 'Remote' }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'CHIEDE: una cartella o T = tutte, poi l''account GitHub.',
                'COSA FA: imposta origin https://github.com/<account>/RUST_<NN>_<COD>.git; un origin già impostato non si cambia.',
                'PRIMA: crea sul sito la repository vuota (lo script non crea repository su GitHub).')))
            $v.Add((Con-Aiuto (Voce 'B' 'BAT GIT DELLE CARTELLE: rigenera in ogni cartella i GIT_<COD>_*.BAT (si usano da Esplora risorse o, dentro la cartella, con la voce G)' { Esegui-Script 'GENERA_BAT_GIT.ps1' @() }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'COSA FA: riscrive in ogni cartella del catalogo e nei servizi i 7 bat GIT_<COD>_<N>_<ATTIVITA>.BAT',
                '  (stato, salva, pull, report commit e push, apri e crea su GitHub). Sono generati: non si modificano a mano.',
                'Log: LOG\GIT\GENERA_BAT_GIT_<data_ora>_LOG.txt.')))
            $v.Add((Sep 'HASH'))
            $v.Add((Con-Aiuto (Voce '9' 'HASH: crea il file hash dell''originale (CASA); si crea anche a ogni commit collettivo e a ogni salvataggio collettivo' { Az-Hash 'Genera' }) '97_REGOLE\REGOLE.md, regola 2.2 File hash di controllo' @(
                'A COSA SERVE: l''impronta di casa, per controllare che una copia su un altro PC sia identica.',
                'COSA FA: scrive 95_HASH\HASH_RUST_CASA.txt (95_HASH\HASH_RUST.ps1 -Azione Genera):',
                '  [REPOSITORY] con il commit di ognuna, [FILE] con lo SHA-256 di ogni file di codice',
                '  (.rs .toml .lock .md .ps1 .bat .py .csv .sql, .gitignore, .gitattributes; senza i CR di fine riga);',
                '  esclusi log, salvataggi, build, .mdb, HTML generati.',
                'SI CREA ANCHE DA SOLO: a ogni commit collettivo (SALVA con T) e a ogni salvataggio T.',
                'QUANDO a mano: a casa, che è l''originale. Esito 0 OK, 2 errore.')))
            $v.Add((Con-Aiuto (Voce 'A' 'HASH: verifica questa copia contro l''originale (dopo il pull su un altro PC: ufficio, San Giorno)' { Az-Hash 'Verifica' }) '97_REGOLE\REGOLE.md, regola 2.2 File hash di controllo' @(
                'COSA FA: confronta questa copia con 95_HASH\HASH_RUST_CASA.txt (l''impronta dell''ultimo SALVA di casa)',
                '  e scrive 95_HASH\CONFRONTO_RUST_<LUOGO>.txt con i file diversi, mancanti o in più.',
                'IL LUOGO è quello scelto all''avvio del navigatore; a casa vale PROVA_CASA (e mostra come differenze',
                '  le modifiche non ancora salvate).',
                'QUANDO: in ufficio o a San Giorno, dopo un pull. Dopo la Z non serve: la Z lo fa da sola.',
                'ESITO: 0 identico, 1 differenze, 2 errore.')))
        }
        'T' {
            $v.Add((Sep 'SUBLIME TEXT: README_APPUNTI_PERSONALI.md'))
            $v.Add((Con-Aiuto (Voce '1' 'RIORDINA le idee: rinumera argomenti (##) e idee (###), sposta le idee fuori argomento in DA SMISTARE; il resto del file non cambia' { Az-RiordinaAppunti $false }) 'BAT\RIORDINA_APPUNTI.ps1 (intestazione)' @(
                'COSA FA: nella sezione ## IDEE di README_APPUNTI_PERSONALI.md rinumera argomenti (## NN) e idee (### NN.MM);',
                '  le idee prima del primo argomento vanno in DA SMISTARE; il resto del file non cambia.',
                'PRIMA: salva il file se è aperto in Sublime con modifiche. Copia del file in SALVATAGGI\RADICE_Backup.',
                'Per vedere prima cosa cambia: voce 2.')))
            $v.Add((Con-Aiuto (Voce '2' 'PROVA del riordino: mostra cosa cambierebbe, senza scrivere il file (risultato nel log LOG\APPUNTI)' { Az-RiordinaAppunti $true }) 'BAT\RIORDINA_APPUNTI.ps1 (intestazione)' @(
                'Come la voce 1 ma senza scrivere il file: mostra cosa cambierebbe; risultato in LOG\APPUNTI.')))
            $v.Add((Con-Aiuto (Voce '3' 'Apri README_APPUNTI_PERSONALI.md in Sublime Text' { Az-ApriSublime (Join-Path $Radice 'README_APPUNTI_PERSONALI.md') }) 'BAT\RIORDINA_APPUNTI.ps1 (intestazione)' @(
                'Apre il file in Sublime Text (cercato in C:\Program Files). Sublime tiene aperta la cartella: chiudilo',
                '  prima di rinominare o spostare cartelle.')))
        }
        'G' {
            $v.Add((Sep 'CLAUDE E AMBIENTE'))
            $v.Add((Con-Aiuto (Voce '1' 'Apri Claude in una nuova scheda (RUST_PROJECT)' { Az-Claude $Radice }) '97_REGOLE\REGOLE.md, capitolo 2 PROCESSO, sezione Schede di Windows Terminal e Claude' @(
                'Apre Claude in una nuova scheda di Windows Terminal nella radice (AVVIA_CLAUDE_RUST_PROJECT.bat).',
                'Per un livello o un micro: menu L, dentro la cartella, voce C.')))
            $v.Add((Con-Aiuto (Voce '2' 'Aggiorna i profili di Windows Terminal' { if (Chiedi-SI 'Aggiorno settings.json di Windows Terminal (con backup).') { Esegui-Script 'AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1' @() } else { 1 } }) '97_REGOLE\REGOLE.md, capitolo 2 PROCESSO, sezione Schede di Windows Terminal e Claude' @(
                'COSA FA: un profilo per la radice, per ogni livello NN_CODICE e per BAT, ognuno con il suo colore, che apre claude lì.',
                '  Prima di scrivere fa il backup di settings.json; i profili ACCESS del vecchio progetto non si toccano.',
                'QUANDO: quando nasce un livello nuovo.')))
            $v.Add((Con-Aiuto (Voce '3' 'Stato di git della sola radice RUST_PROJECT (tutte le repository: menu H, voce 3)' { Az-Git }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'Sola lettura: git status della sola radice RUST_PROJECT. Tutte le repository: menu H, voce 3.')))
            $v.Add((Con-Aiuto (Voce '4' 'Apri la cartella dei log' { Start-Process explorer.exe (Join-Path $Radice 'LOG'); 0 }) '97_REGOLE\REGOLE.md, regola 2.4 Log' @(
                'Apre LOG in Esplora risorse: una cartella per funzione, un file nuovo a ogni esecuzione,',
                '  e il registro del luogo NAVIGATORE_<LUOGO>_LOG.MD. I log non si cancellano (regola d''oro 7).')))
            $v.Add((Con-Aiuto (Voce '5' 'ATTIVITA DI CLAUDE: apre la finestra a parte con stato, orologio e ultime attivita (si apre da sola all''avvio di Claude)' { Esegui-Script 'ATTIVITA_CLAUDE.ps1' @('-Apri') }) '97_REGOLE\REGOLE.md, capitolo 2 PROCESSO, sezione Schede di Windows Terminal e Claude' @(
                'COSA FA: apre la finestra ATTIVITA CLAUDE in una finestra di Windows Terminal a parte (wt -w ATTIVITA);',
                '  se è già aperta non ne apre una seconda.',
                'COSA MOSTRA: in alto lo stato con l''orologio (da quanto dura):',
                '  LAVORO (un comando in corso), RAGIONO (tra un comando e l''altro), ASPETTO TE (permesso o risposta),',
                '  FERMO (ha finito); sotto, le attività dalla più recente (in alto) alla precedente.',
                'DA DOVE: gli hook di .claude\settings.local.json chiamano BAT\attivita_claude.py, che scrive',
                '  LOG\CLAUDE_ATTIVITA\CLAUDE_ATTIVITA_<AAAA_MM_GG>.log.',
                'Si apre da sola all''avvio di Claude. Se resta vuota (NESSUNA ATTIVITA REGISTRATA OGGI) mancano gli hook:',
                '  .claude non va su git e non torna con un pull o con la Z.')))
        }
    }
    $v.Add((Sep 'AIUTO E USCITA'))
    $v.Add((Voce-Aiuto))
    $v.Add((Torna 'ESCI: torna al menu principale (anche ESC)'))
    return $v
}
function Voci-Nodo($path) {
    $v = New-Object System.Collections.Generic.List[object]
    $rel = Rel $path
    if ($rel -eq '') {
        $v.Add((Sep 'LIVELLI E CARTELLE (frecce + Invio)'))
    } else {
        $v.Add((Sep 'AZIONI SU QUESTA CARTELLA'))
        $v.Add((Con-Aiuto (Voce 'C' 'Apri Claude qui (scheda con il profilo del livello)' { Az-Claude $path }) '97_REGOLE\REGOLE.md, capitolo 2 PROCESSO, sezione Schede di Windows Terminal e Claude' @(
            'Apre Claude in una nuova scheda, con il profilo del livello, partendo da questa cartella.')))
        $nome = $rel
        if ($rel -match '^\d\d_') {
            $v.Add((Con-Aiuto (Voce 'S' "Salva questa cartella ($rel)" { Az-Salva $nome }) '97_REGOLE\REGOLE.md, regola 2.3 Salvataggi locali' @(
                'Salva solo questa cartella (con i micro sotto, senza MDB) in SALVATAGGI, archivio incrementale del giorno.',
                'Il riepilogo del giro si apre nel Blocco note. Più cartelle insieme: menu S, voce 1.')))
        }
        $mpid = $rel -replace '\\', '/'
        if ($rel -notmatch '^\d\d_') { $mpid = '' }
        $v.Add((Con-Aiuto (Voce 'M' 'Apri la pagina di questa cartella nella mappa' { Az-MasterPlan $mpid $false }) '97_REGOLE\REGOLE.md, regola 2.8 Mappa' @(
            'Apre nel browser la pagina di questa cartella nella mappa (aggiorna prima se serve).')))
        if (Get-ChildItem -LiteralPath $path -File -Filter 'GIT_*.BAT' -ErrorAction SilentlyContinue) {
            $v.Add((Con-Aiuto (Voce 'G' 'GIT di questa cartella: i bat GIT_*.BAT (stato, salva, pull, report, apri o crea su GitHub)' { Az-BatGit $path }) '97_REGOLE\REGOLE.md, regola 2.1 Git' @(
                'Elenco dei bat GIT_<COD>_*.BAT della cartella: stato, salva, pull, report, apri o crea su GitHub.',
                'Valgono per questa cartella con i micro sotto; per un micro push e pull valgono per tutta la repository del macro.')))
        }
        $v.Add((Con-Aiuto (Voce 'E' 'Apri in Esplora risorse' { Start-Process explorer.exe $path; 0 }) '97_REGOLE\REGOLE.md, regola 1.5 Uso' @(
            'Apre questa cartella in Esplora risorse.')))
        $v.Add((Con-Aiuto (Voce 'D' 'Mostra TODO_<cartella>.md' { Az-Mostra (Join-Path $path ('TODO_' + (Split-Path $path -Leaf) + '.md')) 40 }) 'CLAUDE.md, Regole dei microprogetti, R6' @(
            'Mostra a video le prime 40 righe di TODO_<cartella>.md: dove ripartire nel livello (max 3 attività ATTIVE).')))
        if ($cat.ContainsKey($rel)) {
            $riga = $cat[$rel]; $liv = $riga.Livello; $cod = $riga.Codice
            $v.Add((Con-Aiuto (Voce 'R' "Mostra il raccordo CODICI_$cod.MD" { Az-Mostra (Join-Path $path "CODICI_$cod.MD") 60 }) '97_REGOLE\REGOLE.md, capitolo 4 NOMI' @(
                'Mostra a video CODICI_<COD>.MD, generato dal catalogo: identità, padre, crate, link alla mappa.',
                'Non si modifica a mano: si cambia CODICI.csv e si rigenera (menu K, voce 2).')))
            if (([int]$liv -ge 4 -and [int]$liv -le 9) -or [int]$liv -eq 96) {
                $v.Add((Con-Aiuto (Voce 'N' "Nuovo micro dentro $cod" { Az-NuovoMicro $liv $cod }) '97_REGOLE\REGOLE.md, capitolo 4 NOMI e CLAUDE.md (Regole dei microprogetti)' @(
                    'Come menu K, voce 4, con livello e padre già presi da questa cartella: chiede codice e nome,',
                    '  mostra cosa farebbe, poi crea il micro. DOPO: menu K, voce 3.')))
            }
        }
        $v.Add((Voce-Aiuto))
        $v.Add((Sep 'CARTELLE CONTENUTE (frecce + Invio)'))
    }
    $sub = Get-ChildItem -LiteralPath $path -Directory -ErrorAction SilentlyContinue | Where-Object { $nascoste -notcontains $_.Name } | Sort-Object Name
    foreach ($d in $sub) { $v.Add([pscustomobject]@{ Tipo = 'cartella'; Chiave = ''; Testo = $d.Name; Path = $d.FullName; Blocco = $null }) }
    if (@($sub).Count -eq 0) { $v.Add((Sep '(nessuna cartella contenuta)')) }
    return $v
}

# ---------------------------------------------------------------- disegno
function Pulisci { if (-not $Simula) { try { Clear-Host } catch {} } else { Write-Host ('-' * 70) } }
function Accorcia([string]$p, [int]$max) {
    # un percorso lungo si accorcia al centro con ... cosi' sta sempre su una riga sola (niente ritorni a capo)
    if ($p.Length -le $max) { return $p }
    $a = [int](($max - 3) * 0.4); $b = $max - 3 - $a
    return $p.Substring(0, $a) + '...' + $p.Substring($p.Length - $b)
}
function Mostra($pila, $voci, $sel, $in) {
    $nodo = $pila[$pila.Count - 1]
    $rel = Rel $nodo
    $liv = $pila.Count - 1
    $desc = Descrizione $nodo
    if ($macro) { $titolo = 'MENU ' + $macro + ' - ' + ($voci | Where-Object { $_.Tipo -eq 'sep' } | Select-Object -First 1).Testo }
    elseif ($rel -eq '' -and $pila.Count -eq 1) { $titolo = 'RUST_PROJECT - MENU PRINCIPALE' }
    elseif ($rel -eq '') { $titolo = 'LIVELLI E CARTELLE' }
    else { $titolo = (Split-Path $nodo -Leaf); if ($desc) { $titolo += ' - ' + $desc } }
    $col = ColoreNodo $nodo
    try { $Host.UI.RawUI.WindowTitle = "NAVIGATORE - $titolo" } catch {}
    Pulisci
    $fg = 'Black'; if ($col -in @('Blue', 'DarkGray', 'DarkMagenta', 'DarkCyan', 'Red', 'Magenta')) { $fg = 'White' }
    $etich = if ($macro -or $pila.Count -eq 1) { 'MENU' } else { 'LIVELLO ' + ($pila.Count - 2) }   # la lista delle cartelle e' il livello 0, 02_BASE il livello 1
    $w = 100; try { $w = $Host.UI.RawUI.WindowSize.Width - 1 } catch {}
    $w = [Math]::Max(60, [Math]::Min($w, 118))
    $stelle = '*' * $w
    Write-Host $stelle -ForegroundColor Yellow
    Write-Host ('***   NAVIGATORE RUST_PROJECT   versione ' + $Versione) -ForegroundColor Yellow
    Write-Host $stelle -ForegroundColor Yellow
    Write-Host 'CARTELLA:' -ForegroundColor DarkYellow
    Write-Host ('  ' + (Accorcia $nodo ($w - 2))) -ForegroundColor Cyan
    Write-Host 'LOG:' -ForegroundColor DarkYellow
    Write-Host ('  ' + (Accorcia $NavLog ($w - 2))) -ForegroundColor Cyan
    Write-Host $stelle -ForegroundColor Yellow
    Write-Host ('  {0}  |  {1}  ' -f $etich, $titolo) -ForegroundColor $fg -BackgroundColor $col
    Write-Host ''
    $h = 40; try { $h = $Host.UI.RawUI.WindowSize.Height } catch {}
    $visBase = [Math]::Max(6, $h - 16)
    $vis = $visBase
    $inizio = [Math]::Max(0, [Math]::Min($sel - [int]($vis / 2), $voci.Count - $vis))
    $fine = [Math]::Min($voci.Count, $inizio + $vis)
    # menu principale e sottomenu: due colonne se la finestra e' larga (Sinistra/Destra cambiano colonna); il testo intero della voce scelta sta sotto
    $meta = [int][Math]::Ceiling($voci.Count / 2)
    $script:due = (($macro -or $pila.Count -eq 1) -and $w -ge 100 -and $meta -le $visBase)
    if ($script:due) {
        $script:meta = $meta
        $cw = [int](($w - 4) / 2)
        for ($r = 0; $r -lt $meta; $r++) {
            foreach ($idx in @($r, ($r + $meta))) {
                if ($idx -ge $voci.Count) { continue }
                $x = $voci[$idx]
                if ($x.Tipo -eq 'sep') { $cella = '-- ' + $x.Testo + ' --' } elseif ($x.Chiave) { $cella = ('[{0}] {1}' -f $x.Chiave, $x.Testo) } else { $cella = $x.Testo }
                if ($cella.Length -gt ($cw - 3)) { $cella = $cella.Substring(0, $cw - 6) + '...' }   # taglio in fondo: il testo intero e' sotto la lista
                if ($idx -eq $sel) { Write-Host ('> ' + $cella.PadRight($cw - 2)) -NoNewline -ForegroundColor Black -BackgroundColor White }
                elseif ($x.Tipo -eq 'sep') { Write-Host ('  ' + $cella.PadRight($cw - 2)) -NoNewline -ForegroundColor DarkYellow }
                else { Write-Host ('  ' + $cella.PadRight($cw - 2)) -NoNewline }
            }
            Write-Host ''
        }
        Write-Host ''
        Write-Host ('  ' + $voci[$sel].Testo) -ForegroundColor Cyan
        $inizio = 0; $fine = 0
    }
    if ($inizio -gt 0) { Write-Host "   ... ($inizio sopra)" -ForegroundColor DarkGray }
    for ($i = $inizio; $i -lt $fine; $i++) {
        $x = $voci[$i]
        if ($x.Tipo -eq 'sep') { Write-Host ('  -- ' + $x.Testo + ' --') -ForegroundColor DarkYellow; continue }
        if ($x.Tipo -eq 'cartella' -and -not $x.Chiave) {
            $d = ''; $r2 = Rel $x.Path; $dd = Descrizione $x.Path; if ($dd) { $d = '   ' + $dd }
            $testo = ('{0}{1}' -f '  ', ($x.Testo + '\').PadRight(22)) + $d.Trim()
        } elseif ($x.Chiave) { $testo = ('  [{0}] {1}' -f $x.Chiave, $x.Testo) } else { $testo = '  ' + $x.Testo }
        if ($i -eq $sel) { Write-Host ('> ' + $testo.TrimStart().PadRight(78)) -ForegroundColor Black -BackgroundColor White }
        else { Write-Host ('  ' + $testo.TrimStart()) }
    }
    if (-not $script:due -and $fine -lt $voci.Count) { Write-Host "   ... ($($voci.Count - $fine) sotto)" -ForegroundColor DarkGray }
    Write-Host $stelle -ForegroundColor Yellow
    $lr = ''; if ($script:due) { $lr = '   sinistra/destra: colonna' }
    if ($macro) { $f = "$su$giu scegli$lr   Invio esegue   numero: voce diretta   ? aiuto   ESC o 0 torna al menu principale   Q esci" }
    elseif ($liv -eq 0) { $f = "$su$giu scegli$lr   Invio apre il menu o esegue   lettera: azione o menu diretti   ? aiuto   ESC o Q esce" }
    else { $f = "$su$giu scegli   Invio apri/esegui   ? aiuto   ESC su di un livello   0 o Home menu principale   Q esci" }
    Write-Host $f -ForegroundColor Green
}
function Prossimo([object[]]$voci, [int]$da, [int]$verso) {
    $n = $voci.Count; $i = $da
    for ($k = 0; $k -lt $n; $k++) {
        $i = $i + $verso
        if ($i -lt 0) { $i = $n - 1 }
        if ($i -ge $n) { $i = 0 }
        if ($voci[$i].Tipo -ne 'sep') { return $i }
    }
    return $da
}

# ---------------------------------------------------------------- luogo di questo PC
# A ogni avvio si chiede dove ci si trova (richiesta dell'utente 2026-12-14; ESC tiene il luogo attuale) e si scrive in
# LOG\LUOGO_<PC>.txt (BAT\LUOGO_LOG.ps1, un solo posto): da li' il nome del registro (NAVIGATORE_CASA_LOG.MD, ...),
# del riepilogo dei salvataggi (SALVATAGGIO_CASA_LOG.MD, ...) e il luogo delle voci HASH e Z.
if (Test-Path -LiteralPath $LuogoLog) {
    $Luogo = & $LuogoLog -Radice $Radice -SoloLuogo
    if (-not $Simula) {
        $lu = @('[C] CASA', '[U] UFFICIO', '[S] SANGIORNO', '[A] ALTRO (scrivo il nome)')
        $ora = 'primo avvio su questo PC'; if ($Luogo) { $ora = "ora: $Luogo, ESC lo tiene" }
        $i = Scegli-Lista ("DOVE SEI? (PC $env:COMPUTERNAME, $ora) - il nome va nei log del navigatore e dei salvataggi") $lu
        $nuovo = ''
        if ($i -ge 0 -and $i -lt 3) { $nuovo = @('CASA', 'UFFICIO', 'SANGIORNO')[$i] } elseif ($i -eq 3) { $nuovo = (Read-Host 'Nome del luogo (lettere, numeri e _)').Trim().ToUpper() }
        if ($nuovo -match '^[A-Z0-9_]{2,20}$' -and $nuovo -ne $Luogo) { $null = & $LuogoLog -Radice $Radice -Imposta $nuovo; $Luogo = $nuovo }
    }
    $NavLog = & $LuogoLog -Radice $Radice
} else { Write-Host 'Manca BAT\LUOGO_LOG.ps1: il log prende il nome del PC.' -ForegroundColor Yellow }

# ---------------------------------------------------------------- aggiornamento da GitHub all'avvio (decisione dell'utente 2026-12-17)
# CASA e' l'origine di tutto: a casa non si scarica niente (si perderebbe il lavoro non ancora inviato).
# Fuori casa (UFFICIO, SANGIORNO, altro) su una copia git: git pull --ff-only della sola radice, dove sta BAT. Se ci sono modifiche
# locali o la storia e' divergente git rifiuta da solo e non tocca nulla. I macro si aggiornano con la voce Z o con il pull del menu H.
# Una cartella senza git (PC nuovo) la aggiorna NAVIGATORE_RUST.bat prima di avviare il navigatore.
function Aggiorna-DaGitHub {
    if ($Simula -or -not $Luogo -or $Luogo -eq 'CASA') { return }
    if (-not (Test-Path -LiteralPath (Join-Path $Radice '.git'))) { return }
    $env:GIT_TERMINAL_PROMPT = '0'   # nessuna richiesta di password: senza rete o senza accesso si ferma e lo dice
    Write-Host "Luogo ${Luogo}: aggiorno la radice da GitHub (git pull --ff-only)..." -ForegroundColor Cyan
    $prima = ((& git -C $Radice rev-parse HEAD 2>$null) | Select-Object -First 1)
    $out = (& git -C $Radice pull --ff-only 2>&1) -join ' '
    $rc = $LASTEXITCODE
    $dopo = ((& git -C $Radice rev-parse HEAD 2>$null) | Select-Object -First 1)
    $quando = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    if ($rc -ne 0) {
        Write-Host "AGGIORNAMENTO NON RIUSCITO (nessun file toccato): $out" -ForegroundColor Yellow
        Write-Host 'Cause tipiche: niente rete, modifiche locali (in ufficio non si modifica: regola 8), storia diversa da GitHub.' -ForegroundColor Yellow
        Add-Content -Path $NavLog -Value "$quando AGGIORNA_AVVIO luogo=$Luogo esito=2 $out" -Encoding UTF8
        Pausa; return
    }
    if ($prima -eq $dopo) {
        # gia' allineata: nessuna pausa, si va dritti al menu
        Add-Content -Path $NavLog -Value "$quando AGGIORNA_AVVIO luogo=$Luogo esito=0 gia' aggiornata ($($dopo.Substring(0, 7)))" -Encoding UTF8
        return
    }
    $cambiati = @(& git -C $Radice diff --name-only $prima $dopo)
    Write-Host ("AGGIORNATA da GitHub: {0} -> {1}, {2} file cambiati" -f $prima.Substring(0, 7), $dopo.Substring(0, 7), $cambiati.Count) -ForegroundColor Green
    if (@($cambiati | Where-Object { $_ -match '^BAT/(NAVIGATORE|LUOGO_LOG)\.ps1$' }).Count -gt 0) {
        # lo script in esecuzione e' quello vecchio: la versione nuova parte solo al prossimo avvio
        Write-Host '>>> IL NAVIGATORE E'' STATO AGGIORNATO: chiudilo (Q) e riaprilo per usare la versione nuova' -ForegroundColor Yellow
    }
    Add-Content -Path $NavLog -Value "$quando AGGIORNA_AVVIO luogo=$Luogo esito=0 $($prima.Substring(0, 7))->$($dopo.Substring(0, 7)) file=$($cambiati.Count)" -Encoding UTF8
    Pausa
}
Aggiorna-DaGitHub

# ---------------------------------------------------------------- pull giornaliero di egui_custom (decisione dell'utente 2026-12-19)
# egui_custom (..\RUST_GIACOMO\egui_custom) non si modifica MAI: si puo' solo fare pull (CLAUDE.md, regola d'oro 14).
# Una volta al giorno, in ogni luogo, al primo avvio del navigatore: git pull --ff-only. Il giorno dell'ultimo pull riuscito
# sta in LOG\EGUI_CUSTOM_PULL.txt. Se la libreria ha modifiche locali non scarica niente e avvisa: sono vietate.
function Aggiorna-EguiCustom {
    if ($Simula) { return }
    $egui = Join-Path (Split-Path -Parent $Radice) 'RUST_GIACOMO\egui_custom'
    if (-not (Test-Path -LiteralPath (Join-Path $egui '.git'))) { return }
    $segno = Join-Path $Radice 'LOG\EGUI_CUSTOM_PULL.txt'
    $oggi = Get-Date -Format 'yyyy-MM-dd'
    if ((Test-Path -LiteralPath $segno) -and ((Get-Content -LiteralPath $segno -TotalCount 1) -eq $oggi)) { return }   # gia' fatto oggi
    $quando = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    $modifiche = @(& git -C $egui status --porcelain --untracked-files=no 2>$null)
    if ($modifiche.Count -gt 0) {
        Write-Host ("egui_custom HA {0} FILE MODIFICATI: e' vietato (CLAUDE.md, regola d'oro 14). Pull non fatto: riportarli com'erano." -f $modifiche.Count) -ForegroundColor Red
        Add-Content -Path $NavLog -Value "$quando PULL_EGUI_CUSTOM esito=2 file modificati=$($modifiche.Count), pull non fatto" -Encoding UTF8
        Pausa; return
    }
    $env:GIT_TERMINAL_PROMPT = '0'
    Write-Host 'Pull giornaliero di egui_custom (git pull --ff-only)...' -ForegroundColor Cyan
    $prima = ((& git -C $egui rev-parse HEAD 2>$null) | Select-Object -First 1)
    $out = (& git -C $egui pull --ff-only 2>&1) -join ' '
    $rc = $LASTEXITCODE
    $dopo = ((& git -C $egui rev-parse HEAD 2>$null) | Select-Object -First 1)
    if ($rc -ne 0) {
        Write-Host "PULL DI egui_custom NON RIUSCITO (nessun file toccato): $out" -ForegroundColor Yellow
        Add-Content -Path $NavLog -Value "$quando PULL_EGUI_CUSTOM esito=2 $out" -Encoding UTF8
        Pausa; return
    }
    Set-Content -LiteralPath $segno -Value $oggi -Encoding ASCII
    if ($prima -eq $dopo) {
        Add-Content -Path $NavLog -Value "$quando PULL_EGUI_CUSTOM esito=0 gia' aggiornata ($($dopo.Substring(0, 7)))" -Encoding UTF8
        return
    }
    Write-Host ("egui_custom AGGIORNATA: {0} -> {1}. Prima di usarla: collaudo (C 1); se l'app non compila si corregge l'app, mai la libreria." -f $prima.Substring(0, 7), $dopo.Substring(0, 7)) -ForegroundColor Green
    Add-Content -Path $NavLog -Value "$quando PULL_EGUI_CUSTOM esito=0 $($prima.Substring(0, 7))->$($dopo.Substring(0, 7))" -Encoding UTF8
    Pausa
}
Aggiorna-EguiCustom

# ---------------------------------------------------------------- ciclo principale
$pila = New-Object System.Collections.Generic.List[string]
$pila.Add($Radice)
$macro = ''          # lettera del menu principale aperto ('' = nessuno)
function Vista { if ($macro) { return Voci-Macro $macro } elseif ($pila.Count -eq 1) { return Voci-Radice } else { return Voci-Nodo $pila[$pila.Count - 1] } }
$voci = Vista
$sel = Prossimo $voci -1 1
$chiudi = $false
while (-not $chiudi) {
    Mostra $pila $voci $sel $true
    $k = Leggi-Tasto
    $livello = $pila.Count - 1
    $apri = $false; $diretta = $null; $cambia = $false
    if ($k.Nome -eq 'Fine') { break }
    elseif ($k.Nome -eq 'Up') { $sel = Prossimo $voci $sel -1 }
    elseif ($k.Nome -eq 'Down') { $sel = Prossimo $voci $sel 1 }
    elseif (($k.Nome -eq 'Left' -or $k.Nome -eq 'Right') -and $script:due) {
        $dst = if ($k.Nome -eq 'Right') { $sel + $script:meta } else { $sel - $script:meta }
        if ($dst -ge 0 -and $dst -lt $voci.Count) { if ($voci[$dst].Tipo -eq 'sep') { $dst = Prossimo $voci $dst 1 }; $sel = $dst }
    }
    elseif ($k.Nome -eq 'Home' -or ($k.Char -eq '0')) {
        if ($macro) { $macro = ''; $cambia = $true }
        elseif ($livello -eq 0) { $chiudi = $true }
        else { $pila.RemoveRange(1, $pila.Count - 1); $cambia = $true }
    }
    elseif ($k.Nome -eq 'Esc') {
        if ($macro) { $macro = ''; $cambia = $true }
        elseif ($livello -eq 0) { $chiudi = $true }
        else { $pila.RemoveAt($pila.Count - 1); $cambia = $true }
    }
    elseif ($k.Nome -eq 'Enter') { $apri = $true }
    elseif ($k.Char -ieq 'q') { $chiudi = $true }
    elseif ($k.Char -ne '') { $diretta = $voci | Where-Object { $_.Chiave -and $_.Chiave -ieq $k.Char } | Select-Object -First 1 }
    $voce = $null
    if ($apri) { $voce = $voci[$sel] } elseif ($diretta) { $voce = $diretta }
    if ($voce) {
        if ($voce.Tipo -eq 'macro') { $macro = $voce.Chiave; $cambia = $true }
        elseif ($voce.Tipo -eq 'torna') { $macro = ''; $cambia = $true }
        elseif ($voce.Tipo -eq 'esci') { $chiudi = $true }
        elseif ($voce.Tipo -eq 'aiuto') { $l = Menu-Aiuto $voci; if ($l -ge 0) { $sel = $l } }
        elseif ($voce.Tipo -eq 'livelli') { $pila.Add($Radice); $cambia = $true }
        elseif ($voce.Tipo -eq 'cartella') { $pila.Add($voce.Path); $cambia = $true }
        elseif ($voce.Tipo -eq 'azione') {
            Pulisci
            Write-Host ("ESEGUO: " + $voce.Testo) -ForegroundColor Cyan
            if ($Simula -and -not $voce.Sim) { Write-Host '(simulato: la voce non viene eseguita)' -ForegroundColor DarkGray; Naviga-Log $voce.Testo 'simulato' }
            else {
                $rc = 2
                try { $out = & $voce.Blocco $voce; $rc = $LASTEXITCODE; if ($out -is [int]) { $rc = $out } elseif ($out -is [array] -and $out.Count -gt 0 -and $out[-1] -is [int]) { $rc = $out[-1] } elseif ($null -eq $rc) { $rc = 0 } }
                catch { Write-Host ("ERRORE: " + $_.Exception.Message) -ForegroundColor Red }
                Naviga-Log $voce.Testo $rc
                Pausa
            }
        }
    }
    if ($cambia) { $voci = Vista; $sel = Prossimo $voci -1 1 }
}
Pulisci
Write-Host 'Navigatore chiuso.'
exit 0
