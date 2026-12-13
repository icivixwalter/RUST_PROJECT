<#
 GIT_REPOSITORY.ps1 - git per le repository separate (una per macro e micro piu' RUST_PROJECT per la radice): stato, init, remote, commit, push, pull.
 Regole (97_REGOLE\PROCESSO.md, sezione Git): commit solo su richiesta (chi lancia lo script la fa), PUSH SEMPRE CON "SI" (anche se il navigatore ha
 la conferma spenta), MAI --force, pull solo --ff-only e solo se non c'e' niente da inviare ("prima del pull il push").
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\GIT_REPOSITORY.ps1 -Azione <Stato|Inizializza|Remote|Salva|Commit|Push|Pull> (-Tutte | -Cartella <cartella>) [opzioni]
   -Tutte        tutto l'albero: dal basso verso l'alto (prima i micro, poi i macro) e per ultima RUST_PROJECT (la radice).
   -Cartella     un progetto: la cartella come nel catalogo (04_CASA, 04_CASA\04_AUTO) con TUTTE le repository che ha sotto (i suoi micro),
                 dal basso verso l'alto; RADICE = la sola RUST_PROJECT.
   -Messaggio    messaggio del commit (obbligatorio per Commit; per Salva, se manca si fa solo il push).
   -Proprietario account GitHub (per Remote): origin = https://github.com/<proprietario>/RUST_<NN>_<COD>.git
   -UrlBase      al posto dell'indirizzo di GitHub, per le prove (origin = <UrlBase><nome>.git)
   -SiPush       solo per le prove automatiche: salta la domanda del SI del push. Dal navigatore non si usa mai.
   -Radice       albero da usare al posto di quello del progetto (prove).
 Inizializza: git init -b main in ogni cartella che non ha un .git e scrive nel .gitignore di ogni repository il blocco generato dal catalogo
   (cartelle figlie che hanno la loro repository e, per i micro e i macro, i file che non vanno su git: .mdb, ecc.). Non fa commit.
 Salva: commit (se c'e' il messaggio) e poi push, che chiede sempre SI: senza SI resta il solo commit locale. E' la voce del navigatore.
 Commit: git add -A e git commit nelle repository con modifiche; rifiuta se il blocco di ignore manca (si rischierebbe di registrare una repository dentro l'altra).
 Log: LOG\GIT\GIT_<azione>_<data_ora>_LOG.txt e riga in LOG\NAVIGATORE_LOG.txt. Uscita: 0 OK, 1 avvisi o nulla da fare, 2 errore.
#>
param(
    [Parameter(Mandatory = $true)][ValidateSet('Stato', 'Inizializza', 'Remote', 'Salva', 'Commit', 'Push', 'Pull')][string]$Azione,
    [switch]$Tutte, [string]$Cartella = '', [string]$Messaggio = '', [string]$Proprietario = '', [string]$UrlBase = '',
    [switch]$SiPush, [string]$Radice = '', [string]$Luogo = 'CASA'
)
$ErrorActionPreference = 'Continue'
if (-not $Radice) { $Radice = Split-Path -Parent $PSScriptRoot }
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\GIT'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "GIT_${Azione}_${Stamp}_LOG.txt"
$NavLog = Join-Path $Radice 'LOG\NAVIGATORE_LOG.txt'
$script:Err = 0; $script:Avv = 0
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }
function Errore($m) { $script:Err++; Log "ERRORE: $m" }
function Avviso($m) { $script:Avv++; Log "AVVISO: $m" }
function Chiudi() {
    $rc = 0; if ($script:Avv -gt 0) { $rc = 1 }; if ($script:Err -gt 0) { $rc = 2 }
    $e = @('OK', 'OK CON AVVISI O NIENTE DA FARE', 'ERRORE')[$rc]
    Log "RIEPILOGO: errori $($script:Err), avvisi $($script:Avv)"
    Log "ESITO: $e"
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

# ---------------------------------------------------------------- elenco delle repository (dal basso verso l'alto, RUST_PROJECT per ultima)
$elenco = New-Object System.Collections.Generic.List[object]   # non chiamarla $tutte: PowerShell non distingue le maiuscole e -Tutte e' un parametro
foreach ($r in ($righe | Sort-Object { ($_.Cartella -split '\\').Count } -Descending)) {
    $figli = @($righe | Where-Object { $_.Cartella -like ($r.Cartella + '\*') -and ((($_.Cartella.Substring($r.Cartella.Length + 1)) -split '\\').Count -eq 1) } | ForEach-Object { Split-Path $_.Cartella -Leaf })
    $elenco.Add([pscustomobject]@{ Nome = ('RUST_{0}_{1}' -f $r.Livello, $r.Codice); Rel = $r.Cartella; Dir = (Join-Path $Radice $r.Cartella); Figli = $figli; Radice = $false })
}
$cima = @($righe | Where-Object { [string]::IsNullOrEmpty($_.IdPadre) } | ForEach-Object { Split-Path $_.Cartella -Leaf })
# repository di servizio fuori dal catalogo (decisione dell'utente): 01_MASTER_PLAN, 03_CODICI, 99_MASTER (master di consegna) e 95_HASH (impronta del progetto).
# Nome = RUST_<cartella>. 95_HASH va per ultima: il suo commit contiene il file hash, che registra i commit delle altre.
$servizio = @('01_MASTER_PLAN', '03_CODICI', '99_MASTER', '95_HASH') | Where-Object { Test-Path -LiteralPath (Join-Path $Radice $_) -PathType Container }
$cima = @($cima) + @($servizio)
$elenco.Add([pscustomobject]@{ Nome = 'RUST_PROJECT'; Rel = ''; Dir = $Radice; Figli = $cima; Radice = $true })
foreach ($sv in $servizio) { $elenco.Add([pscustomobject]@{ Nome = ('RUST_' + $sv); Rel = $sv; Dir = (Join-Path $Radice $sv); Figli = @(); Radice = $false }) }

# PowerShell 5.1: @($lista) su una List generica da' errore, si usa ToArray()
if ($Tutte) { $selezione = $elenco.ToArray() }
elseif ($Cartella) {
    if ($Cartella -in @('RADICE', '.')) { $selezione = @($elenco.ToArray() | Where-Object { $_.Radice }) }
    else {
        # un progetto = la cartella scelta e tutte le repository che ha sotto (macro con i suoi micro), nell'ordine dal basso verso l'alto
        $c = $Cartella.TrimEnd('\')
        $selezione = @($elenco.ToArray() | Where-Object { $_.Rel -eq $c -or $_.Rel -like ($c + '\*') })
    }
    if ($selezione.Count -eq 0) { Errore "la cartella '$Cartella' non e' nel catalogo (usare la forma del catalogo, per esempio 04_CASA\04_TARI, oppure RADICE)"; Chiudi }
} else { Errore 'indicare -Tutte oppure -Cartella'; Chiudi }
Log ("repository interessate: {0} ({1})" -f $selezione.Count, (($selezione | ForEach-Object { $_.Nome }) -join ', '))

$INI = '# >>> REPOSITORY FIGLIE E FILE DI SERVIZIO (generato da BAT\GIT_REPOSITORY.ps1 dal catalogo: non modificare a mano) >>>'
$FIN = '# <<< REPOSITORY FIGLIE E FILE DI SERVIZIO <<<'
function Blocco-Ignore($rep) {
    $r = New-Object System.Collections.Generic.List[string]
    $r.Add($INI)
    foreach ($f in $rep.Figli) { $r.Add('/' + $f + '/') }
    if (-not $rep.Radice) { foreach ($x in '*.mdb', '*.accdb', '*.ldb', '*.laccdb', '**/MASTER_PLAN*.html', '*.sublime-workspace', 'target/', 'LOG/') { $r.Add($x) } }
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
            if ($LASTEXITCODE -ne 0) { Errore 'RUST_95_HASH: generazione del file hash fallita: commit non fatto'; continue }
        }
        if (-not (Ha-Git $rep)) { Avviso "$($rep.Nome): nessuna repository: eseguire prima Inizializza"; continue }
        $m = Ignore-Ok $rep; if ($m) { Errore "$($rep.Nome): $m"; continue }
        $s = G $rep.Dir @('status', '--porcelain')
        if (@($s.Out | Where-Object { $_ }).Count -eq 0) { Log "$($rep.Nome): niente da commitare"; $script:Avv++; continue }
        $a = G $rep.Dir @('add', '-A')
        if ($a.Rc -ne 0) { Errore "$($rep.Nome): git add fallito: $($a.Out -join ' ')"; continue }
        $c = G $rep.Dir @('commit', '-m', $Messaggio)
        if ($c.Rc -eq 0) { $h = (G $rep.Dir @('rev-parse', '--short', 'HEAD')).Out[0]; Log "$($rep.Nome): commit $h  ($(@($s.Out | Where-Object { $_ }).Count) voci)" }
        else { Errore "$($rep.Nome): commit fallito: $($c.Out -join ' | ')" }
    }
}
function Fai-Push {   # mai --force; chiede sempre SI (salvo -SiPush nelle prove)
    $da = @()
    foreach ($rep in $selezione) {
        if (-not (Ha-Git $rep)) { Avviso "$($rep.Nome): nessuna repository: saltata"; continue }
        $o = G $rep.Dir @('remote', 'get-url', 'origin')
        if ($o.Rc -ne 0) { Avviso "$($rep.Nome): nessun remote origin (eseguire Remote): saltata"; continue }
        if ($o.Out[0] -notmatch ('[/\\:]' + [regex]::Escape($rep.Nome) + '(\.git)?/?$')) { Errore "$($rep.Nome): origin e' $($o.Out[0]) e non una repository $($rep.Nome): push rifiutato (si rischia di inviare nella repository sbagliata; correggere origin a mano)"; continue }
        $h = G $rep.Dir @('rev-parse', '--verify', '-q', 'HEAD')
        if ($h.Rc -ne 0) { Avviso "$($rep.Nome): nessun commit: saltata"; continue }
        $up = G $rep.Dir @('rev-parse', '--abbrev-ref', '--symbolic-full-name', '@{u}')
        $avanti = if ($up.Rc -eq 0) { [int](G $rep.Dir @('rev-list', '--count', '@{u}..HEAD')).Out[0] } else { [int](G $rep.Dir @('rev-list', '--count', 'HEAD')).Out[0] }
        if ($avanti -eq 0) { Log "$($rep.Nome): niente da inviare"; continue }
        $da += [pscustomobject]@{ Rep = $rep; Avanti = $avanti; Nuovo = ($up.Rc -ne 0) }
    }
    if ($da.Count -eq 0) { Log 'niente da inviare'; $script:Avv++; return }
    Log 'da inviare:'
    foreach ($d in $da) { Log ("    {0,-16} {1} commit{2}  ->  {3}" -f $d.Rep.Nome, $d.Avanti, $(if ($d.Nuovo) { ' (prima volta)' } else { '' }), (G $d.Rep.Dir @('remote', 'get-url', 'origin')).Out[0]) }
    if (-not $SiPush) {
        $r = Read-Host "PUSH di $($da.Count) repository: scrivi SI per procedere (altro = annulla)"
        if ($r -cne 'SI') { Log 'push non fatto (senza SI): i commit restano locali, si inviano alla prossima volta'; $script:Avv++; return }
    }
    foreach ($d in $da) {
        $p = G $d.Rep.Dir @('push', '-u', 'origin', 'HEAD')   # mai --force
        if ($p.Rc -eq 0) { Log "$($d.Rep.Nome): push OK" } else { Errore "$($d.Rep.Nome): push fallito: $($p.Out -join ' | ')" }
    }
}

# ---------------------------------------------------------------- azioni
switch ($Azione) {
    'Stato' {
        foreach ($rep in $selezione) {
            if (-not (Ha-Git $rep)) { Log ("--- {0,-16} nessuna repository (.git) in {1}" -f $rep.Nome, $(if ($rep.Rel) { $rep.Rel } else { '.' })); continue }
            $s = G $rep.Dir @('status', '--short', '--branch')
            Log ("--- {0,-16} {1}" -f $rep.Nome, $(if ($rep.Rel) { $rep.Rel } else { '.' }))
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
    'Remote' {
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
        if ($Messaggio.Trim()) { Fai-Commit } else { Log 'nessun messaggio: niente commit, solo push dei commit gia'' fatti' }
        Fai-Push
    }
    'Commit' { Fai-Commit }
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
