<#
 RICOLLEGA_MDB.ps1 - riporta le tabelle collegate dei database Access di un macro dentro il macro stesso.
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\RICOLLEGA_MDB.ps1 -Cartella 05_COND [-Prova] [-TogliRotti]
         [-Alias 'VECCHIO=NUOVO,...'] [-Indizi 'PAROLA=MICR,...']
   -Cartella    il macro (per esempio 05_COND): si leggono i .mdb/.accdb delle sue cartelle MDB (i file *_BAK_* no).
   -Prova       non modifica nulla: scrive solo cosa farebbe.
   -TogliRotti  toglie i collegamenti la cui tabella d'origine non esiste in nessun database del macro (senza: restano e si segnalano).
   -Alias       tabella d'origine rinominata: il collegamento VECCHIO punta alla tabella NUOVO (il nome locale non cambia).
   -Indizi      se la stessa tabella sta in piu' database: la PAROLA nel percorso vecchio indica il micro da preferire.
 Regola (97_REGOLE\REGOLE.md, capitolo 5 ACCESS): ogni collegamento punta al proprietario della tabella, dentro il macro. Proprietario = il
   database del macro in cui la tabella e' locale. Se ce n'e' piu' d'uno vince l'indizio, poi il nome del file piu' simile.
 Log: LOG\RICOLLEGA_MDB\RIC_<data_ora>_LOG.txt e una riga in LOG\NAVIGATORE_<LUOGO>_LOG.MD. Uscita: 0 tutto collegato, 1 restano rotti, 2 errore.
#>
param([Parameter(Mandatory = $true)][string]$Cartella, [switch]$Prova, [switch]$TogliRotti, [string]$Alias = '', [string]$Indizi = '')
$ErrorActionPreference = 'Stop'
$Radice = Split-Path -Parent $PSScriptRoot
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\RICOLLEGA_MDB'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "RIC_${Stamp}_LOG.txt"
$NavLog = & (Join-Path $Radice 'BAT\LUOGO_LOG.ps1') -Radice $Radice   # registro del luogo: LOG\NAVIGATORE_<LUOGO>_LOG.MD
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }

# Coppie 'A=B,C=D' -> dizionario senza distinzione di maiuscole (Access non le distingue)
function Coppie($testo) {
    $d = @{}
    foreach ($c in ($testo -split ',')) { if ($c -match '^\s*(.+?)\s*=\s*(.+?)\s*$') { $d[$Matches[1].ToLower()] = $Matches[2] } }
    return $d
}
# Parti di un nome di file (senza estensione), per misurare quanto due file si somigliano
function Parti($nome) { return @(([IO.Path]::GetFileNameWithoutExtension($nome).ToUpper() -split '[^A-Z0-9]+') | Where-Object { $_ }) }
# Micro di un database: la cartella sopra MDB (05_COND\05_ANAG\MDB\x.mdb -> ANAG)
function Micro($file) { return ((Split-Path -Leaf (Split-Path -Parent (Split-Path -Parent $file))) -replace '^\d\d_', '') }

