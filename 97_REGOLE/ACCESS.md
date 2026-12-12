# 97_REGOLE - Oggetti Access

Valgono per i database Access (`.mdb`) che accompagnano i crate. Lo schema dei nomi è in `97_REGOLE\NOMI.md`.

## Principi
- **Il codice sta in Rust**, in testo e in git. Un database Access contiene tabelle, query e form di servizio: non è la fonte del codice.
- I `.mdb`, `.accdb`, `.ldb`, `.laccdb` **non vanno in git** (`.gitignore`). Il loro inventario (catalogo e oggetti) si esporta in csv, che va in git.
- Una tabella ha una sola responsabilità (R1). Lezione di TB30: una tabella con 58 campi che mescola inventario, comandi e flag non si rifà.
- Tabelle di lavoro: niente `_TMP` fisse; la copia di lavoro è una **transazione** di `base_db`.
- Le tabelle collegate hanno nel front-end lo stesso nome che hanno nel back-end.
- Campi: `ID` chiave primaria, indice unico sulla chiave di business, e `ATTIVO`, `DATA_INS`, `DATA_MOD`, `NOTE` (modello di TB12). Niente campi usati come separatori (`PK____`, `EX____`).

## Nomi e versioni
- Nessun separatore decorativo (`}---@`, `{@@}`), nessuna data o `_OLD` nel nome di un oggetto in uso: le versioni stanno in git.
- Oggetti di prova con prefisso `ZZ_`, mai nella versione consegnata.
- **Correzione automatica dei nomi** (Opzioni, Database corrente) disattivata prima di rinominare: corregge solo una parte dei riferimenti.
- Riferimenti scritti come testo (`DoCmd.OpenForm "..."`, `DLookup`, SQL in `RecordSource`, macro, `SourceObject`): si cercano nei file prima di rinominare e si registrano.
- Il controllo sottoform ha nome diverso dalla form che contiene: `Sfr_` + il progressivo.

## Lettura della struttura (scanner)
- `MSysObjects` **non è leggibile via ODBC**. Si legge con **DAO** (`DAO.DBEngine.120`, driver ACE a 64 bit) su una **copia** del `.mdb`, in sola lettura: aprire un `.mdb` con Access lo modifica.
- Lo scanner ignora gli oggetti temporanei (`~sq_*`) e le tabelle di sistema (`MSys*` senza underscore); segnala i separatori decorativi e i collegamenti rotti.

## Librerie e riferimenti
- Un riferimento VBA rotto si ripara con una routine di riaggancio indicando GUID e versione; non si copiano librerie di sistema in System32.
- Il riferimento VBA a un altro `.mdb` come libreria è escluso (R2/R8): se il file manca, il cliente non compila più.

## Collaudo degli oggetti (scanner, F6)
- `BAT\SCANNER_MDB.ps1 -Mdb <file.mdb>` (navigatore: menu `K`, voce 5): lavora su una **copia** in `%TEMP%`, in sola lettura, e **non modifica** il database. Scrive l'inventario in `03_CODICI\OGGETTI\OGGETTI_<mdb>.csv` (in git, un file per database); con `-Riempi` sostituisce le righe di quel database nella tabella `OGGETTI` di `03_CODICI.mdb`.
- Per ogni oggetto controlla: nome conforme allo schema, lunghezza ≤ 64, caratteri vietati, data o `_OLD`, `Copia di`, `ZZ_`, codice (livello, micro) in catalogo, tipo del nome uguale al tipo reale, Description presente, collegamento non rotto, nome collegato uguale all'origine. Gli oggetti fuori regola finiscono nell'elenco e nella colonna `Motivo`: **non si correggono da soli**.
- Tipi del csv: `QrySlc QryUpd QryIns QryDlt Frm Rpt Mdl Cls` (schema dei nomi) e `Tbl` tabella, `Lnk` tabella collegata, `Mcr` macro (solo dello scanner).
- Un oggetto senza proprietario valido (nessun `P<NN>_<MICR>_` o codice fuori catalogo) resta nel csv ma non entra nella tabella `OGGETTI`, che richiede (livello, codice) presenti in `CODICI`.
- Limiti noti: form, report, macro e moduli si leggono dai contenitori DAO, che esistono solo nei database creati da Access; **non provato su un `.mdb` di Access vero**.
