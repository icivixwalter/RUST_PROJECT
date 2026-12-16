<#
 GIT_REPOSITORY.ps1 - git per le repository separate (una per macro, con dentro i suoi micro, piu' RUST_PROJECT per la radice e i servizi):
 stato, init, remote, commit, push, pull. I micro NON hanno una repository propria (decisione dell'utente, 2026-12-16): stanno nella
 repository del loro macro (RUST_04_CASA contiene 04_AUTO, 04_TARI, ...).
 Regole (97_REGOLE\PROCESSO.md, sezione Git): commit solo su richiesta (chi lancia lo script la fa), PUSH SEMPRE CON "SI" (anche se il navigatore ha
 la conferma spenta), MAI --force, pull solo --ff-only e solo se non c'e' niente da inviare ("prima del pull il push").
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\GIT_REPOSITORY.ps1 -Azione <Stato|Inizializza|Remote|Crea|GitHub|Salva|Commit|Push|Pull|ReportCommit|ReportPush> (-Tutte | -Cartella <cartella>) [opzioni]
   -Tutte        tutte le repository: i macro, i servizi e per ultima RUST_PROJECT (la radice).
   -Cartella     un progetto: la cartella come nel catalogo. Un macro (04_CASA) = la sua repository con tutti i micro dentro;
                 un micro (04_CASA\04_AUTO) = la repository del macro, ma Stato, Commit e ReportCommit solo sulla cartella del micro
                 (push e pull valgono sempre per tutta la repository del macro); RADICE = la sola RUST_PROJECT.
   -Messaggio    messaggio del commit (obbligatorio per Commit; per Salva, se manca si fa solo il push).
   -Proprietario account GitHub (per Remote e Crea): origin = https://github.com/<proprietario>/RUST_<NN>_<COD>.git;
                 se manca si prende dall'origin di RUST_PROJECT (la radice).
   -Chiedi       per Salva lanciato da un bat di cartella: chiede il messaggio del commit se ci sono modifiche (vuoto = solo push).
   -UrlBase      al posto dell'indirizzo di GitHub, per le prove (origin = <UrlBase><nome>.git)
   -SiPush       solo per le prove automatiche: salta la domanda del SI del push. Dal navigatore non si usa mai.
   -Radice       albero da usare al posto di quello del progetto (prove).
 Inizializza: git init -b main in ogni cartella che non ha un .git e scrive nel .gitignore di ogni repository il blocco generato dal catalogo
   (per la radice le cartelle figlie che hanno la loro repository; per i macro i file che non vanno su git: .mdb, ecc.). Non fa commit.
 Unisci: porta i micro dentro la repository del macro. Il .git di un micro (vecchia regola, una repository per micro) non si cancella
   (regola 7): si sposta in SALVATAGGI\GIT_MICRO_Backup\GIT_MICRO_Backup_<data>\<cartella>\, con il .gitignore generato del micro;
   poi si riscrive il blocco del .gitignore del macro. Non fa commit. Finche' un micro ha il suo .git, il commit del macro rifiuta.
 Crea: Inizializza + Remote; per le repository mai inviate apre la pagina di GitHub per crearla vuota (nome gia' scritto).
 GitHub: apre nel browser la pagina GitHub della sola cartella scelta (dall'origin).
 Salva: commit (se c'e' il messaggio) e poi push, che chiede sempre SI: senza SI resta il solo commit locale. E' la voce del navigatore.
 ReportCommit: i commit dal piu' recente, raggruppati: stesso messaggio nello stesso giorno su piu' repository = COLLETTIVO (letti da git log).
 ReportPush: i push dal piu' recente (letti dal reflog del ramo remoto, "update by push"): push a meno di 5 minuti l'uno dall'altro = COLLETTIVO.
   -Quanti = quanti gruppi mostrare (15). Il report resta anche nel log LOG\GIT.
 Commit: git add -A e git commit nelle repository con modifiche; rifiuta se il blocco di ignore manca (si rischierebbe di registrare una repository dentro l'altra).
 Log: LOG\GIT\GIT_<azione>_<data_ora>_LOG.txt e riga in LOG\NAVIGATORE_<LUOGO>_LOG.MD. Uscita: 0 OK, 1 avvisi o nulla da fare, 2 errore.
 Riepilogo di Salva (2026-12-14): LOG\GIT\GIT_<LUOGO>_LOG.MD, riscritto da zero a ogni Salva, una riga per repository con commit e push
   (quelle senza niente da fare in una riga sola), l'esito e in fondo gli avvisi e gli errori; alla fine si apre nel Blocco note (non con -SiPush, le prove).
#>
param(
    [Parameter(Mandatory = $true)][ValidateSet('Stato', 'Inizializza', 'Unisci','Remote', 'Crea', 'GitHub', 'Salva', 'Commit', 'Push', 'Pull', 'ReportCommit', 'ReportPush')][string]$Azione,
    [switch]$Tutte, [string]$Cartella = '', [string]$Messaggio = '', [string]$Proprietario = '', [string]$UrlBase = '',
    [switch]$SiPush, [string]$Radice = '', [string]$Luogo = 'CASA', [int]$Quanti = 15, [switch]$Chiedi
)
$ErrorActionPreference = 'Continue'
if (-not $Radice) { $Radice = Split-Path -Parent $PSScriptRoot }
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\GIT'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "GIT_${Azione}_${Stamp}_LOG.txt"
$NavLog = & (Join-Path $Radice 'BAT\LUOGO_LOG.ps1') -Radice $Radice   # registro del luogo: LOG\NAVIGATORE_<LUOGO>_LOG.MD
$script:Err = 0; $script:Avv = 0
$Inizio = Get-Date
# esito di commit e push per repository (per il riepilogo di Salva) e testo di avvisi ed errori
$script:Esiti = [ordered]@{}
$script:Note = New-Object System.Collections.Generic.List[string]
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }
function Errore($m) { $script:Err++; $script:Note.Add("ERRORE: $m"); Log "ERRORE: $m" }
function Avviso($m) { $script:Avv++; $script:Note.Add("AVVISO: $m"); Log "AVVISO: $m" }
function Esito($nome, $campo, $testo) {
    # segna per il riepilogo cosa e' successo a una repository: campo Commit o Push
    if (-not $script:Esiti.Contains($nome)) { $script:Esiti[$nome] = [ordered]@{ Commit = '-'; Push = '-' } }
    $script:Esiti[$nome][$campo] = $testo
}
function Scrivi-RiepilogoGit($e) {
    # LOG\GIT\GIT_<LUOGO>_LOG.MD: riscritto da zero a ogni Salva (lo storico resta nei log con la data e nel registro); poi si apre
    $luogo = ([IO.Path]::GetFileNameWithoutExtension($NavLog)) -replace '^NAVIGATORE_', '' -replace '_LOG$', ''
    $f = Join-Path $LogDir ('GIT_{0}_LOG.MD' -f $luogo)
    $sep = '=' * 71
    $att = @(); $nulla = @()
    foreach ($k in $script:Esiti.Keys) {
        $v = $script:Esiti[$k]
        if ($v.Commit -in @('-', 'niente') -and $v.Push -in @('-', 'niente')) { $nulla += $k } else { $att += $k }
    }
    $nc = @($script:Esiti.Values | Where-Object { $_.Commit -match '^[0-9a-f]{7,}' }).Count
    $np = @($script:Esiti.Values | Where-Object { $_.Push -eq 'OK' }).Count
    $msg = if ($Messaggio.Trim()) { $Messaggio } else { '(nessuno: niente commit, solo push)' }
    $sel = if ($Tutte) { 'T (tutte le repository)' } else { $Cartella }
    $t = @("# GIT - ultimo SALVA SU GIT ($luogo)", '',
        "Riscritto da zero a ogni SALVA SU GIT. Lo storico resta nei log LOG\GIT\GIT_Salva_*_LOG.txt e in LOG\NAVIGATORE_${luogo}_LOG.MD (97_REGOLE\PROCESSO.md, sezione Git).", '',
        '```text', $sep,
        ('{0}  SALVA SU GIT  PC {1}  selezione: {2}' -f $Inizio.ToString('yyyy MM dd  HH:mm:ss'), $env:COMPUTERNAME, $sel),
        "messaggio: $msg", $sep, '',
        ('{0,-22} {1,-24} {2}' -f 'REPOSITORY', 'COMMIT', 'PUSH'),
        ('{0,-22} {1,-24} {2}' -f '----------', '------', '----'))
    # prima le repository con un commit, un push o un errore, poi quelle saltate
    $conta = { param($k) $v = $script:Esiti[$k]; ($v.Commit -match '^[0-9a-f]{7,}|ERRORE') -or ($v.Push -match '^OK$|ERRORE') }
    $prima = @($att | Where-Object { & $conta $_ }); $dopo = @($att | Where-Object { -not (& $conta $_) })
    foreach ($k in $prima) { $v = $script:Esiti[$k]; $t += '{0,-22} {1,-24} {2}' -f $k, $v.Commit, $v.Push }
    if ($prima.Count -and $dopo.Count) { $t += '' }
    foreach ($k in $dopo) { $v = $script:Esiti[$k]; $t += '{0,-22} {1,-24} {2}' -f $k, $v.Commit, $v.Push }
    if ($nulla.Count) { $t += ''; $t += ('niente da fare ({0}): {1}' -f $nulla.Count, ($nulla -join ', ')) }
    $t += ''; $t += '-' * 71
    $t += ('commit fatti: {0}   push riusciti: {1}   errori: {2}' -f $nc, $np, $script:Err)
    $t += "ESITO: $e"
    $t += $sep; $t += '```'
    if ($script:Note.Count) { $t += ''; $t += '## Avvisi ed errori'; $t += ''; $t += '```text'; $t += $script:Note; $t += '```' }
    Set-Content -Path $f -Value $t -Encoding UTF8
    Log "riepilogo: $f"
    if (-not $SiPush) { Start-Process notepad.exe -ArgumentList ('"' + $f + '"') }
}
function Chiudi() {
    $rc = 0; if ($script:Avv -gt 0) { $rc = 1 }; if ($script:Err -gt 0) { $rc = 2 }
    $e = @('OK', 'OK CON AVVISI O NIENTE DA FARE', 'ERRORE')[$rc]
    Log "RIEPILOGO: errori $($script:Err), avvisi $($script:Avv)"
    Log "ESITO: $e"
    if ($Azione -eq 'Salva') { Scrivi-RiepilogoGit $e }
    Add-Content -Path $NavLog -Value ('{0} GIT_REPOSITORY azione={1} esito={2} log={3}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $Azione, $rc, $Log) -Encoding UTF8
    exit $rc
}
function G($dir, [string[]]$a) {   # git in una cartella: codice di uscita e righe di output (stdout e stderr)
    $o = & git -C $dir @a 2>&1 | ForEach-Object { "$_" }
    return [pscustomobject]@{ Rc = $LASTEXITCODE; Out = @($o) }
}

Log "=============== GIT: $Azione ==============="
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Errore 'git non trovato'; Chiudi }
$csv = Join-Path $Radice '03_CODICI\CODICI.csv'
if (-not (Test-Path $csv)) { Errore "catalogo non trovato: $csv"; Chiudi }
$righe = @(Import-Csv -Path $csv -Delimiter ';' -Encoding UTF8)

# ---------------------------------------------------------------- elenco delle repository (i macro, poi i servizi, RUST_PROJECT per ultima)
# Solo le righe del catalogo senza padre (i macro) hanno una repository: i micro stanno dentro (decisione dell'utente, 2026-12-16).
# Percorso = '' (tutta la repository) oppure la sottocartella di un micro scelto da solo (vedi la selezione).
$elenco = New-Object System.Collections.Generic.List[object]   # non chiamarla $tutte: PowerShell non distingue le maiuscole e -Tutte e' un parametro
foreach ($r in ($righe | Where-Object { [string]::IsNullOrEmpty($_.IdPadre) } | Sort-Object Cartella)) {
    $elenco.Add([pscustomobject]@{ Nome = ('RUST_{0}_{1}' -f $r.Livello, $r.Codice); Rel = $r.Cartella; Dir = (Join-Path $Radice $r.Cartella); Figli = @(); Radice = $false; Percorso = '' })
}
$cima = @($righe | Where-Object { [string]::IsNullOrEmpty($_.IdPadre) } | ForEach-Object { Split-Path $_.Cartella -Leaf })
# repository di servizio fuori dal catalogo (decisione dell'utente): 01_MASTER_PLAN, 03_CODICI, 99_MASTER (master di consegna) e 95_HASH (impronta del progetto).
# Nome = RUST_<cartella>. 95_HASH va per ultima: il suo commit contiene il file hash, che registra i commit delle altre.
$servizio = @('01_MASTER_PLAN', '03_CODICI', '99_MASTER', '95_HASH') | Where-Object { Test-Path -LiteralPath (Join-Path $Radice $_) -PathType Container }
$cima = @($cima) + @($servizio)
$elenco.Add([pscustomobject]@{ Nome = 'RUST_PROJECT'; Rel = ''; Dir = $Radice; Figli = $cima; Radice = $true; Percorso = '' })
foreach ($sv in $servizio) { $elenco.Add([pscustomobject]@{ Nome = ('RUST_' + $sv); Rel = $sv; Dir = (Join-Path $Radice $sv); Figli = @(); Radice = $false; Percorso = '' }) }

# PowerShell 5.1: @($lista) su una List generica da' errore, si usa ToArray()
if ($Tutte) { $selezione = $elenco.ToArray() }
elseif ($Cartella) {
    if ($Cartella -in @('RADICE', '.')) { $selezione = @($elenco.ToArray() | Where-Object { $_.Radice }) }
    else {
        # un progetto = la repository della cartella scelta (un macro comprende i suoi micro)
        $c = $Cartella.TrimEnd('\')
        $selezione = @($elenco.ToArray() | Where-Object { $_.Rel -eq $c })
        if ($selezione.Count -eq 0 -and @($righe | Where-Object { $_.Cartella -eq $c }).Count -gt 0) {
            # un micro scelto da solo: la repository del suo macro, limitata alla cartella del micro (Percorso)
            $mac = @($elenco.ToArray() | Where-Object { -not $_.Radice -and $c -like ($_.Rel + '\*') }) | Select-Object -First 1
            if ($mac) { $copia = $mac.PSObject.Copy(); $copia.Percorso = $c.Substring($mac.Rel.Length + 1); $selezione = @($copia) }
        }
    }
    if ($selezione.Count -eq 0) { Errore "la cartella '$Cartella' non e' nel catalogo (usare la forma del catalogo, per esempio 04_CASA\04_TARI, oppure RADICE)"; Chiudi }
} else { Errore 'indicare -Tutte oppure -Cartella'; Chiudi }
Log ("repository interessate: {0} ({1})" -f $selezione.Count, (($selezione | ForEach-Object { if ($_.Percorso) { "$($_.Nome) solo $($_.Percorso)" } else { $_.Nome } }) -join ', '))
function Spec($rep) { if ($rep.Percorso) { return @('--', $rep.Percorso) } else { return @() } }   # filtro di git sulla cartella del micro
function Git-Annidati($rep) {
    # cartelle dentro un macro o un servizio che hanno ancora un loro .git (i micro della vecchia regola): il macro le registrerebbe come repository annidate
    if ($rep.Radice -or -not (Test-Path -LiteralPath $rep.Dir)) { return @() }
    return @(Get-ChildItem -LiteralPath $rep.Dir -Recurse -Force -Directory -Filter '.git' -ErrorAction SilentlyContinue | Where-Object { $_.Parent.FullName -ne $rep.Dir })
}

$INI = '# >>> REPOSITORY FIGLIE E FILE DI SERVIZIO (generato da BAT\GIT_REPOSITORY.ps1 dal catalogo: non modificare a mano) >>>'
$FIN = '# <<< REPOSITORY FIGLIE E FILE DI SERVIZIO <<<'
function Blocco-Ignore($rep) {
    $r = New-Object System.Collections.Generic.List[string]
    $r.Add($INI)
    foreach ($f in $rep.Figli) { $r.Add('/' + $f + '/') }
    if (-not $rep.Radice) { foreach ($x in 'MDB/', '*.mdb', '*.accdb', '*.ldb', '*.laccdb', '**/MASTER_PLAN*.html', '*.sublime-workspace', 'target/', 'LOG/') { $r.Add($x) } }
    $r.Add($FIN)
    return $r
}
function Scrivi-Ignore($rep) {   # sostituisce (o aggiunge) il blocco generato; il resto del .gitignore resta com'e'
    $f = Join-Path $rep.Dir '.gitignore'
    $righeF = @(); if (Test-Path -LiteralPath $f) { $righeF = @(Get-Content -LiteralPath $f -Encoding UTF8) }
    $nuove = New-Object System.Collections.Generic.List[string]; $dentro = $false
    foreach ($l in $righeF) {
        if ($l -eq $INI) { $dentro = $true; continue }
        if ($l -eq $FIN) { $dentro = $false; continue }
        if (-not $dentro) { $nuove.Add($l) }
    }
    while ($nuove.Count -gt 0 -and $nuove[$nuove.Count - 1] -eq '') { $nuove.RemoveAt($nuove.Count - 1) }
    if ($nuove.Count -gt 0) { $nuove.Add('') }
    foreach ($l in (Blocco-Ignore $rep)) { $nuove.Add($l) }
    [IO.File]::WriteAllLines($f, $nuove, (New-Object System.Text.UTF8Encoding($false)))
}
function Ignore-Ok($rep) {   # ogni cartella figlia deve essere ignorata, altrimenti il padre registrerebbe la repository figlia
    foreach ($f in $rep.Figli) {
        $p = Join-Path $rep.Dir $f
        if (-not (Test-Path -LiteralPath $p)) { continue }
        $c = G $rep.Dir @('check-ignore', '-q', ($f + '/'))
        if ($c.Rc -ne 0) { return "la cartella figlia '$f' non e' nel .gitignore (eseguire prima Inizializza)" }
    }
    $ann = @(Git-Annidati $rep)
    if ($ann.Count) { return ("micro con un loro .git ({0}): eseguire prima Unisci (menu H, voce U)" -f (($ann | ForEach-Object { $_.Parent.FullName.Substring($rep.Dir.Length + 1) }) -join ', ')) }
    return ''
}
function Ha-Git($rep) { Test-Path -LiteralPath (Join-Path $rep.Dir '.git') }

# ---------------------------------------------------------------- commit e push (anche insieme: Salva)
function Fai-Commit {
    if (-not $Messaggio.Trim()) { Errore 'il messaggio del commit e'' obbligatorio (-Messaggio)'; return }
    foreach ($rep in $selezione) {
        if ($rep.Nome -eq 'RUST_95_HASH' -and (Test-Path -LiteralPath (Join-Path $rep.Dir 'HASH_RUST.ps1'))) {
            # il file hash si crea a ogni salvataggio (le altre repository sono gia' state salvate: l'impronta registra i loro commit)
            & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $rep.Dir 'HASH_RUST.ps1') -Azione Genera -Luogo $Luogo -Radice $Radice | ForEach-Object { Log "    hash: $_" }
            if ($LASTEXITCODE -ne 0) { Errore 'RUST_95_HASH: generazione del file hash fallita: commit non fatto'; Esito $rep.Nome 'Commit' 'ERRORE (hash)'; continue }
        }
        if (-not (Ha-Git $rep)) { Avviso "$($rep.Nome): nessuna repository: eseguire prima Inizializza"; Esito $rep.Nome 'Commit' 'nessuna repository'; continue }
        $m = Ignore-Ok $rep; if ($m) { Errore "$($rep.Nome): $m"; Esito $rep.Nome 'Commit' 'ERRORE (.gitignore)'; continue }
        # con un micro scelto da solo (Percorso) stato, add e commit restano nella sua cartella
        $s = G $rep.Dir (@('status', '--porcelain') + (Spec $rep))
        if (@($s.Out | Where-Object { $_ }).Count -eq 0) { Log "$($rep.Nome): niente da commitare"; $script:Avv++; Esito $rep.Nome 'Commit' 'niente'; continue }
        $a = G $rep.Dir (@('add', '-A') + (Spec $rep))
        if ($a.Rc -ne 0) { Errore "$($rep.Nome): git add fallito: $($a.Out -join ' ')"; Esito $rep.Nome 'Commit' 'ERRORE (add)'; continue }
        $c = G $rep.Dir (@('commit', '-m', $Messaggio) + (Spec $rep))
        $n = @($s.Out | Where-Object { $_ }).Count
        if ($c.Rc -eq 0) { $h = (G $rep.Dir @('rev-parse', '--short', 'HEAD')).Out[0]; Log "$($rep.Nome): commit $h  ($n voci)"; Esito $rep.Nome 'Commit' ("$h ($n file)") }
        else { Errore "$($rep.Nome): commit fallito: $($c.Out -join ' | ')"; Esito $rep.Nome 'Commit' 'ERRORE' }
    }
}
function Fai-Push {   # mai --force; chiede sempre SI (salvo -SiPush nelle prove)
    $da = @(); $mancanti = @(); $pr = $null
    $env:GIT_TERMINAL_PROMPT = '0'   # nessuna richiesta di password a meta' controllo
    foreach ($rep in $selezione) {
        if (-not (Ha-Git $rep)) { Avviso "$($rep.Nome): nessuna repository: saltata"; Esito $rep.Nome 'Push' 'saltata (nessuna repository)'; continue }
        $o = G $rep.Dir @('remote', 'get-url', 'origin')
        if ($o.Rc -ne 0) {
            # micro o macro non ancora collegato: l'origin si collega da solo, con l'account di RUST_PROJECT (decisione dell'utente, 2026-12-13)
            if ($null -eq $pr) { $pr = Proprietario-Radice }
            $url = if ($UrlBase) { ($UrlBase.TrimEnd('/', '\') + '/' + $rep.Nome + '.git') } elseif ($pr) { 'https://github.com/{0}/{1}.git' -f $pr, $rep.Nome } else { '' }
            if (-not $url) { Avviso "$($rep.Nome): nessun origin e account GitHub non trovato: saltata"; Esito $rep.Nome 'Push' 'saltata (senza origin)'; continue }
            $a = G $rep.Dir @('remote', 'add', 'origin', $url)
            if ($a.Rc -ne 0) { Errore "$($rep.Nome): origin non collegato: $($a.Out -join ' ')"; Esito $rep.Nome 'Push' 'ERRORE (origin)'; continue }
            Log "$($rep.Nome): origin collegato da solo = $url"
            $o = G $rep.Dir @('remote', 'get-url', 'origin')
        }
        if ($o.Out[0] -notmatch ('[/\\:]' + [regex]::Escape($rep.Nome) + '(\.git)?/?$')) { Errore "$($rep.Nome): origin e' $($o.Out[0]) e non una repository $($rep.Nome): push rifiutato (si rischia di inviare nella repository sbagliata; correggere origin a mano)"; Esito $rep.Nome 'Push' 'ERRORE (origin sbagliato)'; continue }
        $h = G $rep.Dir @('rev-parse', '--verify', '-q', 'HEAD')
        if ($h.Rc -ne 0) { Avviso "$($rep.Nome): nessun commit: saltata"; Esito $rep.Nome 'Push' 'saltata (nessun commit)'; continue }
        $up = G $rep.Dir @('rev-parse', '--abbrev-ref', '--symbolic-full-name', '@{u}')
        $avanti = if ($up.Rc -eq 0) { [int](G $rep.Dir @('rev-list', '--count', '@{u}..HEAD')).Out[0] } else { [int](G $rep.Dir @('rev-list', '--count', 'HEAD')).Out[0] }
        if ($avanti -eq 0) { Log "$($rep.Nome): niente da inviare"; Esito $rep.Nome 'Push' 'niente'; continue }
        if ($up.Rc -ne 0) {
            # primo invio: la repository deve esistere su GitHub (questo script non la crea)
            $ls = G $rep.Dir @('ls-remote', 'origin')
            if ($ls.Rc -ne 0) { $mancanti += $rep; Esito $rep.Nome 'Push' 'saltata (da creare su GitHub)'; continue }
        }
        $da += [pscustomobject]@{ Rep = $rep; Avanti = $avanti; Nuovo = ($up.Rc -ne 0) }
    }
    if ($mancanti.Count -gt 0) {
        # le repository da creare su GitHub: si elencano, il push delle altre continua
        Avviso "$($mancanti.Count) repository con commit ma ancora da creare su GitHub (vuote, senza README): saltate nel push"
        foreach ($m in $mancanti) { Log ("    {0,-16} bat: {1}\GIT_{2}_7_CREA_GITHUB.BAT" -f $m.Nome, $m.Rel, (Split-Path $m.Rel -Leaf).Substring(3)) }
        Log '    dopo averle create: di nuovo SALVA (anche senza modifiche invia i commit che aspettano)'
    }
    if ($da.Count -eq 0) { Log 'niente da inviare'; $script:Avv++; return }
    Log 'da inviare:'
    foreach ($d in $da) { Log ("    {0,-16} {1} commit{2}  ->  {3}" -f $d.Rep.Nome, $d.Avanti, $(if ($d.Nuovo) { ' (prima volta)' } else { '' }), (G $d.Rep.Dir @('remote', 'get-url', 'origin')).Out[0]) }
    if (-not $SiPush) {
        $r = Read-Host "PUSH di $($da.Count) repository: scrivi SI per procedere (altro = annulla)"
        if ($r -cne 'SI') {
            Log 'push non fatto (senza SI): i commit restano locali, si inviano alla prossima volta'; $script:Avv++
            foreach ($d in $da) { Esito $d.Rep.Nome 'Push' 'non fatto (senza SI)' }
            return
        }
    }
    foreach ($d in $da) {
        $p = G $d.Rep.Dir @('push', '-u', 'origin', 'HEAD')   # mai --force
        if ($p.Rc -eq 0) { Log "$($d.Rep.Nome): push OK"; Esito $d.Rep.Nome 'Push' 'OK' } else { Errore "$($d.Rep.Nome): push fallito: $($p.Out -join ' | ')"; Esito $d.Rep.Nome 'Push' 'ERRORE' }
    }
}

function Proprietario-Radice {
    # account GitHub preso dall'origin di RUST_PROJECT (https://github.com/<account>/RUST_PROJECT.git): niente indirizzi scritti a mano
    $o = G $Radice @('remote', 'get-url', 'origin')
    if ($o.Rc -eq 0 -and $o.Out[0] -match 'github\.com[/:]([^/]+)/') { return $Matches[1] }
    return ''
}
function Pagina-GitHub($rep) {
    # indirizzo web della repository, dall'origin (https o ssh)
    $o = G $rep.Dir @('remote', 'get-url', 'origin')
    if ($o.Rc -ne 0) { return '' }
    if ($o.Out[0] -match 'github\.com[/:](.+?)(\.git)?/?$') { return 'https://github.com/' + $Matches[1] }
    return ''
}
# ---------------------------------------------------------------- report dei commit e dei push (sola lettura, dati presi da git)
function Scrivi-Gruppo($titolo, $righe) {
    # un gruppo del report: titolo e poi le repository, una per riga
    Log ''
    Log $titolo
    foreach ($r in $righe) { Log "      $r" }
}
function Fai-ReportCommit {
    # tutti i commit delle repository scelte; stesso messaggio nello stesso giorno = un salvataggio (collettivo se tocca piu' repository)
    $ev = @()
    foreach ($rep in $selezione) {
        if (-not (Ha-Git $rep)) { continue }
        $l = G $rep.Dir (@('log', '-n', '200', '--date=format:%Y-%m-%d %H:%M:%S', '--format=%ad|%h|%s') + (Spec $rep))
        if ($l.Rc -ne 0) { continue }   # repository senza commit
        foreach ($r in $l.Out) { $p = $r -split '\|', 3; if ($p.Count -eq 3) { $ev += [pscustomobject]@{ Ora = $p[0]; Hash = $p[1]; Msg = ($p[2] -replace [char]0xFEFF, ''); Rep = $rep.Nome } } }
    }
    if ($ev.Count -eq 0) { Log 'nessun commit'; $script:Avv++; return }
    $gruppi = @($ev | Group-Object { $_.Ora.Substring(0, 10) + '|' + $_.Msg } | Sort-Object { ($_.Group | Sort-Object Ora | Select-Object -First 1).Ora } -Descending)
    Log "REPORT DEI COMMIT: $($gruppi.Count) salvataggi, i $([Math]::Min($Quanti, $gruppi.Count)) piu' recenti (COLLETTIVO = stesso messaggio su piu' repository)"
    foreach ($g in ($gruppi | Select-Object -First $Quanti)) {
        $el = @($g.Group | Sort-Object Ora)
        $tipo = if ($el.Count -gt 1) { "COLLETTIVO  $($el.Count) repository" } else { "SINGOLO     $($el[0].Rep)" }
        Scrivi-Gruppo ('{0}  {1}  "{2}"' -f $el[0].Ora.Substring(0, 16), $tipo, $el[0].Msg) @($el | ForEach-Object { '{0,-20} {1}' -f $_.Rep, $_.Hash })
    }
}
function Fai-ReportPush {
    # i push registrati da git nel reflog del ramo remoto ("update by push"), con quanti commit ha inviato ciascuno
    $ev = @()
    foreach ($rep in $selezione) {
        if (-not (Ha-Git $rep)) { continue }
        $up = G $rep.Dir @('rev-parse', '--abbrev-ref', '--symbolic-full-name', '@{u}')
        if ($up.Rc -ne 0) { continue }   # mai inviata
        $rf = G $rep.Dir @('reflog', 'show', '--date=format:%Y-%m-%d %H:%M:%S', '--format=%H|%gd|%gs', ('refs/remotes/' + $up.Out[0]))
        $voci = @($rf.Out | Where-Object { $_ -match '^[0-9a-f]{40}\|' })
        for ($i = 0; $i -lt $voci.Count; $i++) {
            $p = $voci[$i] -split '\|', 3
            if ($p[2] -notmatch 'push') { continue }
            if ($p[1] -notmatch '@\{(.+)\}$') { continue }
            $ora = [datetime]::ParseExact($Matches[1], 'yyyy-MM-dd HH:mm:ss', $null)
            # commit inviati: dal push precedente (voce dopo nel reflog) a questo
            $da = if ($i + 1 -lt $voci.Count) { ($voci[$i + 1] -split '\|')[0] + '..' + $p[0] } else { $p[0] }
            $n = (G $rep.Dir @('rev-list', '--count', $da)).Out[0]
            $m = ((G $rep.Dir @('log', '-1', '--format=%h %s', $p[0])).Out[0]) -replace [char]0xFEFF, ''
            $ev += [pscustomobject]@{ Ora = $ora; Rep = $rep.Nome; N = $n; Ultimo = $m }
        }
    }
    if ($ev.Count -eq 0) { Log 'nessun push registrato'; $script:Avv++; return }
    # push vicini nel tempo (meno di 5 minuti l'uno dall'altro) = un solo push collettivo
    $gruppi = New-Object System.Collections.Generic.List[object]; $cur = $null; $prec = $null
    foreach ($e in ($ev | Sort-Object Ora)) {
        if ($null -eq $prec -or ($e.Ora - $prec).TotalMinutes -gt 5) { $cur = New-Object System.Collections.Generic.List[object]; $gruppi.Add($cur) }
        $cur.Add($e); $prec = $e.Ora
    }
    $gruppi.Reverse()
    Log "REPORT DEI PUSH: $($gruppi.Count) invii a GitHub, i $([Math]::Min($Quanti, $gruppi.Count)) piu' recenti (COLLETTIVO = piu' repository insieme)"
    foreach ($g in $gruppi.GetRange(0, [Math]::Min($Quanti, $gruppi.Count))) {
        $el = $g.ToArray()   # PowerShell 5.1: @() su una List generica da' errore
        $tipo = if ($el.Count -gt 1) { "COLLETTIVO  $($el.Count) repository" } else { "SINGOLO     $($el[0].Rep)" }
        Scrivi-Gruppo ('{0}  {1}' -f $el[0].Ora.ToString('yyyy-MM-dd HH:mm'), $tipo) @($el | ForEach-Object { '{0,-20} {1,3} commit   ultimo: {2}' -f $_.Rep, $_.N, $_.Ultimo })
    }
}

# ---------------------------------------------------------------- azioni
switch ($Azione) {
    'Stato' {
        foreach ($rep in $selezione) {
            if (-not (Ha-Git $rep)) { Log ("--- {0,-16} nessuna repository (.git) in {1}" -f $rep.Nome, $(if ($rep.Rel) { $rep.Rel } else { '.' })); continue }
            $s = G $rep.Dir (@('status', '--short', '--branch') + (Spec $rep))
            Log ("--- {0,-16} {1}{2}" -f $rep.Nome, $(if ($rep.Rel) { $rep.Rel } else { '.' }), $(if ($rep.Percorso) { " (solo $($rep.Percorso))" } else { '' }))
            foreach ($l in $s.Out) { Log "    $l" }
            $m = Ignore-Ok $rep; if ($m) { Avviso "$($rep.Nome): $m" }
        }
    }
    'Inizializza' {
        foreach ($rep in $selezione) {
            if (-not (Test-Path -LiteralPath $rep.Dir -PathType Container)) { Avviso "$($rep.Nome): cartella $($rep.Rel) non esiste (micro solo proposto): saltata"; continue }
            if (-not (Ha-Git $rep)) {
                $i = G $rep.Dir @('init', '-b', 'main')
                if ($i.Rc -ne 0) { Errore "$($rep.Nome): git init fallito: $($i.Out -join ' ')"; continue }
                Log "$($rep.Nome): repository creata (git init, ramo main)"
            } else { Log "$($rep.Nome): repository gia' presente" }
            Scrivi-Ignore $rep
            Log "$($rep.Nome): .gitignore aggiornato (cartelle figlie ignorate: $(if ($rep.Figli.Count) { $rep.Figli -join ', ' } else { 'nessuna' }))"
        }
        Log 'nessun commit fatto: il primo commit si lancia con Commit.'
    }
    'Unisci' {
        # i micro entrano nella repository del macro: il loro .git va in SALVATAGGI (mai cancellato, regola 7), poi il blocco .gitignore del macro
        $arch = Join-Path $Radice ('SALVATAGGI\GIT_MICRO_Backup\GIT_MICRO_Backup_' + (Get-Date -Format 'yyyy_MM_dd'))
        foreach ($rep in $selezione) {
            if ($rep.Radice -or -not (Ha-Git $rep)) { continue }
            foreach ($g in (Git-Annidati $rep)) {
                $micro = $g.Parent.FullName; $rel = $micro.Substring($Radice.Length + 1)
                $dest = Join-Path $arch ($rel -replace '\\', '_')
                if (Test-Path -LiteralPath $dest) { Errore "${rel}: $dest esiste gia': non sovrascrivo (spostare a mano il vecchio)"; continue }
                $h = G $micro @('log', '-1', '--format=%h %s')
                $n = G $micro @('rev-list', '--count', 'HEAD')
                New-Item -ItemType Directory -Force -Path $dest | Out-Null
                try { Move-Item -LiteralPath $g.FullName -Destination (Join-Path $dest '.git') -ErrorAction Stop }
                catch { Errore "${rel}: .git non spostato: $($_.Exception.Message)"; continue }
                Log ("{0}: .git spostato in {1} ({2} commit, ultimo: {3})" -f $rel, $dest, $n.Out[0], $h.Out[0])
                # il .gitignore del micro fatto solo dal blocco generato: lo copre il blocco del macro, si sposta anche lui
                $gi = Join-Path $micro '.gitignore'
                if (Test-Path -LiteralPath $gi) {
                    $resto = @(Get-Content -LiteralPath $gi -Encoding UTF8); $fuori = @(); $dentro = $false
                    foreach ($l in $resto) { if ($l -eq $INI) { $dentro = $true; continue }; if ($l -eq $FIN) { $dentro = $false; continue }; if (-not $dentro -and $l.Trim()) { $fuori += $l } }
                    if ($fuori.Count -eq 0) { Move-Item -LiteralPath $gi -Destination (Join-Path $dest '.gitignore'); Log "${rel}: .gitignore generato spostato nello stesso salvataggio" }
                    else { Avviso "${rel}: .gitignore con righe scritte a mano: resta dove e'" }
                }
            }
            Scrivi-Ignore $rep
            Log "$($rep.Nome): .gitignore aggiornato (i micro ora sono dentro la repository)"
        }
        Log 'nessun commit fatto: i file dei micro entrano nella repository del macro con il prossimo SALVA.'
    }
    'Remote' {
        if (-not $Proprietario -and -not $UrlBase) { $Proprietario = Proprietario-Radice }
        if (-not $Proprietario -and -not $UrlBase) { Errore 'serve -Proprietario (account GitHub) oppure -UrlBase'; Chiudi }
        foreach ($rep in $selezione) {
            if (-not (Ha-Git $rep)) { Avviso "$($rep.Nome): nessuna repository: eseguire prima Inizializza"; continue }
            $url = if ($UrlBase) { ($UrlBase.TrimEnd('/', '\') + '/' + $rep.Nome + '.git') } else { 'https://github.com/{0}/{1}.git' -f $Proprietario, $rep.Nome }
            $att = G $rep.Dir @('remote', 'get-url', 'origin')
            if ($att.Rc -eq 0) {
                if ($att.Out[0] -eq $url) { Log "$($rep.Nome): origin gia' $url"; continue }
                Avviso "$($rep.Nome): origin gia' impostato su $($att.Out[0]): non lo cambio (cambiarlo a mano se serve)"; continue
            }
            $a = G $rep.Dir @('remote', 'add', 'origin', $url)
            if ($a.Rc -eq 0) { Log "$($rep.Nome): origin = $url" } else { Errore "$($rep.Nome): remote non aggiunto: $($a.Out -join ' ')" }
        }
        Log 'le repository su GitHub vanno create a mano (vuote) oppure con gh: questo script non le crea.'
    }
    'Salva' {
        # un solo passo dal navigatore: commit (se c'e' il messaggio), poi push con SI; senza SI resta il commit locale
        if ($Chiedi -and -not $Messaggio.Trim()) {
            # lanciato da un bat di cartella: il messaggio si chiede solo se c'e' qualcosa da salvare
            $mod = 0; foreach ($rep in $selezione) { if (Ha-Git $rep) { $mod += @((G $rep.Dir (@('status', '--porcelain') + (Spec $rep))).Out | Where-Object { $_ }).Count } }
            if ($mod -gt 0) { Log "modifiche da salvare: $mod"; $Messaggio = Read-Host 'Messaggio del commit (vuoto = nessun commit, solo push)' }
        }
        if ($Messaggio.Trim()) { Fai-Commit } else { Log 'nessun messaggio: niente commit, solo push dei commit gia'' fatti' }
        foreach ($rep in $selezione) { if ($rep.Percorso) { Log "nota: il push invia tutta la repository $($rep.Nome), non solo $($rep.Percorso)" } }
        Fai-Push
    }
    'GitHub' {
        # la pagina della repository; per un micro la sua cartella dentro la repository del macro
        $rep = $selezione | Select-Object -First 1
        $url = if ($rep) { Pagina-GitHub $rep } else { '' }
        if ($url -and $rep.Percorso) { $url += '/tree/main/' + ($rep.Percorso -replace '\\', '/') }
        if ($url) { Log "apro $url"; Start-Process $url } else { Avviso 'nessun origin su GitHub: eseguire Crea' }
    }
    'Crea' {
        # dalla cartella a GitHub: git init e .gitignore, origin, poi la pagina di GitHub per creare (vuote) le repository mai inviate
        & powershell -NoProfile -ExecutionPolicy Bypass -File $PSCommandPath -Azione Inizializza @(if ($Tutte) { '-Tutte' } else { '-Cartella', $Cartella }) -Radice $Radice | ForEach-Object { Log "    $_" }
        $pr = if ($Proprietario) { $Proprietario } else { Proprietario-Radice }
        if (-not $pr) { Errore 'account GitHub non trovato (origin di RUST_PROJECT): usare -Proprietario'; Chiudi }
        & powershell -NoProfile -ExecutionPolicy Bypass -File $PSCommandPath -Azione Remote @(if ($Tutte) { '-Tutte' } else { '-Cartella', $Cartella }) -Proprietario $pr -Radice $Radice | ForEach-Object { Log "    $_" }
        foreach ($rep in $selezione) {
            if (-not (Ha-Git $rep)) { continue }
            if ((G $rep.Dir @('rev-parse', '--abbrev-ref', '--symbolic-full-name', '@{u}')).Rc -eq 0) { Log "$($rep.Nome): gia' su GitHub"; continue }
            Log "$($rep.Nome): da creare su GitHub, VUOTA (senza README, .gitignore e licenza): apro la pagina; poi SALVA (commit e push)"
            Start-Process ('https://github.com/new?name=' + $rep.Nome + '&owner=' + $pr)
        }
    }
    'Commit' { Fai-Commit }
    'ReportCommit' { Fai-ReportCommit }
    'ReportPush' { Fai-ReportPush }
    'Push' { Fai-Push }
    'Pull' {
        foreach ($rep in $selezione) {
            if (-not (Ha-Git $rep)) { Avviso "$($rep.Nome): nessuna repository: saltata"; continue }
            $up = G $rep.Dir @('rev-parse', '--abbrev-ref', '--symbolic-full-name', '@{u}')
            if ($up.Rc -ne 0) { Avviso "$($rep.Nome): nessun ramo remoto collegato: saltata"; continue }
            $avanti = [int](G $rep.Dir @('rev-list', '--count', '@{u}..HEAD')).Out[0]
            if ($avanti -gt 0) { Avviso "$($rep.Nome): ci sono $avanti commit da inviare: prima il push, poi il pull (regola)"; continue }
            $p = G $rep.Dir @('pull', '--ff-only')
            if ($p.Rc -eq 0) { Log "$($rep.Nome): pull OK ($($p.Out[-1]))" } else { Errore "$($rep.Nome): pull fallito: $($p.Out -join ' | ')" }
        }
    }
}
Chiudi