$rc = 0; $rotti = 0
try {
    Log '=============== RICOLLEGA MDB ==============='
    $Macro = if ([IO.Path]::IsPathRooted($Cartella)) { $Cartella } else { Join-Path $Radice $Cartella }
    if (-not (Test-Path -LiteralPath $Macro)) { throw "cartella non trovata: $Macro" }
    Log "macro: $Macro  prova: $Prova  togli rotti: $TogliRotti"
    $mAlias = Coppie $Alias; $mIndizi = Coppie $Indizi
    $files = @(Get-ChildItem -LiteralPath $Macro -Recurse -File |
        Where-Object { $_.Extension -in '.mdb', '.accdb' -and $_.Directory.Name -eq 'MDB' -and $_.Name -notmatch '_BAK_' } | ForEach-Object { $_.FullName })
    Log "database trovati: $($files.Count)"
    $dbe = New-Object -ComObject DAO.DBEngine.120

    # passo 1: chi e' proprietario di quale tabella (tabelle locali), letto in sola lettura
    $prop = @{}
    foreach ($f in $files) {
        $db = $dbe.OpenDatabase($f, $false, $true)
        foreach ($t in $db.TableDefs) {
            if ($t.Connect -or $t.Name -like 'MSys*' -or $t.Name -like '~*') { continue }
            $k = $t.Name.ToLower(); if (-not $prop.ContainsKey($k)) { $prop[$k] = @() }
            $prop[$k] += [pscustomobject]@{ File = $f; Nome = $t.Name; Micro = (Micro $f) }
        }
        $db.Close()
    }
    Log "tabelle locali nel macro: $($prop.Count)"

    # passo 2: ogni collegamento verso il suo proprietario
    foreach ($f in $files) {
        Log "--- $([IO.Path]::GetFileName($f))"
        $db = $dbe.OpenDatabase($f, $false, [bool]$Prova)
        $collegate = @($db.TableDefs | Where-Object { $_.Connect -like ';DATABASE=*' } | ForEach-Object { $_.Name })
        foreach ($n in $collegate) {
            $t = $db.TableDefs($n); $orig = $t.SourceTableName; $conn = $t.Connect
            $vecchio = ($conn -replace '^.*DATABASE=', '') -replace ';.*$', ''
            $cerca = if ($mAlias.ContainsKey($orig.ToLower())) { $mAlias[$orig.ToLower()] } else { $orig }
            $cand = @($prop[$cerca.ToLower()] | Where-Object { $_ -and $_.File -ne $f })
            if ($cand.Count -eq 0) {
                $rotti++
                if ($TogliRotti -and -not $Prova) { $db.TableDefs.Delete($n); Log "TOLTO  $n (origine $orig non esiste nel macro; era $vecchio)" }
                else { Log "ROTTO  $n (origine $orig non esiste nel macro; era $vecchio)" }
                continue
            }
            # punteggio: indizio del micro nel percorso vecchio, poi parti del nome di file in comune, poi stesso micro
            $micVecchio = ''
            foreach ($p in ($vecchio.ToUpper() -split '[\\_.]')) { if ($mIndizi.ContainsKey($p.ToLower())) { $micVecchio = $mIndizi[$p.ToLower()] } }
            $pv = Parti $vecchio
            $scelto = $cand | Sort-Object -Descending -Property `
                @{ Expression = { if ($_.Micro -eq $micVecchio) { 1 } else { 0 } } },
                @{ Expression = { @(Parti $_.File | Where-Object { $pv -contains $_ }).Count } },
                @{ Expression = { if ($_.Micro -eq (Micro $f)) { 1 } else { 0 } } } | Select-Object -First 1
            if ($vecchio -ieq $scelto.File -and $orig -ieq $scelto.Nome) { continue }   # gia' giusto
            $nuovoConn = $conn -replace 'DATABASE=[^;]*', ('DATABASE=' + $scelto.File)
            $dove = $scelto.File.Substring($Macro.Length + 1)
            if ($Prova) { Log "PROVA  $n -> $dove : $($scelto.Nome)"; continue }
            if ($orig -ieq $scelto.Nome) {
                $t.Connect = $nuovoConn; $t.RefreshLink()
            } else {
                # origine rinominata: SourceTableName non si cambia su un collegamento esistente, si ricrea con lo stesso nome locale
                $db.TableDefs.Delete($n)
                $nt = $db.CreateTableDef($n); $nt.Connect = $nuovoConn; $nt.SourceTableName = $scelto.Nome
                $db.TableDefs.Append($nt)
            }
            Log "OK     $n -> $dove : $($scelto.Nome)"
        }
        $db.Close()
    }
    if ($rotti -gt 0) { $rc = 1 }
    Log "collegamenti senza origine nel macro: $rotti"
} catch {
    $rc = 2; Log "ERRORE: $($_.Exception.Message)"
}
Log "ESITO: $rc"
Add-Content -Path $NavLog -Value ('{0} RICOLLEGA_MDB esito={1} log={2}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $rc, $Log) -Encoding UTF8
exit $rc

