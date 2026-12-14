<#
 NUOVO_MICRO.ps1 - crea (o completa) un micro dal modello 02_BASE\TEMPLATE_MICRO e lo registra nel catalogo.
 Uso:
   NUOVO_MICRO.ps1 -Codice TARI                       completa un micro gia' nel catalogo (non sovrascrive nulla)
   NUOVO_MICRO.ps1 -Codice ABCD -Livello 04 -Padre CASA -Nome "Nome esteso"   micro nuovo: riga nel catalogo + file
   opzioni: -Esegui (senza, mostra soltanto cosa farebbe), -ConReadme (crea anche README_<COD>.MD), -Stato PROPOSTO
 Con -Esegui: crea cartella e file dal modello, aggiunge la riga a CODICI.csv (se nuovo), aggiunge il crate ai
   members di Cargo.toml, rigenera i raccordi (GENERA_RACCORDI.ps1) e prova "cargo check -p <crate>".
 Il .mdb del catalogo non si aggiorna da solo: dopo una riga nuova si lancia CREA_CATALOGO_MDB.ps1 -Ricrea.
 Non cancella e non sovrascrive mai un file esistente.
 Log: LOG\NUOVO_MICRO\NMI_<data_ora>_LOG.txt e riga in LOG\NAVIGATORE_<LUOGO>_LOG.MD. Uscita: 0 OK, 1 avvisi, 2 errore.
