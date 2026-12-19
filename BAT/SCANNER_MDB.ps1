<#
 SCANNER_MDB.ps1 - inventario degli oggetti di un database Access (.mdb) e controllo dei nomi. NON modifica il database.
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\SCANNER_MDB.ps1 -Mdb <file.mdb> [-Csv <file.csv>] [-Riempi]
   -Mdb     il database da leggere. Si lavora su una COPIA in %TEMP% (aprire un .mdb con Access lo modifica), in sola lettura.
   -Csv     dove scrivere l'inventario; predefinito 03_CODICI\OGGETTI\OGGETTI_<nome del mdb>.csv (un file per database, in git).
   -Riempi  dopo la scansione sostituisce in 03_CODICI\03_CODICI.mdb, tabella OGGETTI, le righe di questo database.
   -FileCatalogo  altro file .mdb al posto di 03_CODICI.mdb per -Riempi (per le prove).
 Si legge con DAO (DAO.DBEngine.120, ACE 64 bit): MSysObjects non e' leggibile via ODBC (97_REGOLE\REGOLE.md, capitolo 5 ACCESS).
 Oggetti letti: tabelle (Tbl), tabelle collegate (Lnk), query (QrySlc QryUpd QryIns QryDlt), form (Frm), report (Rpt),
   macro (Mcr), moduli (Mdl, Cls se il nome ha _Cls_). Ignorati: ~sq_*, ~TMP*, tabelle di sistema (MSys + lettera, senza underscore).
 Controllo dei nomi (97_REGOLE\REGOLE.md, capitolo 4 NOMI e 97_REGOLE\REGOLE.md, capitolo 5 ACCESS): schema P<NN>_<MICR>_TB<NN>_..., massimo 64 caratteri, caratteri vietati
   (spazi, accenti, - . ! [ ], separatori decorativi), date e _OLD, "Copia di", prefisso ZZ_, codice (livello, micro) in catalogo,
   tipo nel nome uguale al tipo reale, Description presente, collegamento non rotto, nome collegato uguale all'origine.
   Gli oggetti fuori regola finiscono nell'elenco e nella colonna Motivo: NON si correggono da soli.
 Log: LOG\SCANNER\SCN_<data_ora>_LOG.txt e una riga in LOG\NAVIGATORE_<LUOGO>_LOG.MD. Uscita: 0 tutto conforme, 1 oggetti fuori schema o avvisi, 2 errore.
