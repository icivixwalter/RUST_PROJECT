<#
 GENERA_RACCORDI.ps1 - controlla il catalogo (03_CODICI\CODICI.csv) e genera i CODICI_<COD>.MD.
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\GENERA_RACCORDI.ps1 [-SoloControlli]
 Controlli (errore = non genera nulla): (livello, codice) unico, crate unico, padre esistente nello stesso livello,
   profondita coerente con la cartella, nessun ciclo, cartella coerente con livello/padre, formato dei codici.
 Avvisi: cartella o crate non ancora creati (il micro e' solo proposto).
 Genera un raccordo solo dove la cartella esiste. Un CODICI_<COD>.MD che non porta l'intestazione GENERATO
 (cioe' scritto a mano) non si tocca. I raccordi non si modificano a mano: si cambia il csv.
 Log: LOG\RACCORDI\RAC_<data_ora>_LOG.txt e riga in LOG\NAVIGATORE_<LUOGO>_LOG.MD. Uscita: 0 OK, 1 avvisi, 2 errore.
#>
param([switch]$SoloControlli)
$ErrorActionPreference = 'Stop'
$Radice = Split-Path -Parent $PSScriptRoot
$Csv    = Join-Path $Radice '03_CODICI\CODICI.csv'
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\RACCORDI'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "RAC_${Stamp}_LOG.txt"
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
    Add-Content -Path $NavLog -Value ('{0} GENERA_RACCORDI esito={1} log={2}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $rc, $Log) -Encoding UTF8
    exit $rc
}
function Chiave($r) { '{0}/{1}' -f $r.Livello, $r.Codice }

Log '=============== GENERA RACCORDI ==============='
if (-not (Test-Path $Csv)) { Errore 'CODICI.csv non trovato'; Chiudi }
$righe = @(Import-Csv -Path $Csv -Delimiter ';' -Encoding UTF8)
Log "righe nel catalogo: $($righe.Count)"

Log 'passo 1: controlli del catalogo'
$per = @{}
foreach ($r in $righe) {
    $servizio = ($r.Livello -match '^\d\d$') -and ([int]$r.Livello -ge 96) -and ($r.Codice -match '^[A-Z]{3,6}$')   # livelli 96-99: nome da 3 a 6 lettere (LIB, REGOLE...)
    if (-not $servizio -and $r.Codice -notmatch '^[A-Z]{3,4}$|^(DF|TB|UT)\d\d$') { Errore "codice non valido: $($r.Codice)" }
    if ($r.Livello -notmatch '^\d\d$') { Errore "livello non valido per $($r.Codice): '$($r.Livello)'" }
    $k = Chiave $r
    if ($per.ContainsKey($k)) { Errore "(livello, codice) duplicato: $k" } else { $per[$k] = $r }
}
$crate = @{}
foreach ($r in $righe) {
    if ($crate.ContainsKey($r.Crate)) { Errore "crate duplicato: $($r.Crate)" } else { $crate[$r.Crate] = $true }
    $parti = $r.Cartella -split '\\'
    if ([int]$r.Profondita -ne $parti.Count) { Errore "$(Chiave $r): profondita $($r.Profondita) ma la cartella ha $($parti.Count) parti" }
    foreach ($p in $parti) { if ($p -notmatch ('^' + $r.Livello + '_[A-Z0-9]{3,4}$|^' + $r.Livello + '_[A-Z_]+$')) { Errore "$(Chiave $r): cartella '$p' non segue NN_CODICE con il livello $($r.Livello)" } }
    if ($parti[-1] -ne ($r.Livello + '_' + $r.Codice)) { Errore "$(Chiave $r): l'ultima parte della cartella non e $($r.Livello)_$($r.Codice)" }
    if ([string]::IsNullOrEmpty($r.IdPadre)) {
        if ([int]$r.Profondita -ne 1) { Errore "$(Chiave $r): senza padre ma profondita $($r.Profondita)" }
    } else {
        $pk = '{0}/{1}' -f $r.Livello, $r.IdPadre
        if (-not $per.ContainsKey($pk)) { Errore "$(Chiave $r): padre $($r.IdPadre) non esiste nello stesso livello" }
        else {
            $pr = $per[$pk]
            if ([int]$pr.Profondita -ne ([int]$r.Profondita - 1)) { Errore "$(Chiave $r): profondita non coerente con il padre" }
            if (-not $r.Cartella.StartsWith($pr.Cartella + '\')) { Errore "$(Chiave $r): la cartella non e dentro quella del padre ($($pr.Cartella))" }
        }
    }
    if (-not (Test-Path (Join-Path $Radice $r.Cartella))) { Avviso "$(Chiave $r): cartella non ancora creata ($($r.Cartella))" }
}
# cicli (catena dei padri)
foreach ($r in $righe) {
    $c = $r; $n = 0
    while (-not [string]::IsNullOrEmpty($c.IdPadre) -and $n -lt 10) { $c = $per['{0}/{1}' -f $c.Livello, $c.IdPadre]; $n++; if ($null -eq $c) { break } }
    if ($n -ge 10) { Errore "$(Chiave $r): ciclo nei padri" }
}
if ($script:Err -gt 0) { Log 'passo 1 terminato: ERRORE, non genero nulla'; Chiudi }
Log "passo 1 terminato: catalogo coerente ($($script:Avv) avvisi)"
if ($SoloControlli) { Chiudi }

Log 'passo 2: generazione dei CODICI_<COD>.MD'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$oggi = Get-Date -Format 'yyyy-MM-dd'
$fatti = 0
foreach ($r in $righe) {
    $dir = Join-Path $Radice $r.Cartella
    if (-not (Test-Path $dir)) { continue }
    $file = Join-Path $dir ("CODICI_{0}.MD" -f $r.Codice)
    if (Test-Path $file) {
        $prima = Get-Content -Path $file -TotalCount 3 -Encoding UTF8
        if (-not ($prima -match 'GENERATO')) { Avviso "$file scritto a mano: non lo tocco"; continue }
    }
    $figli = @($righe | Where-Object { $_.Livello -eq $r.Livello -and $_.IdPadre -eq $r.Codice })
    $padre = $r.IdPadre; if ([string]::IsNullOrEmpty($padre)) { $padre = '(nessuno: progetto)' }
    $db = $r.DatabaseAccess; if ([string]::IsNullOrEmpty($db)) { $db = '(nessuno)' }
    $t = New-Object System.Collections.Generic.List[string]
    $t.Add("# CODICI_$($r.Codice) - $($r.NomeEsteso)")
    $t.Add('')
    $t.Add("> GENERATO da BAT\GENERA_RACCORDI.ps1 il $oggi dal catalogo 03_CODICI\CODICI.csv. Non modificare a mano: si cambia il csv e si rigenera.")
    $t.Add('')
    $t.Add('| Campo | Valore |')
    $t.Add('|---|---|')
    $t.Add("| Codice | $($r.Codice) |")
    $t.Add("| Livello | $($r.Livello) |")
    $t.Add("| Padre | $padre |")
    $t.Add("| Profondita | $($r.Profondita) |")
    $t.Add("| Cartella | $($r.Cartella) |")
    $t.Add("| Crate | $($r.Crate) |")
    $t.Add("| Database Access | $db |")
    $t.Add("| Stato | $($r.Stato) |")
    $t.Add("| Prefisso oggetti Access | P$($r.Livello)_$($r.Codice)_ |")
    $su = '..\' * (($r.Cartella -split '\\').Count)
    $mp = $su + '01_MASTER_PLAN\MASTER_PLAN.html#' + ($r.Cartella -replace '\\', '/')
    $t.Add('| Master plan | [' + $mp + '](' + $mp + ') |')
    $t.Add('')
    if ($figli.Count -gt 0) {
        $t.Add('## Micro contenuti')
        $t.Add('')
        $t.Add('| Codice | Nome | Crate | Stato |')
        $t.Add('|---|---|---|---|')
        foreach ($f in $figli) { $t.Add("| $($f.Codice) | $($f.NomeEsteso) | $($f.Crate) | $($f.Stato) |") }
        $t.Add('')
    }
    $t.Add('## Tabelle e oggetti di servizio')
    $t.Add('')
    $t.Add('Non ancora nel catalogo: le tabelle (`TABELLE`, `COLLEGAMENTI`) e gli oggetti (`OGGETTI`) si riempiono con lo scanner (fase F6).')
    $t.Add('')
    [System.IO.File]::WriteAllText($file, ($t -join "`r`n"), $utf8)
    $fatti++
    Log "scritto $($r.Cartella)\CODICI_$($r.Codice).MD"
}
Log "passo 2 terminato: $fatti raccordi scritti"
Chiudi