#>
param(
    [Parameter(Mandatory)][string]$Codice,
    [string]$Livello, [string]$Padre, [string]$Nome, [string]$Stato = 'PROPOSTO',
    [switch]$ConReadme, [switch]$Esegui
)
$ErrorActionPreference = 'Stop'
$Radice = Split-Path -Parent $PSScriptRoot
$Csv    = Join-Path $Radice '03_CODICI\CODICI.csv'
$Modello = Join-Path $Radice '02_BASE\TEMPLATE_MICRO'
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\NUOVO_MICRO'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "NMI_${Stamp}_LOG.txt"
$NavLog = & (Join-Path $Radice 'BAT\LUOGO_LOG.ps1') -Radice $Radice   # registro del luogo: LOG\NAVIGATORE_<LUOGO>_LOG.MD
$script:Err = 0; $script:Avv = 0
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }
function Chiudi() {
    $rc = 0; if ($script:Avv -gt 0) { $rc = 1 }; if ($script:Err -gt 0) { $rc = 2 }
    Log ('ESITO: ' + @('OK','OK CON AVVISI','ERRORE')[$rc])
    Add-Content -Path $NavLog -Value ('{0} NUOVO_MICRO {1} esito={2} log={3}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $Codice, $rc, $Log) -Encoding UTF8
    exit $rc
}
function Errore($m) { $script:Err++; Log "ERRORE: $m"; Chiudi }
$utf8 = New-Object System.Text.UTF8Encoding($false)

Log "=============== NUOVO MICRO $Codice ==============="
if ($Esegui) { Log 'modo: ESEGUI' } else { Log 'modo: PROVA (nessun file viene scritto; aggiungi -Esegui)' }
if (-not (Test-Path $Csv)) { Errore 'CODICI.csv non trovato' }
if (-not (Test-Path $Modello)) { Errore 'modello 02_BASE\TEMPLATE_MICRO non trovato' }
$righe = @(Import-Csv -Path $Csv -Delimiter ';' -Encoding UTF8)

# --- 1. trovo o preparo la riga di catalogo
$cand = @($righe | Where-Object { $_.Codice -eq $Codice -and ((-not $Livello) -or $_.Livello -eq $Livello) })
$nuova = $false
if ($cand.Count -gt 1) { Errore "il codice $Codice esiste in piu' livelli: indica -Livello" }
if ($cand.Count -eq 1) {
    $r = $cand[0]
    Log "micro gia' nel catalogo: livello $($r.Livello), cartella $($r.Cartella), crate $($r.Crate)"
    if (([int]$r.Livello -lt 4 -or [int]$r.Livello -gt 9) -and [int]$r.Livello -ne 50 -and [int]$r.Livello -ne 96) { Errore "il livello $($r.Livello) non e' un progetto (04-09) ne' 50 ne' 96_LIB: non si crea un crate" }
} else {
    if (-not $Livello -or -not $Padre -or -not $Nome) { Errore 'micro nuovo: servono -Livello, -Padre e -Nome' }
    if ($Codice -notmatch '^[A-Z]{3,4}$|^(DF|TB|UT)\d\d$') { Errore "codice non valido: $Codice (3 o 4 lettere maiuscole, oppure DFnn/TBnn/UTnn)" }
    if ($Livello -notmatch '^(0[4-9]|96)$') { Errore 'il livello deve essere 04-09 (progetti) oppure 96 (librerie)' }
    $p = @($righe | Where-Object { $_.Livello -eq $Livello -and $_.Codice -eq $Padre })
    if ($p.Count -ne 1) { Errore "padre $Padre non trovato nel livello $Livello" }
    $p = $p[0]
    if ([int]$p.Profondita -ge 4) { Errore 'profondita massima (4) raggiunta' }
    $crate = $p.Crate + '_' + $Codice.ToLower()
    if ($righe | Where-Object { $_.Crate -eq $crate }) { Errore "crate $crate gia' esistente" }
    if ($Nome.Contains(';')) { Errore 'il nome non puo'' contenere il punto e virgola' }
    $r = [pscustomobject]@{ Codice=$Codice; Livello=$Livello; IdPadre=$Padre; Profondita=([int]$p.Profondita + 1); NomeEsteso=$Nome
        Cartella=($p.Cartella + '\' + $Livello + '_' + $Codice); Crate=$crate; DatabaseAccess=''; Stato=$Stato }
    $nuova = $true
    Log "micro NUOVO: cartella $($r.Cartella), crate $($r.Crate), padre $Padre"
}
$dir = Join-Path $Radice $r.Cartella
$parti = ($r.Cartella -split '\\').Count
$basepath = ('../' * $parti)
$sost = @{ '@COD@'=$r.Codice; '@LIV@'=$r.Livello; '@NOME@'=$r.NomeEsteso; '@CRATE@'=$r.Crate; '@CARTELLA@'=$r.Cartella; '@CARTELLA_URL@'=($r.Cartella -replace '\\','/')
           '@PADRE@'=$(if ($r.IdPadre) { $r.IdPadre } else { 'nessuno (progetto)' }); '@DATA@'=(Get-Date -Format 'yyyy-MM-dd'); '@BASEPATH@'=$basepath }

# --- 2. file dal modello
$tpl = Get-ChildItem -Path $Modello -Recurse -File -Filter '*.tpl'
foreach ($t in $tpl) {
    $rel = $t.FullName.Substring($Modello.Length + 1)
    if ($t.Name -like 'README_*' -and -not $ConReadme) { Log "salto $rel (serve -ConReadme)"; continue }
    $dest = $rel.Substring(0, $rel.Length - 4)
    foreach ($k in $sost.Keys) { $dest = $dest.Replace($k, $sost[$k]) }
    $destAbs = Join-Path $dir $dest
    if (Test-Path $destAbs) { Log "esiste gia': $($r.Cartella)\$dest (non tocco)"; continue }
    Log "$(if ($Esegui) { 'creo' } else { 'creerei' }): $($r.Cartella)\$dest"
    if ($Esegui) {
        $txt = [System.IO.File]::ReadAllText($t.FullName, $utf8)
        foreach ($k in $sost.Keys) { $txt = $txt.Replace($k, $sost[$k]) }
        New-Item -ItemType Directory -Force -Path (Split-Path $destAbs) | Out-Null
        [System.IO.File]::WriteAllText($destAbs, $txt, $utf8)
    }
}

# --- 3. catalogo e workspace
$cargo = Join-Path $Radice 'Cargo.toml'
$ct = [System.IO.File]::ReadAllText($cargo, $utf8)
$voce = '"' + ($r.Cartella -replace '\\','/') + '"'
if ($ct.Contains($voce)) { Log "Cargo.toml: $voce gia' tra i members" }
else {
    Log "$(if ($Esegui) { 'aggiungo' } else { 'aggiungerei' }) ai members di Cargo.toml: $voce"
    if ($Esegui) {
        $ct2 = [regex]::Replace($ct, 'members = \[(.*?)\]', { param($m) 'members = [' + $m.Groups[1].Value + ', ' + $voce + ']' }, 1)
        [System.IO.File]::WriteAllText($cargo, $ct2, $utf8)
    }
}
if ($nuova) {
    $riga = ($r.Codice, $r.Livello, $r.IdPadre, $r.Profondita, $r.NomeEsteso, $r.Cartella, $r.Crate, $r.DatabaseAccess, $r.Stato) -join ';'
    Log "$(if ($Esegui) { 'aggiungo' } else { 'aggiungerei' }) a CODICI.csv: $riga"
    if ($Esegui) { [System.IO.File]::AppendAllText($Csv, $riga + "`n", $utf8) }
}

# --- 4. raccordi e compilazione
if ($Esegui) {
    Log 'rigenero i raccordi'
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot 'GENERA_RACCORDI.ps1') | Out-Null
    # bat git della nuova cartella (GIT_<COD>_*.BAT)
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot 'GENERA_BAT_GIT.ps1') | Out-Null
    if ($LASTEXITCODE -ge 2) { $script:Err++; Log 'ERRORE: GENERA_RACCORDI ha dato errore (vedi il suo log)' } else { Log "raccordi rigenerati (codice $LASTEXITCODE)" }
    Log "cargo check -p $($r.Crate)"
    Push-Location $Radice
    $out = & cmd /c ('cargo check -p ' + $r.Crate + ' 2>&1') | Out-String
    $rc = $LASTEXITCODE
    Pop-Location
    Add-Content -Path $Log -Value $out -Encoding UTF8
    if ($rc -ne 0) { $script:Err++; Log "ERRORE: cargo check non riuscito (vedi il log)" } else { Log 'cargo check: OK' }
    if ($nuova) { $script:Avv++; Log "AVVISO: aggiorna il .mdb con BAT\CREA_CATALOGO_MDB.ps1 -Ricrea" }
}
Chiudi