#>
param([Parameter(Mandatory = $true)][string]$Mdb, [string]$Csv = '', [switch]$Riempi, [string]$FileCatalogo = '')
$ErrorActionPreference = 'Stop'
$Radice = Split-Path -Parent $PSScriptRoot
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\SCANNER'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "SCN_${Stamp}_LOG.txt"
$NavLog = & (Join-Path $Radice 'BAT\LUOGO_LOG.ps1') -Radice $Radice   # registro del luogo: LOG\NAVIGATORE_<LUOGO>_LOG.MD
$script:Avv = 0
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }
function Avviso($m) { $script:Avv++; Log "AVVISO: $m" }
function Chiudi($rc, $esito) {
    if ($script:db) { try { $script:db.Close() } catch {} }
    if ($script:copia -and (Test-Path -LiteralPath $script:copia)) { try { Remove-Item -LiteralPath $script:copia -Force } catch {} }   # la copia in %TEMP% e' mia: la tolgo
    Log "ESITO: $esito"
    Add-Content -Path $NavLog -Value ('{0} SCANNER_MDB esito={1} log={2}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $rc, $Log) -Encoding UTF8
    exit $rc
}
$TipiNome = 'QrySlc|QryUpd|QryIns|QryDlt|Frm|Rpt|Mcr|Mdl|Cls|Srv'

function Proprieta($oggetto, $nome) {   # valore di una proprieta DAO, '' se manca (Description compare solo se impostata)
    try { $v = $oggetto.Properties.Item($nome).Value; if ($null -eq $v) { return '' } return [string]$v } catch { return '' }
}
function Tipo-Query($t) {               # QueryDef.Type -> tipo dello schema dei nomi
    switch ([int]$t) { 0 { 'QrySlc' } 16 { 'QrySlc' } 128 { 'QrySlc' } 32 { 'QryDlt' } 48 { 'QryUpd' } 64 { 'QryIns' } 80 { 'QryIns' } default { 'Qry?' } }
}

# ---------------------------------------------------------------- controllo dei nomi (una funzione per tutti i tipi)
function Controlla-Nome($nome, $tipo, $descrizione) {
    $m = New-Object System.Collections.Generic.List[string]
    if ($nome.Length -gt 64) { $m.Add("nome di $($nome.Length) caratteri (massimo 64)") }
    if ($nome -match '\s') { $m.Add('contiene spazi') }
    if ($nome -match '[^\x00-\x7F]') { $m.Add('contiene accenti o caratteri non ASCII') }
    if ($nome -match '[^A-Za-z0-9_]' -and $nome -notmatch '\s' -and $nome -notmatch '[^\x00-\x7F]') { $m.Add("caratteri vietati: $((($nome.ToCharArray() | Where-Object { $_ -notmatch '[A-Za-z0-9_]' } | Select-Object -Unique) -join ' '))") }
    elseif ($nome -match '[-.!\[\]]') { $m.Add('caratteri vietati (- . ! [ ])') }
    if ($nome -match '[}{@=~]{2,}|_{4,}|-{3,}') { $m.Add('separatore decorativo') }
    if ($nome -match '(?i)_OLD(_|$)|(19|20)\d\d[_-]?\d\d[_-]?\d\d') { $m.Add('data o _OLD nel nome (le versioni stanno in git)') }
    if ($nome -match '(?i)^Copia di|^Copy of') { $m.Add('oggetto "Copia di"') }
    if ($nome -cmatch '^ZZ_') { $m.Add('oggetto di prova ZZ_ (mai nella versione consegnata)') }
    $niv = ''; $cod = ''; $num = ''
    if ($nome -cmatch '^P(\d\d)_([A-Z0-9]{3,4})_') {
        $niv = $Matches[1]; $cod = $Matches[2]
        if (-not $catalogo.ContainsKey("$niv/$cod")) { $m.Add("codice $niv/$cod non in catalogo") }
        if ($nome -cmatch '_TB(\d\d)_') { $num = [string][int]$Matches[1] }
        if ($tipo -in @('Tbl', 'Lnk')) {
            if ($nome -cnotmatch '^P\d\d_[A-Z0-9]{3,4}_TB\d\d_[A-Z0-9_]+$') { $m.Add('tabella fuori schema P<NN>_<MICR>_TB<NN>_<NOME> (nome in maiuscolo)') }
        } else {
            if ($nome -cnotmatch "^P\d\d_[A-Z0-9]{3,4}_TB\d\d_($TipiNome)_\d\d_[A-Za-z0-9_]+$") { $m.Add('oggetto fuori schema P<NN>_<MICR>_TB<NN>_<TIPO>_<NN>_<NOME>') }
            elseif ($nome -cmatch "_TB\d\d_($TipiNome)_") {
                $tn = $Matches[1]
                $ok = ($tn -eq $tipo) -or ($tipo -eq 'Mdl' -and $tn -eq 'Cls') -or ($tipo -eq 'Mdl' -and $tn -eq 'Srv')
                if (-not $ok) { $m.Add("il nome dice $tn ma l'oggetto e' $tipo") }
            }
        }
    } else {
        $m.Add('manca il prefisso P<NN>_<MICR>_')
    }
    if ([string]::IsNullOrWhiteSpace($descrizione)) { $m.Add('Description mancante') }
    return [pscustomobject]@{ Livello = $niv; Codice = $cod; NumTab = $num; Motivi = @($m) }
}

Log '=============== SCANNER MDB ==============='
$script:db = $null; $dbe = $null; $script:copia = $null
try {
    if (-not (Test-Path -LiteralPath $Mdb)) { Log "ERRORE: database non trovato: $Mdb"; Chiudi 2 'ERRORE' }
    $Mdb = (Resolve-Path -LiteralPath $Mdb).Path
    $nomeMdb = Split-Path $Mdb -Leaf
    if ($Mdb -notmatch '\.(mdb|accdb)$') { Log 'ERRORE: serve un file .mdb o .accdb'; Chiudi 2 'ERRORE' }
    if (-not $Csv) { $Csv = Join-Path $Radice ('03_CODICI\OGGETTI\OGGETTI_' + [IO.Path]::GetFileNameWithoutExtension($nomeMdb) + '.csv') }
    Log "Database: $Mdb"
    Log "Csv     : $Csv"

    Log 'passo 1: catalogo dei codici'
    $catalogo = @{}
    $fileCat = Join-Path $Radice '03_CODICI\CODICI.csv'
    foreach ($r in (Import-Csv -Path $fileCat -Delimiter ';' -Encoding UTF8)) { $catalogo[('{0}/{1}' -f $r.Livello, $r.Codice)] = $r }
    Log "codici nel catalogo: $($catalogo.Count)"
    if ($nomeMdb -cnotmatch '^\d\d_[A-Z0-9]{3,4}_[A-Z0-9_]+\.(mdb|accdb)$' -and $nomeMdb -ne '03_CODICI.mdb') { Avviso "nome del database '$nomeMdb' fuori schema <NN>_<MICR>_<NOME>.mdb (o .accdb)" }
    elseif (-not ($catalogo.Values | Where-Object { $_.DatabaseAccess -eq $nomeMdb }) -and $nomeMdb -ne '03_CODICI.mdb') { Avviso "il database '$nomeMdb' non e' indicato in nessuna riga del catalogo (colonna DatabaseAccess)" }

    Log 'passo 2: copia del database in %TEMP% (l''originale non si apre)'
    $copia = Join-Path ([IO.Path]::GetTempPath()) ('scanner_{0}_{1}{2}' -f $Stamp, [IO.Path]::GetFileNameWithoutExtension($nomeMdb), [IO.Path]::GetExtension($nomeMdb))
    Copy-Item -LiteralPath $Mdb -Destination $copia
    $dbe = New-Object -ComObject DAO.DBEngine.120
    $db  = $dbe.OpenDatabase($copia, $false, $true)    # esclusivo = no, sola lettura = si
    Log 'database aperto in sola lettura (DAO)'

    Log 'passo 3: lettura degli oggetti'
    $oggetti = New-Object System.Collections.Generic.List[object]
    $ignorati = 0
    foreach ($td in $db.TableDefs) {
        $n = [string]$td.Name
        if ($n -cmatch '^MSys[A-Za-z]' -or $n -match '^~' -or ($td.Attributes -band 0x80000000)) { $ignorati++; continue }
        $collegata = ([string]$td.Connect -ne '')
        $motivoExtra = @()
        if ($collegata) {
            $c = [string]$td.Connect
            if ($c -match '(?i)DATABASE=([^;]+)') {
                $dest = $Matches[1]
                if (-not [IO.Path]::IsPathRooted($dest)) { $dest = Join-Path (Split-Path $Mdb -Parent) $dest }
                if (-not (Test-Path -LiteralPath $dest)) { $motivoExtra += "collegamento rotto: $dest non esiste" }
            }
            if ([string]$td.SourceTableName -ne '' -and [string]$td.SourceTableName -ne $n) { $motivoExtra += "nome diverso dall'origine ($($td.SourceTableName))" }
        }
        $oggetti.Add([pscustomobject]@{ Nome = $n; Tipo = $(if ($collegata) { 'Lnk' } else { 'Tbl' }); Descr = (Proprieta $td 'Description'); Extra = $motivoExtra })
    }
    foreach ($qd in $db.QueryDefs) {
        $n = [string]$qd.Name
        if ($n -match '^~') { $ignorati++; continue }
        $oggetti.Add([pscustomobject]@{ Nome = $n; Tipo = (Tipo-Query $qd.Type); Descr = (Proprieta $qd 'Description'); Extra = @() })
    }
    foreach ($par in @(@('Forms', 'Frm'), @('Reports', 'Rpt'), @('Scripts', 'Mcr'), @('Modules', 'Mdl'))) {
        $esiste = $false; foreach ($c in $db.Containers) { if ([string]$c.Name -eq $par[0]) { $esiste = $true } }
        if (-not $esiste) { Log "contenitore $($par[0]) assente (database non creato da Access): nessun elemento da leggere"; continue }
        try {
            foreach ($doc in $db.Containers.Item($par[0]).Documents) {
                $n = [string]$doc.Name
                $t = $par[1]; if ($t -eq 'Mdl' -and $n -cmatch '_Cls_') { $t = 'Cls' }
                $oggetti.Add([pscustomobject]@{ Nome = $n; Tipo = $t; Descr = (Proprieta $doc 'Description'); Extra = @() })
            }
        } catch { Avviso "contenitore $($par[0]) non letto: $($_.Exception.Message)" }
    }
    Log "oggetti letti: $($oggetti.Count) (ignorati: $ignorati tra ~sq_, ~TMP e tabelle di sistema)"

    Log 'passo 4: controllo dei nomi'
    $righe = New-Object System.Collections.Generic.List[object]
    $visti = @{}
    foreach ($o in ($oggetti | Sort-Object Nome)) {
        $res = Controlla-Nome $o.Nome $o.Tipo $o.Descr
        $motivi = @($res.Motivi) + @($o.Extra)
        if ($visti.ContainsKey($o.Nome.ToLower())) { $motivi += 'nome duplicato (Access non distingue le maiuscole)' } else { $visti[$o.Nome.ToLower()] = $true }
        $righe.Add([pscustomobject]@{ NomeCompleto = $o.Nome; Livello = $res.Livello; Codice = $res.Codice; NumTab = $res.NumTab; Tipo = $o.Tipo
                DatabaseAccess = $nomeMdb; Conforme = $(if ($motivi.Count -eq 0) { 'Si' } else { 'No' }); Motivo = ($motivi -join '; ').Replace(';', ',').Replace(',,', ',') })
    }
    $fuori = @($righe | Where-Object { $_.Conforme -eq 'No' })
    Log "conformi: $($righe.Count - $fuori.Count) - fuori schema: $($fuori.Count)"

    Log 'passo 5: scrittura del csv'
    New-Item -ItemType Directory -Force -Path (Split-Path $Csv -Parent) | Out-Null
    $linee = @('NomeCompleto;Livello;Codice;NumTab;Tipo;DatabaseAccess;Conforme;Motivo')
    foreach ($r in $righe) { $linee += (($r.NomeCompleto, $r.Livello, $r.Codice, $r.NumTab, $r.Tipo, $r.DatabaseAccess, $r.Conforme, $r.Motivo) -join ';') }
    [IO.File]::WriteAllLines($Csv, $linee, (New-Object System.Text.UTF8Encoding($true)))
    Log "scritte $($righe.Count) righe in $Csv"

    if ($Riempi) {
        Log 'passo 6: riempimento della tabella OGGETTI in 03_CODICI.mdb'
        $cat = if ($FileCatalogo) { $FileCatalogo } else { Join-Path $Radice '03_CODICI\03_CODICI.mdb' }
        if (-not (Test-Path $cat)) { Avviso '03_CODICI.mdb non esiste: eseguire prima BAT\CREA_CATALOGO_MDB.ps1' }
        else {
            $dbc = $dbe.OpenDatabase($cat, $false, $false)
            try {
                $dbc.Execute("DELETE FROM OGGETTI WHERE DatabaseAccess = '" + $nomeMdb.Replace("'", "''") + "'") | Out-Null
                $rs = $dbc.OpenRecordset('OGGETTI', 2)
                $n = 0; $senzaProp = 0
                foreach ($r in $righe) {
                    # OGGETTI richiede un proprietario (Livello, Codice) presente in CODICI: senza, l'oggetto resta solo nel csv e nell'elenco
                    if (-not $r.Livello -or -not $r.Codice -or -not $catalogo.ContainsKey(('{0}/{1}' -f $r.Livello, $r.Codice))) { $senzaProp++; continue }
                    try {
                        $rs.AddNew()
                        # assegnazioni dirette (come in CREA_CATALOGO_MDB.ps1): passati da una funzione, i numeri e i booleani il COM di DAO li rifiuta
                        $rs.Fields.Item('NomeCompleto').Value = [string]$r.NomeCompleto
                        if ($r.Livello) { $rs.Fields.Item('Livello').Value = [string]$r.Livello }
                        if ($r.Codice) { $rs.Fields.Item('Codice').Value = [string]$r.Codice }
                        if ($r.NumTab) { $rs.Fields.Item('NumTab').Value = [byte][int]$r.NumTab }
                        $rs.Fields.Item('Tipo').Value = [string]$r.Tipo
                        $rs.Fields.Item('DatabaseAccess').Value = [string]$r.DatabaseAccess
                        $rs.Fields.Item('Conforme').Value = ($r.Conforme -eq 'Si')
                        $rs.Fields.Item('Motivo').Value = [string]$(if ($r.Motivo.Length -gt 255) { $r.Motivo.Substring(0, 255) } else { $r.Motivo })
                        $rs.Fields.Item('ATTIVO').Value = $true
                        $rs.Fields.Item('DATA_INS').Value = [DateTime]::Now   # espressione .NET diretta: da variabile o con Get-Date il COM di DAO la rifiuta ("Cast specificato non valido")
                        $rs.Fields.Item('DATA_MOD').Value = [DateTime]::Now
                        $rs.Update(); $n++
                    } catch { try { $rs.CancelUpdate() } catch {}; Avviso "riga '$($r.NomeCompleto)' non inserita (riga $($_.InvocationInfo.ScriptLineNumber) dello script): $($_.Exception.Message)" }
                }
                $rs.Close()
                Log "inserite $n righe in OGGETTI"
                if ($senzaProp -gt 0) { Log "non inserite in OGGETTI: $senzaProp oggetti senza proprietario valido (livello e codice nel nome, in catalogo); restano nel csv e nell'elenco" }
            } finally { $dbc.Close() }
        }
    }

    $db.Close(); $db = $null
    Log '=============== ELENCO OGGETTI FUORI SCHEMA ==============='
    if ($fuori.Count -eq 0) { Log '(nessuno)' }
    foreach ($r in $fuori) { Log ('{0,-6} {1}  ->  {2}' -f $r.Tipo, $r.NomeCompleto, $r.Motivo) }
    Log "RIEPILOGO: oggetti $($righe.Count), fuori schema $($fuori.Count), avvisi $($script:Avv)"
    if ($fuori.Count -gt 0 -or $script:Avv -gt 0) { Chiudi 1 'OK CON OGGETTI FUORI SCHEMA O AVVISI' }
    Chiudi 0 'OK'
}
catch {
    Log ('ERRORE: ' + $_.Exception.Message)
    Log ('  riga: ' + $_.InvocationInfo.ScriptLineNumber)
    Chiudi 2 'ERRORE'
}
finally {
    if ($db) { try { $db.Close() } catch {} }
    if ($copia -and (Test-Path -LiteralPath $copia)) { try { Remove-Item -LiteralPath $copia -Force } catch {} }
}
