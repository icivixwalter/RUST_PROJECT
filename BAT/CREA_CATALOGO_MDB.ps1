<#
 CREA_CATALOGO_MDB.ps1 - crea 03_CODICI\03_CODICI.mdb dallo schema (03_CODICI\CODICI_SCHEMA.md),
 importa CODICI.csv e verifica che csv e .mdb coincidano.
 - Albero master-detail per nome di cartella (richiesta dell'utente, 2026-12-13): in CODICI i campi NomeCartella (04_CASA, 04_AUTO, ...)
   e CartellaPadre (vuoto per i macro), ricavati dalla colonna Cartella, con la relazione CartellaPadre -> NomeCartella e il
   sottofoglio dati di CODICI su se stesso; la query PROGETTI mostra solo i macro e si apre con il + nei micro e nei sotto-micro.
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\CREA_CATALOGO_MDB.ps1 [-Ricrea]
 - Usa DAO (DAO.DBEngine.120, ACE 64 bit). Il .mdb e' una vista di lavoro: la fonte in git e' CODICI.csv.
 - Se il .mdb esiste e non si passa -Ricrea: non tocca nulla (esito 1).
 - Con -Ricrea il vecchio .mdb NON si cancella: va in SALVATAGGI\03_CODICI_Backup\03_CODICI_<data_ora>.mdb.
 - Log: LOG\CATALOGO\CAT_<data_ora>_LOG.txt e una riga in LOG\NAVIGATORE_<LUOGO>_LOG.MD.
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
$NavLog = & (Join-Path $Radice 'BAT\LUOGO_LOG.ps1') -Radice $Radice   # registro del luogo: LOG\NAVIGATORE_<LUOGO>_LOG.MD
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
    # prima i padri e poi i figli (la relazione CartellaPadre -> NomeCartella lo richiede); dentro lo stesso livello l'ordine del csv
    $tutte = @(Import-Csv -Path $Csv -Delimiter ';' -Encoding UTF8)
    $righe = @(foreach ($d in (@($tutte | ForEach-Object { [int]$_.Profondita }) | Sort-Object -Unique)) { $tutte | Where-Object { [int]$_.Profondita -eq $d } })
    foreach ($r in $righe) {
        # nomi di cartella secondo le regole (NN_CODICE): l'ultima parte della cartella e quella sopra
        $parti = @($r.Cartella -split '\\')
        $r | Add-Member -NotePropertyName NomeCartella -NotePropertyValue $parti[-1]
        $r | Add-Member -NotePropertyName CartellaPadre -NotePropertyValue $(if ($parti.Count -gt 1) { $parti[-2] } else { '' })
    }
    Log "righe nel csv: $($righe.Count)"

    Log 'passo 2: creazione del database (formato Jet 4.0, .mdb)'
    $dbe = New-Object -ComObject DAO.DBEngine.120
    $db  = $dbe.CreateDatabase($Mdb, ';LANGID=0x0410;CP=1252;COUNTRY=0', 64)

    $comuni = 'ID COUNTER CONSTRAINT {0} PRIMARY KEY'
    $coda   = ', ATTIVO BIT, DATA_INS DATETIME, DATA_MOD DATETIME, [NOTE] MEMO'
    $ddl = @(
      ('CREATE TABLE CODICI (' + ($comuni -f 'PK_CODICI') + ', NomeCartella TEXT(20) NOT NULL, CartellaPadre TEXT(20), Codice TEXT(4) NOT NULL, Livello TEXT(2) NOT NULL, IdPadre TEXT(4), Profondita BYTE NOT NULL, NomeEsteso TEXT(100), Cartella TEXT(255), Crate TEXT(64), DatabaseAccess TEXT(100), Stato TEXT(20)' + $coda + ')'),
      'CREATE UNIQUE INDEX UX_CODICI_LIVCOD ON CODICI (Livello, Codice)',
      'CREATE UNIQUE INDEX UX_CODICI_CRATE ON CODICI (Crate)',
      'CREATE UNIQUE INDEX UX_CODICI_CARTELLA ON CODICI (NomeCartella)',
      # albero: il padre per nome di cartella (un campo solo: vuoto per i macro, Access lo accetta; la chiave composta Livello+IdPadre no)
      'ALTER TABLE CODICI ADD CONSTRAINT FK_CODICI_PADRE FOREIGN KEY (CartellaPadre) REFERENCES CODICI (NomeCartella)',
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
    # sottofoglio dati: ogni riga di CODICI si apre con il + sui suoi figli (micro, sotto-micro), per nome di cartella
    function Imposta-Proprieta($oggetto, $nome, $tipo, $valore) {
        # una proprieta' DAO puo' esistere gia' (per esempio Description di una query): si imposta, altrimenti si aggiunge
        $nomi = @($oggetto.Properties | ForEach-Object { $_.Name })
        if ($nomi -contains $nome) { $pr = $oggetto.Properties.Item($nome); $pr.Value = $valore }
        else { $oggetto.Properties.Append($oggetto.CreateProperty($nome, $tipo, $valore)) }
    }
    function Aggiungi-Sottofoglio($oggetto) {
        Imposta-Proprieta $oggetto 'SubdatasheetName' 10 'Table.CODICI'
        Imposta-Proprieta $oggetto 'LinkChildFields' 10 'CartellaPadre'
        Imposta-Proprieta $oggetto 'LinkMasterFields' 10 'NomeCartella'
    }
    Aggiungi-Sottofoglio ($db.TableDefs.Item('CODICI'))
    # query PROGETTI: solo i macro (senza padre), da cui si scende con il + nei micro
    $qd = $db.CreateQueryDef('PROGETTI', 'SELECT NomeCartella, NomeEsteso, Codice, Livello, Cartella, Crate, Stato, DatabaseAccess, CartellaPadre FROM CODICI WHERE CartellaPadre IS NULL ORDER BY NomeCartella')
    Aggiungi-Sottofoglio $qd
    Imposta-Proprieta $qd 'Description' 10 ('Albero dei progetti: i macro; con il + si aprono i micro e i sotto-micro (per nome di cartella).')
    Log 'passo 2 terminato: 5 tabelle, indici unici, relazioni, albero per cartella (relazione e sottofogli) e query PROGETTI creati'

    Log 'passo 3: importazione di CODICI.csv in CODICI'
    $ora = Get-Date
    $rs = $db.OpenRecordset('CODICI', 2)
    foreach ($r in $righe) {
        $rs.AddNew()
        foreach ($c in 'NomeCartella','CartellaPadre','Codice','Livello','IdPadre','NomeEsteso','Cartella','Crate','DatabaseAccess','Stato') {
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
        foreach ($c in 'NomeCartella','CartellaPadre','Codice','Livello','IdPadre','Profondita','NomeEsteso','Cartella','Crate','DatabaseAccess','Stato') {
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

    Log 'passo 5: verifica dell''albero (ogni padre esiste, la query PROGETTI elenca i macro)'
    $rs = $db.OpenRecordset('SELECT COUNT(*) AS N FROM CODICI AS F LEFT JOIN CODICI AS P ON F.CartellaPadre = P.NomeCartella WHERE F.CartellaPadre IS NOT NULL AND P.NomeCartella IS NULL', 4)
    $orfani = [int]$rs.Fields.Item('N').Value; $rs.Close()
    if ($orfani -gt 0) { Log "passo 5 terminato: ERRORE, $orfani righe con un padre inesistente"; Chiudi 2 'ERRORE' }
    $rs = $db.OpenRecordset('SELECT * FROM PROGETTI', 4); $macro = @()
    while (-not $rs.EOF) { $macro += [string]$rs.Fields.Item('NomeCartella').Value; $rs.MoveNext() }
    $rs.Close()
    Log ("passo 5 terminato: OK, {0} progetti (macro): {1}" -f $macro.Count, ($macro -join ', '))
    $db.Close(); $db = $null
    Chiudi 0 'OK'
}
catch {
    Log ("ERRORE (riga {0}): {1}" -f $_.InvocationInfo.ScriptLineNumber, $_.Exception.Message)
    if ($db) { try { $db.Close() } catch {} }
    Chiudi 2 'ERRORE'
}
