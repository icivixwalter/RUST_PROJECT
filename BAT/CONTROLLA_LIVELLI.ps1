<#
 CONTROLLA_LIVELLI.ps1 - confronta il catalogo (03_CODICI\CODICI.csv) con le cartelle su disco. Non modifica nulla.
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\CONTROLLA_LIVELLI.ps1
 Errori: cartella di un ATTIVO mancante; Cargo.toml mancante o con nome del crate diverso dal catalogo;
   cartella di livello (NN_XXXX) presente su disco ma assente dal catalogo; TODO_<NN>_<COD>.md o DONE_<NN>_<COD>.md mancanti in un ATTIVO; un CLAUDE.md fuori dalla radice (ce n'e' uno solo).
 Avvisi: cartella, Cargo.toml o crate mancanti per un PROPOSTO / DA_COSTRUIRE (non ancora creato); crate non nel workspace.
 Log: LOG\LIVELLI\LIV_<data_ora>_LOG.txt e riga in LOG\NAVIGATORE_<LUOGO>_LOG.MD. Uscita: 0 OK, 1 avvisi, 2 errore.
#>
$ErrorActionPreference = 'Stop'
$Radice = Split-Path -Parent $PSScriptRoot
$Csv    = Join-Path $Radice '03_CODICI\CODICI.csv'
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\LIVELLI'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "LIV_${Stamp}_LOG.txt"
$NavLog = & (Join-Path $Radice 'BAT\LUOGO_LOG.ps1') -Radice $Radice   # registro del luogo: LOG\NAVIGATORE_<LUOGO>_LOG.MD
$script:Err = 0; $script:Avv = 0
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }
function Errore($m) { $script:Err++; Log "ERRORE: $m" }
function Avviso($m) { $script:Avv++; Log "AVVISO: $m" }
function Chiudi() {
    $rc = 0; if ($script:Avv -gt 0) { $rc = 1 }; if ($script:Err -gt 0) { $rc = 2 }
    $e = @('OK','OK CON AVVISI','ERRORE')[$rc]
    Log "RIEPILOGO: errori $($script:Err), avvisi $($script:Avv)"
    Log "ESITO: $e"
    Add-Content -Path $NavLog -Value ('{0} CONTROLLA_LIVELLI esito={1} log={2}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $rc, $Log) -Encoding UTF8
    exit $rc
}
# Segnala come errore se il codice e' ATTIVO, come avviso altrimenti (non ancora creato).
function Manca($r, $m) { if ($r.Stato -eq 'ATTIVO') { Errore "$($r.Livello)/$($r.Codice): $m" } else { Avviso "$($r.Livello)/$($r.Codice) [$($r.Stato)]: $m" } }

Log '=============== CONTROLLA LIVELLI ==============='
if (-not (Test-Path $Csv)) { Errore 'CODICI.csv non trovato'; Chiudi }
$righe = @(Import-Csv -Path $Csv -Delimiter ';' -Encoding UTF8)
Log "righe nel catalogo: $($righe.Count)"
$cargoRadice = Get-Content (Join-Path $Radice 'Cargo.toml') -Raw -Encoding UTF8

Log 'passo 1: ogni riga del catalogo ha la sua cartella e il suo crate'
foreach ($r in $righe) {
    $dir = Join-Path $Radice $r.Cartella
    if (-not (Test-Path -LiteralPath $dir -PathType Container)) { Manca $r "cartella $($r.Cartella) mancante"; continue }
    $toml = Join-Path $dir 'Cargo.toml'
    if ($r.Livello -eq '02') { $toml = $null }   # 02_BASE e' una cartella di crate base_*, senza Cargo.toml proprio
    if ($toml -and -not (Test-Path -LiteralPath $toml)) { Manca $r "Cargo.toml mancante in $($r.Cartella)"; continue }
    if ($toml) {
        $testo = Get-Content -LiteralPath $toml -Raw -Encoding UTF8
        if ($testo -notmatch '(?m)^\s*name\s*=\s*"([^"]+)"') { Errore "$($r.Livello)/$($r.Codice): nome del crate non trovato in $($r.Cartella)\Cargo.toml"; continue }
        if ($Matches[1] -ne $r.Crate) { Errore "$($r.Livello)/$($r.Codice): crate '$($Matches[1])' ma il catalogo dice '$($r.Crate)'" }
        $voce = $r.Cartella -replace '\\', '/'
        if ($cargoRadice -notmatch [regex]::Escape('"' + $voce + '"')) { Avviso "$($r.Livello)/$($r.Codice): $voce non e' tra i members del workspace" }
    }
    $nomeCartella = Split-Path $r.Cartella -Leaf
    foreach ($f in "TODO_$nomeCartella.md", "DONE_$nomeCartella.md") {
        if (-not (Test-Path -LiteralPath (Join-Path $dir $f))) { Manca $r "$f mancante in $($r.Cartella)" }
    }
    # un solo CLAUDE.md, quello della radice (decisione dell'utente, 2026-12-15)
    if (Test-Path -LiteralPath (Join-Path $dir 'CLAUDE.md')) { Errore "$($r.Livello)/$($r.Codice): CLAUDE.md in $($r.Cartella): ce n'e' uno solo, nella radice" }
    foreach ($f in 'TODO.md', 'DONE.md') { if (Test-Path -LiteralPath (Join-Path $dir $f)) { Errore ("$($r.Livello)/$($r.Codice): $f in $($r.Cartella): nei livelli si chiama " + $f.Replace('.md', "_$nomeCartella.md")) } }
}

Log 'passo 2: cartelle di livello su disco che il catalogo non conosce'
$note = @{}; foreach ($r in $righe) { $note[$r.Cartella.ToLower()] = $true }
function Scendi($dir, $rel) {
    foreach ($d in Get-ChildItem -LiteralPath $dir -Directory | Where-Object { $_.Name -match '^\d\d_[A-Z0-9_]+$' }) {
        $r2 = if ($rel) { "$rel\$($d.Name)" } else { $d.Name }
        if ($d.Name -match '^(01|03|95|97|98|99)_') { continue }   # generati o di servizio (95 hash, 97 regole, 98 build, 99 master F8) senza riga propria
        if (-not $note.ContainsKey($r2.ToLower())) { Errore "cartella $r2 su disco ma non nel catalogo" }
        Scendi $d.FullName $r2
    }
}
Scendi $Radice ''
Chiudi
