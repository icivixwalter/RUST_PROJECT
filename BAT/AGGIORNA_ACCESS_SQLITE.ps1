<#
 AGGIORNA_ACCESS_SQLITE.ps1 - aggiorna i database SQLite dei macro dai database Access dei loro micro (Access ---> SQLite).
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\AGGIORNA_ACCESS_SQLITE.ps1 [-Micro ANAG]
   senza -Micro   RICOGNIZIONE di tutti i micro del catalogo: non scrive nessun database.
   -Micro <COD>   COPIA del micro, se ha il file SQLITE_COPIA.csv nella sua cartella; altrimenti la sua ricognizione.
 Si avvia dal navigatore (K 7) e dal programma generale (menu a sinistra, SERVIZI > AGGIORNA ACCESS -> SQLITE).
 Regola: 97_REGOLE\REGOLE.md, regola 6.7 (Sincronizzazione Access -> SQLite).
 COPIA: SQLITE_COPIA.csv del micro (colonne TabellaSQLite;Origine;TabellaAccess) dice quali tabelle Access vanno in
   quali tabelle del database del macro, 50_SQLI\DATI\<NN>_<MACRO>.sqlite (un database per macro). Le tabelle Access si
   leggono con DAO in SOLA LETTURA; la scrittura in SQLite la fa BAT\AGGIORNA_ACCESS_SQLITE.py, in una sola transazione:
   record nuovi inseriti, diversi aggiornati, tolti in Access segnati ATTIVO = 0 (regola d'oro 7), controllo finale.
 Log: LOG\SQLITE\SQL_<data_ora>_LOG.txt. Uscita: 0 fatto, 2 errore.
#>
param([string]$Micro = '')
$ErrorActionPreference = 'Stop'
$Radice = Split-Path -Parent $PSScriptRoot
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\SQLITE'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "SQL_${Stamp}_LOG.txt"
# scrive una riga a video e nel log
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }

# tipo SQLite di un campo DAO (Field.Type); $null = campo binario, che non si copia
function Tipo-Sqlite([int]$t) {
    switch ($t) {
        { $_ -in 1, 2, 3, 4, 16 } { return 'INTEGER' }   # Si/No, Byte, Integer, Long, BigInt
        { $_ -in 5, 6, 7, 20 }    { return 'REAL' }      # Currency, Single, Double, Decimal
        { $_ -in 8, 10, 12, 15 }  { return 'TEXT' }      # Data (testo ISO), Testo, Memo, GUID
        default                   { return $null }       # Binary, LongBinary (OLE, allegati)
    }
}
# valore di un campo DAO pronto per il JSON: date in testo ISO (AAAA-MM-GG, con l'ora solo se c'e')
function Valore($v) {
    if ($v -is [datetime]) {
        if ($v.TimeOfDay.Ticks -eq 0) { return $v.ToString('yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture) }
        return $v.ToString('yyyy-MM-dd HH:mm:ss', [Globalization.CultureInfo]::InvariantCulture)
    }
    if ($v -is [System.DBNull]) { return $null }
    return $v
}

# legge con DAO, in sola lettura, una tabella Access: campi, chiave primaria e righe
function Leggi-Tabella($dbe, $file, $tabAccess, $tabSqlite) {
    $db = $dbe.OpenDatabase($file, $false, $true)
    try {
        $td = $db.TableDefs | Where-Object { $_.Name -eq $tabAccess }
        if (-not $td) { throw "tabella $tabAccess non trovata in $file" }
        $chiave = @($td.Indexes | Where-Object { $_.Primary } | ForEach-Object { $_.Fields | ForEach-Object { $_.Name } })
        $campi = New-Object System.Collections.ArrayList
        foreach ($f in $td.Fields) {
            $tipo = Tipo-Sqlite $f.Type
            if ($tipo) { [void]$campi.Add([ordered]@{ nome = $f.Name; tipo = $tipo }) }
            else { Log ("        AVVISO: {0}.{1} e' un campo binario, non si copia" -f $tabAccess, $f.Name) }
        }
        $righe = New-Object System.Collections.ArrayList
        $rs = $db.OpenRecordset("SELECT * FROM [$tabAccess]", 4)   # 4 = dbOpenSnapshot, sola lettura
        while (-not $rs.EOF) {
            $r = [ordered]@{}
            foreach ($c in $campi) { $r[$c.nome] = Valore $rs.Fields.Item($c.nome).Value }
            [void]$righe.Add($r); $rs.MoveNext()
        }
        $rs.Close()
        return [ordered]@{ tabella = $tabSqlite; chiave = $chiave; campi = $campi; righe = $righe }
    } finally { $db.Close() }
}

# COPIA di un micro secondo il suo SQLITE_COPIA.csv; restituisce il codice di uscita
function Copia-Micro($r, $csvCopia) {
    $macro  = ($r.Cartella -split '\\')[0]
    $sqlite = Join-Path $Radice "50_SQLI\DATI\$macro.sqlite"
    Log ("COPIA del micro {0} ({1}) nel database del macro: 50_SQLI\DATI\{2}.sqlite" -f $r.Codice, $r.Cartella, $macro)
    $py = Get-Command python -ErrorAction SilentlyContinue
    if (-not $py) { throw 'python non trovato: serve per scrivere in SQLite (BAT\AGGIORNA_ACCESS_SQLITE.py)' }
    $mappa = @(Import-Csv -LiteralPath $csvCopia -Delimiter ';' -Encoding UTF8)
    if ($mappa.Count -eq 0) { throw "nessuna tabella in $csvCopia" }
    $dbe = New-Object -ComObject DAO.DBEngine.120
    $tabelle = New-Object System.Collections.ArrayList
    foreach ($m in $mappa) {
        $file = Join-Path $Radice $m.Origine
        if (-not (Test-Path -LiteralPath $file)) { throw "database Access mancante: $($m.Origine)" }   # R5: controllo prima dell'uso
        $t = Leggi-Tabella $dbe $file $m.TabellaAccess $m.TabellaSQLite
        Log ("  letta {0,-28} da {1} ({2} righe, chiave {3})" -f $m.TabellaAccess, (Split-Path -Leaf $file), $t.righe.Count, ($t.chiave -join '+'))
        [void]$tabelle.Add($t)
    }
    # passaggio a Python con un file JSON temporaneo (contiene dati: si toglie subito dopo)
    $json = Join-Path $env:TEMP "AGGIORNA_SQLITE_$Stamp.json"
    $testo = ConvertTo-Json -InputObject ([ordered]@{ tabelle = $tabelle }) -Depth 6 -Compress
    [IO.File]::WriteAllText($json, $testo, (New-Object Text.UTF8Encoding $false))
    try {
        $prefisso = '{0}_{1}_' -f $r.Livello, $r.Codice
        & $py.Source (Join-Path $PSScriptRoot 'AGGIORNA_ACCESS_SQLITE.py') $json $sqlite $prefisso | ForEach-Object { Log $_ }
        $rc = $LASTEXITCODE
    } finally { Remove-Item -LiteralPath $json -Force -ErrorAction SilentlyContinue }
    return $rc
}

$rc = 0
try {
    Log '=============== AGGIORNA ACCESS ---> SQLITE ==============='
    $csv = Join-Path $Radice '03_CODICI\CODICI.csv'
    if (-not (Test-Path -LiteralPath $csv)) { throw "catalogo non trovato: $csv" }
    $righe = Import-Csv -LiteralPath $csv -Delimiter ';' -Encoding UTF8 | Where-Object { [int]$_.Profondita -ge 2 }
    if ($Micro) { $righe = @($righe | Where-Object { $_.Codice -eq $Micro }) }
    if (-not $righe) { throw "nessun micro nel catalogo$(if ($Micro) { " con codice $Micro" })" }

    # un solo micro con SQLITE_COPIA.csv: copia
    if ($Micro) {
        $csvCopia = Join-Path (Join-Path $Radice $righe[0].Cartella) 'SQLITE_COPIA.csv'
        if (Test-Path -LiteralPath $csvCopia) {
            $rc = Copia-Micro $righe[0] $csvCopia
            Log $(if ($rc -eq 0) { 'ESITO: OK (copia fatta e controllata)' } else { 'ESITO: ERRORE (nessuna modifica salvata)' })
            Log "log: $Log"
            exit $rc
        }
        Log "il micro $Micro non ha SQLITE_COPIA.csv: solo ricognizione"
    }

    # ricognizione: non scrive niente
    Log 'RICOGNIZIONE: nessun database viene scritto.'
    $pronti = 0
    foreach ($r in $righe) {
        $cartella = Join-Path $Radice $r.Cartella
        $sqlite   = Join-Path $Radice ("50_SQLI\DATI\{0}.sqlite" -f ($r.Cartella -split '\\')[0])
        $csvCopia = Join-Path $cartella 'SQLITE_COPIA.csv'
        if (Test-Path -LiteralPath $csvCopia) {
            $pronti++
            Log ("{0,-5} {1,-28} COPIA PRONTA: -Micro {0} ({2} tabelle in SQLITE_COPIA.csv)" -f $r.Codice, $r.Cartella, @(Import-Csv -LiteralPath $csvCopia -Delimiter ';').Count)
            continue
        }
        $mdbDir = Join-Path $cartella 'MDB'
        $mdb    = @(if (Test-Path -LiteralPath $mdbDir) {
            Get-ChildItem -LiteralPath $mdbDir -File | Where-Object { $_.Extension -in '.mdb', '.accdb' -and $_.Name -notmatch '_BAK_' } })
        $haSqlite = Test-Path -LiteralPath $sqlite
        if ($mdb.Count -eq 0 -and -not $haSqlite) { continue }
        $cosa = if ($mdb.Count -gt 0) { 'DA PREPARARE (c''e'' Access; manca SQLITE_COPIA.csv)' } else { 'SOLO SQLITE (nessun .mdb da cui aggiornare)' }
        Log ("{0,-5} {1,-28} {2}" -f $r.Codice, $r.Cartella, $cosa)
        foreach ($f in $mdb) { Log ("        Access: {0}  ({1:N0} KB)" -f $f.Name, ($f.Length / 1KB)) }
        if ($haSqlite) { Log ("        SQLite: {0}" -f (Split-Path -Leaf $sqlite)) }
    }
    Log "micro con la copia pronta: $pronti"
    Log 'ESITO: RICOGNIZIONE FATTA'
} catch {
    $rc = 2
    Log "ERRORE: $($_.Exception.Message)"
    Log 'ESITO: ERRORE'
}
Log "log: $Log"
exit $rc
