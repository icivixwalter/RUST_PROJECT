<#
 NAVIGATORE.ps1 - navigatore di RUST_PROJECT (menu a frecce).
 Uso:  NAVIGATORE_RUST.bat nella cartella madre (unico ingresso; oppure powershell -File BAT\NAVIGATORE.ps1)
 Tasti:  Su/Giu scelgono, Invio apre o esegue, ESC sale di un livello, 0 o Home torna al generale,
         numeri e lettere accanto alle voci le eseguono subito, Q esce.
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
$descTop = @{ '01_MASTER_PLAN'='master plan HTML'; '02_BASE'='librerie comuni'; '03_CODICI'='catalogo dei codici'; '96_LIB'='librerie di servizio'
    '97_REGOLE'='regole in dettaglio'; '99_MASTER'='master finale di consegna'; 'BAT'='bat e script di servizio'; 'LOG'='log dei bat'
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
function Scegli-Lista($titolo, [string[]]$opz) {
    # scelta con le frecce: Su/Giu, Invio sceglie, ESC o Q annulla. Ritorna l'indice scelto oppure -1.
    # Una riga che comincia con [X] (una lettera) si sceglie anche premendo X: per esempio [T] = tutti.
    $cur = 0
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
    $passi = @(@('cargo fmt --all --check', 'fmt'), @('cargo clippy --workspace -- -D warnings', 'clippy'), @('cargo test --workspace', 'test'))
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
    # Avvia il master in un profilo, compilando prima solo le modifiche (cargo e' incrementale: senza modifiche finisce in pochi secondi).
    #   debug   = per controllare gli errori: compila le ultime modifiche, apre il master con la finestra dei log
    #   release = versione definitiva: se ci sono modifiche non ancora compilate in release le compila, poi apre il master
    $rel = ($profilo -eq 'release')
    $dir = Join-Path $Radice 'LOG\COMPILA'; New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $log = Join-Path $dir ('CMP_{0}_{1}_LOG.txt' -f $profilo, (Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'))
    $cmd = if ($rel) { 'cargo build --workspace --release' } else { 'cargo build --workspace' }
    Write-Host ("STATO  [COMPILA]  $profilo`: controllo le modifiche e compilo solo se serve ($cmd) ...") -ForegroundColor Cyan
    $esito = Esegui-Cargo $cmd
    $rc = $esito.Codice; $out = $esito.Testo
    Add-Content -Path $log -Value ("=== $cmd (codice $rc) ===`r`n" + $out) -Encoding UTF8
    if ($rc -ne 0) { Write-Host '  ERRORE di compilazione: il master NON si avvia (si aprirebbe la versione vecchia)' -ForegroundColor Red; ($out -split "`n" | Select-Object -Last 12) | ForEach-Object { Write-Host "    $_" }; Write-Host "log: $log"; return 2 }
    $compilati = @($out -split "`r?`n" | Where-Object { $_ -match '^\s*Compiling ' }).Count
    if ($compilati -eq 0) { Write-Host "  OK     nessuna modifica dall'ultima compilazione in $profilo" -ForegroundColor Green }
    else { Write-Host "  OK     compilate le ultime modifiche in $profilo ($compilati crate)" -ForegroundColor Green }
    $master = Join-Path $Radice "98_TARGET\$profilo\master.exe"
    if (Test-Path $master) {
        Write-Host ("  Avvio master ($profilo, compilato il {0:dd/MM/yyyy HH:mm}): $master" -f (Get-Item $master).LastWriteTime) -ForegroundColor Cyan
        Start-Process $master
    } else { Write-Host "  master.exe non trovato in 98_TARGET\$profilo" -ForegroundColor Yellow }
    Write-Host "log: $log"
    return 0
}
function Az-ScannerMdb {
    $mdb = (Read-Host 'Percorso del .mdb da scansionare (vuoto = annulla)').Trim().Trim('"')
    if ($mdb -eq '') { return 1 }
    return (Esegui-Script 'SCANNER_MDB.ps1' @('-Mdb', $mdb))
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
    $html = Join-Path $Radice '01_MASTER_PLAN\MASTER_PLAN.html'
    if (-not $rigenera -and (Test-Path $html)) {
        # aggiornamento automatico: rigenera se un .md, il catalogo o il generatore sono piu recenti dell'HTML
        $orahtml = (Get-Item $html).LastWriteTime
        $fonti = @(Get-Item (Join-Path $Radice '03_CODICI\CODICI.csv'), (Join-Path $Radice '01_MASTER_PLAN\genera_master_plan.py'), (Join-Path $Radice '01_MASTER_PLAN\master_plan_modello.html'), (Join-Path $Radice '01_MASTER_PLAN\parole_chiave.csv') -ErrorAction SilentlyContinue)
        $fonti += Get-ChildItem -LiteralPath (Join-Path $Radice 'BAT') -File -Include *.ps1, *.bat -ErrorAction SilentlyContinue   # la pagina NAVIGATORE nasce da questi
        $fonti += Get-ChildItem -LiteralPath $Radice -File -Include *.md -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne 'README_APPUNTI_PERSONALI.md' }
        foreach ($d in Get-ChildItem -LiteralPath $Radice -Directory | Where-Object { $_.Name -match '^\d\d_' -and $_.Name -ne '98_TARGET' }) {
            $fonti += Get-ChildItem -LiteralPath $d.FullName -Recurse -File -Include *.md -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notmatch '\\(src|target|TEMPLATE_MICRO)\\' }
        }
        $nuovi = @($fonti | Where-Object { $_.LastWriteTime -gt $orahtml } | Sort-Object LastWriteTime -Descending)
        if ($nuovi.Count -gt 0) {
            Write-Host ('>>> MASTER PLAN DA AGGIORNARE: {0} file piu recenti dell''HTML (ultimo: {1}). Lo rigenero ora.' -f $nuovi.Count, $nuovi[0].FullName.Substring($Radice.Length + 1)) -ForegroundColor Yellow
            $rigenera = $true
        }
    }
    if ($rigenera -or -not (Test-Path $html)) {
        Write-Host 'Genero il master plan (Python)...' -ForegroundColor Cyan
        & python (Join-Path $Radice '01_MASTER_PLAN\genera_master_plan.py') | Out-Host
        if ($LASTEXITCODE -ne 0) { return $LASTEXITCODE }
    }
    $url = 'file:///' + ($html -replace '\\', '/')
    if ($id) { $url += '#' + $id }
    Start-Process $url
    return 0
}
function Az-MasterLivello {
    # master plan di un solo livello: <cartella>\MASTER_PLAN_<cartella>.html (generato insieme al generale)
    $elenco = @(Get-ChildItem -LiteralPath $Radice -Directory | Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName ('MASTER_PLAN_' + $_.Name + '.html')) } | ForEach-Object { $_.Name })
    if ($elenco.Count -eq 0) { Write-Host 'Nessun master plan di livello trovato: rigenerare il master plan (voce 2).' -ForegroundColor Yellow; return 1 }
    $i = Scegli-Lista 'MASTER PLAN DI UN LIVELLO: scegli il livello' $elenco
    if ($i -lt 0) { return 1 }
    $n = $elenco[$i]
    $f = Join-Path $Radice "$n\MASTER_PLAN_$n.html"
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
    $cart = @($cat.Keys) + @('01_MASTER_PLAN', '03_CODICI', '99_MASTER', '95_HASH')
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
    # Verifica: il luogo e' quello del PC (scelto all'avvio); si chiede solo se non e' noto o se si e' a casa
    if ($azione -eq 'Verifica' -and $Luogo -and $Luogo -ne 'CASA') { $luogo = $Luogo }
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
    # database Access dei micro (cartelle MDB): salvataggio separato, solo quando si sceglie (97_REGOLE\ACCESS.md)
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
    $v.Add((Voce 'M' 'AVVIO MASTER PLAN: lo aggiorna se serve e lo apre nel browser' { Az-MasterPlan '' $false }))
    $v.Add((Voce 'Z' 'RICOSTRUZIONE DA GITHUB: crea o completa C:\CASA\RUST_PROJECT_NUOVA (la copia in uso non si tocca); chiede SI' { Az-Ricostruisci }))
    $v.Add((Sep 'MENU (lettera o frecce + Invio)'))
    $v.Add((Macro 'P' 'MASTER PLAN: altre voci, rigenerazione forzata, specifiche del navigatore'))
    $v.Add((Macro 'R' 'RUST: avvia il master in DEBUG (controllo errori) o in RELEASE (versione definitiva)'))
    $v.Add((Macro 'C' 'COLLAUDO E CONTROLLI: fmt, clippy, test e controllo livelli'))
    $v.Add((Macro 'K' 'CATALOGO E MICRO: catalogo dei codici, raccordi, nuovo micro'))
    $v.Add((Macro 'S' 'SALVATAGGI: salva cartelle, apri SALVATAGGI'))
    $v.Add((Macro 'G' 'CLAUDE E AMBIENTE: Claude, profili, log, finestra ATTIVITA'))
    $v.Add((Macro 'H' 'GIT: SALVA = commit + push di un progetto (con i suoi micro) o T = tutti, pull, report, GitHub'))
    $v.Add((Macro 'T' 'SUBLIME TEXT: riordina gli appunti personali (sezione IDEE), apri in Sublime'))
    $v.Add(([pscustomobject]@{ Tipo = 'livelli'; Chiave = 'L'; Testo = 'LIVELLI E CARTELLE: naviga 01, 02, 03... e i loro micro'; Path = ''; Blocco = $null }))
    $v.Add((Sep 'USCITA'))
    $v.Add(([pscustomobject]@{ Tipo = 'esci'; Chiave = 'Q'; Testo = 'ESCI dal navigatore'; Path = ''; Blocco = $null }))
    return $v
}
# Sottomenu di un menu principale. Ogni menu finisce con la voce 0 ESCI (torna al menu principale; vale anche ESC).
function Voci-Macro($chiave) {
    $v = New-Object System.Collections.Generic.List[object]
    switch ($chiave) {
        'P' {
            $v.Add((Sep 'MASTER PLAN'))
            $v.Add((Voce '1' 'Avvia il master plan: lo aggiorna se serve e lo apre nel browser' { Az-MasterPlan '' $false }))
            $v.Add((Voce '2' 'Rigenera il master plan (forzato, dopo modifiche a TODO, DONE, regole, catalogo) e aprilo' { Az-MasterPlan '' $true }))
            $v.Add((Voce '3' 'Apri la pagina NAVIGATORE (specifiche dei menu)' { Az-MasterPlan '_s_navigatore' $false }))
            $v.Add((Voce '4' 'Apri TODO generale (attivita da fare)' { Az-MasterPlan '_s_todo' $false }))
            $v.Add((Voce '5' 'Apri DONE generale (cosa e fatto)' { Az-MasterPlan '_s_done' $false }))
            $v.Add((Voce '6' 'Apri CLAUDE: regole di programmazione e tabella dei menu' { Az-MasterPlan '_s_claude' $false }))
            $v.Add((Voce '7' 'Apri il PIANO di progetto e le decisioni' { Az-MasterPlan '_s_piano' $false }))
            $v.Add((Voce '8' 'Apri il CATALOGO CODICI (tutti i progetti e i micro)' { Az-MasterPlan '_s_catalogo' $false }))
            $v.Add((Voce '9' 'Apri il master plan di UN livello (04_CASA, 05_COND, ...): chiede il livello' { Az-MasterLivello }))
        }
        'C' {
            $v.Add((Sep 'COLLAUDO E CONTROLLI'))
            $v.Add((Voce '1' 'Collaudo: fmt, clippy, test' { Az-Collaudo }))
            $v.Add((Voce '2' 'Controlla i livelli: catalogo contro cartelle su disco' { Esegui-Script 'CONTROLLA_LIVELLI.ps1' @() }))
        }
        'R' {
            $v.Add((Sep 'RUST: AVVIO DEL MASTER (compila solo se serve)'))
            $v.Add((Voce '1' 'MASTER DEBUG: per controllare gli errori. Compila le ultime modifiche e avvia il master (con la finestra dei log)' { Az-Compila 'debug' }))
            $v.Add((Voce '2' 'MASTER RELEASE: versione definitiva. Se ci sono modifiche le compila in release, poi avvia il master' { Az-Compila 'release' }))
        }
        'K' {
            $v.Add((Sep 'CATALOGO E MICRO'))
            $v.Add((Voce '1' 'Controlla il catalogo dei codici' { Esegui-Script 'GENERA_RACCORDI.ps1' @('-SoloControlli') }))
            $v.Add((Voce '2' 'Genera i raccordi CODICI_<COD>.MD' { if (Chiedi-SI 'Scrivo i raccordi nelle cartelle dei micro.') { Esegui-Script 'GENERA_RACCORDI.ps1' @() } else { 1 } }))
            $v.Add((Voce '3' 'Ricrea 03_CODICI.mdb dal csv (il vecchio va in SALVATAGGI)' { if (Chiedi-SI 'Ricreo il catalogo .mdb.') { Esegui-Script 'CREA_CATALOGO_MDB.ps1' @('-Ricrea') } else { 1 } }))
            $v.Add((Voce '4' 'Nuovo micro' { Az-NuovoMicro '' '' }))
            $v.Add((Voce '5' 'Scanner Access: inventario e controllo nomi di un .mdb (lavora su una copia)' { Az-ScannerMdb }))
        }
        'S' {
            $v.Add((Sep 'SALVATAGGI'))
            $v.Add(((Voce '1' 'SALVA CARTELLE: menu di salvataggio (T tutti, selezione di piu cartelle, console)' { Menu-Salva }) | Add-Member -NotePropertyName Sim -NotePropertyValue $true -PassThru))
            $v.Add((Voce '2' 'Apri la cartella SALVATAGGI' { Start-Process explorer.exe (Join-Path $Radice 'SALVATAGGI'); 0 }))
        }
        'H' {
            $v.Add((Sep 'GIT: SALVARE IL LAVORO - il commit attiva anche il push (con SI); i micro sono dentro la repository del macro'))
            $v.Add((Voce '1' 'SALVA SU GIT = COMMIT + PUSH (T = collettivo, oppure un progetto: il macro con i suoi micro dentro): messaggio, commit, poi push con SI' { Az-GitRep 'Salva' }))
            $v.Add((Voce '2' 'PULL: di un progetto o T = tutti; solo --ff-only e solo senza commit da inviare' { Az-GitRep 'Pull' }))
            $v.Add((Voce '3' 'STATO in dettaglio: i file modificati di ogni repository (sola lettura)' { Az-GitTutte }))
            $v.Add((Sep 'REPORT: cosa e'' stato salvato (dal piu recente; COLLETTIVO = piu repository insieme)'))
            $v.Add((Voce '4' 'REPORT COMMIT: i salvataggi, collettivi e singoli, con le repository e i codici dei commit' { Esegui-Script 'GIT_REPOSITORY.ps1' @('-Azione', 'ReportCommit', '-Tutte') }))
            $v.Add((Voce '5' 'REPORT PUSH: gli invii a GitHub, collettivi e singoli, con quanti commit per repository' { Esegui-Script 'GIT_REPOSITORY.ps1' @('-Azione', 'ReportPush', '-Tutte') }))
            $v.Add((Sep 'REPOSITORY SU GITHUB (si imposta una volta)'))
            $v.Add((Voce '6' 'Piano delle repository RUST_<NN>_<COD> (una per macro, micro dentro) e controllo dei prerequisiti: sola lettura' { Esegui-Script 'GITHUB_PIANO.ps1' @() }))
            $v.Add((Voce '7' 'Inizializza le repository: git init per cartella e blocco .gitignore dal catalogo (una o T = tutte; nessun commit)' { Az-GitRep 'Inizializza' }))
            $v.Add((Voce 'U' 'UNISCI I MICRO AL MACRO: il .git di un micro (vecchia regola) va in SALVATAGGI\GIT_MICRO_Backup, poi .gitignore del macro (nessun commit)' { Az-GitRep 'Unisci' }))
            $v.Add((Voce '8' 'Collega origin su GitHub (una o T = tutte): dopo aver creato la repository sul sito; chiede l''account' { Az-GitRep 'Remote' }))
            $v.Add((Voce 'B' 'BAT GIT DELLE CARTELLE: rigenera in ogni cartella i GIT_<COD>_*.BAT (si usano da Esplora risorse o, dentro la cartella, con la voce G)' { Esegui-Script 'GENERA_BAT_GIT.ps1' @() }))
            $v.Add((Sep 'HASH'))
            $v.Add((Voce '9' 'HASH: crea il file hash dell''originale (CASA); si crea anche a ogni commit collettivo e a ogni salvataggio collettivo' { Az-Hash 'Genera' }))
            $v.Add((Voce 'A' 'HASH: verifica questa copia contro l''originale (dopo il pull su un altro PC: ufficio, San Giorno)' { Az-Hash 'Verifica' }))
        }
        'T' {
            $v.Add((Sep 'SUBLIME TEXT: README_APPUNTI_PERSONALI.md'))
            $v.Add((Voce '1' 'RIORDINA le idee: rinumera argomenti (##) e idee (###), sposta le idee fuori argomento in DA SMISTARE; il resto del file non cambia' { Az-RiordinaAppunti $false }))
            $v.Add((Voce '2' 'PROVA del riordino: mostra cosa cambierebbe, senza scrivere il file (risultato nel log LOG\APPUNTI)' { Az-RiordinaAppunti $true }))
            $v.Add((Voce '3' 'Apri README_APPUNTI_PERSONALI.md in Sublime Text' { Az-ApriSublime (Join-Path $Radice 'README_APPUNTI_PERSONALI.md') }))
        }
        'G' {
            $v.Add((Sep 'CLAUDE E AMBIENTE'))
            $v.Add((Voce '1' 'Apri Claude in una nuova scheda (RUST_PROJECT)' { Az-Claude $Radice }))
            $v.Add((Voce '2' 'Aggiorna i profili di Windows Terminal' { if (Chiedi-SI 'Aggiorno settings.json di Windows Terminal (con backup).') { Esegui-Script 'AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1' @() } else { 1 } }))
            $v.Add((Voce '3' 'Stato di git della sola radice RUST_PROJECT (tutte le repository: menu H, voce 3)' { Az-Git }))
            $v.Add((Voce '4' 'Apri la cartella dei log' { Start-Process explorer.exe (Join-Path $Radice 'LOG'); 0 }))
            $v.Add((Voce '5' 'ATTIVITA DI CLAUDE: apre a destra la finestra con stato, orologio e ultime attivita (si apre da sola all''avvio di Claude)' { Esegui-Script 'ATTIVITA_CLAUDE.ps1' @('-Apri') }))
        }
    }
    $v.Add((Sep 'USCITA'))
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
        $v.Add((Voce 'C' 'Apri Claude qui (scheda con il profilo del livello)' { Az-Claude $path }))
        $nome = $rel
        if ($rel -match '^\d\d_') { $v.Add((Voce 'S' "Salva questa cartella ($rel)" { Az-Salva $nome })) }
        $mpid = $rel -replace '\\', '/'
        if ($rel -notmatch '^\d\d_') { $mpid = '' }
        $v.Add((Voce 'M' 'Apri la pagina di questa cartella nel master plan' { Az-MasterPlan $mpid $false }))
        if (Get-ChildItem -LiteralPath $path -File -Filter 'GIT_*.BAT' -ErrorAction SilentlyContinue) { $v.Add((Voce 'G' 'GIT di questa cartella: i bat GIT_*.BAT (stato, salva, pull, report, apri o crea su GitHub)' { Az-BatGit $path })) }
        $v.Add((Voce 'E' 'Apri in Esplora risorse' { Start-Process explorer.exe $path; 0 }))
        $v.Add((Voce 'D' 'Mostra TODO_<cartella>.md' { Az-Mostra (Join-Path $path ('TODO_' + (Split-Path $path -Leaf) + '.md')) 40 }))
        if ($cat.ContainsKey($rel)) {
            $riga = $cat[$rel]; $liv = $riga.Livello; $cod = $riga.Codice
            $v.Add((Voce 'R' "Mostra il raccordo CODICI_$cod.MD" { Az-Mostra (Join-Path $path "CODICI_$cod.MD") 60 }))
            if (([int]$liv -ge 4 -and [int]$liv -le 9) -or [int]$liv -eq 96) { $v.Add((Voce 'N' "Nuovo micro dentro $cod" { Az-NuovoMicro $liv $cod })) }
        }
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
    $vis = [Math]::Max(6, $h - 16)
    $inizio = [Math]::Max(0, [Math]::Min($sel - [int]($vis / 2), $voci.Count - $vis))
    $fine = [Math]::Min($voci.Count, $inizio + $vis)
    # menu principale e sottomenu: due colonne se la finestra e' larga (Sinistra/Destra cambiano colonna); il testo intero della voce scelta sta sotto
    $meta = [int][Math]::Ceiling($voci.Count / 2)
    $script:due = (($macro -or $pila.Count -eq 1) -and $w -ge 100 -and $meta -le $vis)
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
    if ($macro) { $f = "$su$giu scegli$lr   Invio esegue   numero: voce diretta   ESC o 0 torna al menu principale   Q esci" }
    elseif ($liv -eq 0) { $f = "$su$giu scegli$lr   Invio apre il menu o esegue   lettera: azione o menu diretti   ESC o Q esce" }
    else { $f = "$su$giu scegli   Invio apri/esegui   ESC su di un livello   0 o Home menu principale   Q esci" }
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
