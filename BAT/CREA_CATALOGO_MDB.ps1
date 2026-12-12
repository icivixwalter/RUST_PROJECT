<#
 CREA_CATALOGO_MDB.ps1 - crea 03_CODICI\03_CODICI.mdb dallo schema (03_CODICI\CODICI_SCHEMA.md),
 importa CODICI.csv e verifica che csv e .mdb coincidano.
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\CREA_CATALOGO_MDB.ps1 [-Ricrea]
 - Usa DAO (DAO.DBEngine.120, ACE 64 bit). Il .mdb e' una vista di lavoro: la fonte in git e' CODICI.csv.
 - Se il .mdb esiste e non si passa -Ricrea: non tocca nulla (esito 1).
 - Con -Ricrea il vecchio .mdb NON si cancella: va in SALVATAGGI\03_CODICI_Backup\03_CODICI_<data_ora>.mdb.
 - Log: LOG\CATALOGO\CAT_<data_ora>_LOG.txt e una riga in LOG\NAVIGATORE_LOG.txt.
 - Uscita: 0 OK, 1 avviso o nulla da fare, 2 errore.
#>
param([switch]$Ricrea)
$ErrorActionPreference = 'Stop'
$Radice = Split-Path -Parent $PSScriptRoot
$Cat    = Join-Path $Radice '03_CODICI'
$Csv    = Join-Path $Cat 'CODICI.csv'
$Mdb    = Join-Path $Cat '03_CODICI.mdb'
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\CATALOGO'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "CAT_${Stamp}_LOG.txt"
$NavLog = Join-Path $Radice 'LOG\NAVIGATORE_LOG.txt'
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }
function Chiudi($rc, $esito) {
    Log "ESITO: $esito"
    Add-Content -Path $NavLog -Value ('{0} CREA_CATALOGO_MDB esito={1} log={2}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $rc, $Log) -Encoding UTF8
    exit $rc
}
Log '=============== CREA CATALOGO MDB ==============='
Log "Radice: $Radice"
Log "Csv   : $Csv"
Log "Mdb   : $Mdb"
$db = $null
try {
    Log 'passo 1: controlli iniziali'
    if (-not (Test-Path $Csv)) { Log 'ERRORE: CODICI.csv non trovato'; Chiudi 2 'ERRORE' }
    if (Test-Path $Mdb) {
        if (-not $Ricrea) { Log 'Il .mdb esiste gia'': non tocco nulla (usa -Ricrea per rigenerarlo, il vecchio va in SALVATAGGI)'; Chiudi 1 'NIENTE DA FARE' }
        $bk = Join-Path $Radice 'SALVATAGGI\03_CODICI_Backup'
        New-Item -ItemType Directory -Force -Path $bk | Out-Null
        $dest = Join-Path $bk "03_CODICI_$Stamp.mdb"
        Move-Item -Path $Mdb -Destination $dest
        Log "vecchio .mdb spostato in $dest"
    }
    $righe = @(Import-Csv -Path $Csv -Delimiter ';' -Encoding UTF8)
    Log "righe nel csv: $($righe.Count)"

    Log 'passo 2: creazione del database (formato Jet 4.0, .mdb)'
    $dbe = New-Object -ComObject DAO.DBEngine.120
    $db  = $dbe.CreateDatabase($Mdb, ';LANGID=0x0410;CP=1252;COUNTRY=0', 64)

    $comuni = 'ID COUNTER CONSTRAINT {0} PRIMARY KEY'
    $coda   = ', ATTIVO BIT, DATA_INS DATETIME, DATA_MOD DATETIME, [NOTE] MEMO'
    $ddl = @(
      ('CREATE TABLE CODICI (' + ($comuni -f 'PK_CODICI') + ', Codice TEXT(4) NOT NULL, Livello TEXT(2) NOT NULL, IdPadre TEXT(4), Profondita BYTE NOT NULL, NomeEsteso TEXT(100), Cartella TEXT(255), Crate TEXT(64), DatabaseAccess TEXT(100), Stato TEXT(20)' + $coda + ')'),
      'CREATE UNIQUE INDEX UX_CODICI_LIVCOD ON CODICI (Livello, Codice)',
      'CREATE UNIQUE INDEX UX_CODICI_CRATE ON CODICI (Crate)',
      # nessuna relazione sul padre: con IdPadre vuoto (macro) Access rifiuta la chiave composta; il padre si controlla in GENERA_RACCORDI.ps1
      ('CREATE TABLE TABELLE (' + ($comuni -f 'PK_TABELLE') + ', Livello TEXT(2) NOT NULL, Codice TEXT(4) NOT NULL, NumTab BYTE NOT NULL, NomeCompleto TEXT(64) NOT NULL, Madre BIT' + $coda + ')'),
      'CREATE UNIQUE INDEX UX_TABELLE_LCN ON TABELLE (Livello, Codice, NumTab)',
      'CREATE UNIQUE INDEX UX_TABELLE_NOME ON TABELLE (NomeCompleto)',
      'ALTER TABLE TABELLE ADD CONSTRAINT FK_TABELLE_CODICI FOREIGN KEY (Livello, Codice) REFERENCES CODICI (Livello, Codice)',
      ('CREATE TABLE COLLEGAMENTI (' + ($comuni -f 'PK_COLLEGAMENTI') + ', LivelloUsa TEXT(2) NOT NULL, CodiceUsa TEXT(4) NOT NULL, Tabella TEXT(64) NOT NULL, Proprietario TEXT(4)' + $coda + ')'),
      'CREATE UNIQUE INDEX UX_COLLEG ON COLLEGAMENTI (LivelloUsa, CodiceUsa, Tabella)',
      'ALTER TABLE COLLEGAMENTI ADD CONSTRAINT FK_COLLEG_USA FOREIGN KEY (LivelloUsa, CodiceUsa) REFERENCES CODICI (Livello, Codice)',
      'ALTER TABLE COLLEGAMENTI ADD CONSTRAINT FK_COLLEG_TAB FOREIGN KEY (Tabella) REFERENCES TABELLE (NomeCompleto)',
      ('CREATE TABLE OGGETTI (' + ($comuni -f 'PK_OGGETTI') + ', NomeCompleto TEXT(64) NOT NULL, Livello TEXT(2) NOT NULL, Codice TEXT(4) NOT NULL, NumTab BYTE, Tipo TEXT(10), DatabaseAccess TEXT(100), Conforme BIT, Motivo TEXT(255)' + $coda + ')'),
      'CREATE UNIQUE INDEX UX_OGGETTI_NOME ON OGGETTI (NomeCompleto)',
      'ALTER TABLE OGGETTI ADD CONSTRAINT FK_OGGETTI_CODICI FOREIGN KEY (Livello, Codice) REFERENCES CODICI (Livello, Codice)',
      ('CREATE TABLE MENU_VOCI (' + ($comuni -f 'PK_MENU_VOCI') + ', Livello TEXT(2) NOT NULL, Codice TEXT(4) NOT NULL, Numero BYTE NOT NULL, Voce TEXT(100), Destinazione TEXT(64), Visibile BIT' + $coda + ')'),
      'CREATE UNIQUE INDEX UX_MENU ON MENU_VOCI (Livello, Codice, Numero)',
      'ALTER TABLE MENU_VOCI ADD CONSTRAINT FK_MENU_CODICI FOREIGN KEY (Livello, Codice) REFERENCES CODICI (Livello, Codice)'
    )
    foreach ($s in $ddl) { $db.Execute($s) }
    $desc = @{
      CODICI       = 'Catalogo dei codici: progetti, micro e sotto-micro. Identita (Livello, Codice). Fonte in git: CODICI.csv.'
      TABELLE      = 'Tabella madre e tabelle proprie di ogni micro (nome completo P<NN>_<MICR>_TB<NN>_<NOME>).'
      COLLEGAMENTI = 'Tabelle collegate: quale micro usa quale tabella e chi ne e il proprietario.'
      OGGETTI      = 'Oggetti Access trovati dallo scanner (DAO) con esito del controllo dei nomi.'
      MENU_VOCI    = 'Voci di menu per progetto e micro (modello TB40).'
    }
    foreach ($k in $desc.Keys) {
        $td = $db.TableDefs.Item($k)
        $p  = $td.CreateProperty('Description', 10, $desc[$k])
        $td.Properties.Append($p)
    }
    Log 'passo 2 terminato: 5 tabelle, indici unici e relazioni creati'

    Log 'passo 3: importazione di CODICI.csv in CODICI'
    $ora = Get-Date
    $rs = $db.OpenRecordset('CODICI', 2)
    foreach ($r in $righe) {
        $rs.AddNew()
        foreach ($c in 'Codice','Livello','IdPadre','NomeEsteso','Cartella','Crate','DatabaseAccess','Stato') {
            if ([string]::IsNullOrEmpty($r.$c)) { $rs.Fields.Item($c).Value = $null } else { $rs.Fields.Item($c).Value = [string]$r.$c }
        }
        $rs.Fields.Item('Profondita').Value = [byte]$r.Profondita
        $rs.Fields.Item('ATTIVO').Value     = $true
        $rs.Fields.Item('DATA_INS').Value   = $ora
        $rs.Fields.Item('DATA_MOD').Value   = $ora
        $rs.Update()
    }
    $rs.Close()
    Log "passo 3 terminato: importate $($righe.Count) righe"

    Log 'passo 4: verifica csv = mdb (riga per riga)'
    $rs = $db.OpenRecordset('SELECT * FROM CODICI ORDER BY ID', 4)
    $n = 0; $diff = 0
    foreach ($r in $righe) {
        if ($rs.EOF) { Log "DIFFERENZA: nel mdb mancano righe dopo $($r.Codice)"; $diff++; break }
        foreach ($c in 'Codice','Livello','IdPadre','Profondita','NomeEsteso','Cartella','Crate','DatabaseAccess','Stato') {
            $v = $rs.Fields.Item($c).Value; if ($null -eq $v) { $v = '' }
            if ([string]$v -ne [string]$r.$c) { Log "DIFFERENZA riga $($r.Codice) campo ${c}: csv='$($r.$c)' mdb='$v'"; $diff++ }
        }
        $rs.MoveNext(); $n++
    }
    $extra = (-not $rs.EOF)
    $rs.Close()
    if ($extra) { Log 'DIFFERENZA: il mdb ha righe in piu (altre)'; $diff++ }
    if ($diff -gt 0) { Log "passo 4 terminato: ERRORE, $diff differenze"; Chiudi 2 'ERRORE' }
    Log "passo 4 terminato: OK, $n righe coincidono"
    $db.Close(); $db = $null
    Chiudi 0 'OK'
}
catch {
    Log ("ERRORE: " + $_.Exception.Message)
    if ($db) { try { $db.Close() } catch {} }
    Chiudi 2 'ERRORE'
}
