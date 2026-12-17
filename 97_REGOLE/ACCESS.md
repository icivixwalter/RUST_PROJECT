# 97_REGOLE - Oggetti Access

Valgono per i database Access (`.mdb`) che accompagnano i crate. Lo schema dei nomi è in `97_REGOLE\NOMI.md`.

## Principi
- **Il codice sta in Rust**, in testo e in git. Un database Access contiene tabelle, query e form di servizio: non è la fonte del codice.
- I `.mdb`, `.accdb`, `.ldb`, `.laccdb` **non vanno in git** (`.gitignore`). Il loro inventario (catalogo e oggetti) si esporta in csv, che va in git.
- Una tabella ha una sola responsabilità (R1). Lezione di TB30: una tabella con 58 campi che mescola inventario, comandi e flag non si rifà.
- Tabelle di lavoro: niente `_TMP` fisse; la copia di lavoro è una **transazione** di `base_db`.
- Le tabelle collegate hanno nel front-end lo stesso nome che hanno nel back-end.
- Campi: `ID` chiave primaria, indice unico sulla chiave di business, e `ATTIVO`, `DATA_INS`, `DATA_MOD`, `NOTE` (modello di TB12). Niente campi usati come separatori (`PK____`, `EX____`).

## Il database Access sta nel suo micro: cartella `MDB` (decisioni dell'utente, 2026-12-13)
- **Un micro, un posto:** il database Access di un micro sta in `<cartella del micro>\MDB\` (per esempio `04_CASA\04_SPES\MDB\`); un database che serve tutto un macro sta in `<macro>\MDB\`. La cartella `MDB` distingue Access da Rust: nel micro, Rust sta nelle sue cartelle (`src\`, ...), Access in `MDB\`. Ogni micro è indipendente.
- La cartella **`ACCESS` della radice è superata** (decisione dell'utente, 2026-12-13) ed è stata **mandata nel cestino il 2026-12-16** su richiesta dell'utente (conteneva solo `.gitignore`, `LEGGIMI.md` e `CLAUDE_SUPERATO.txt`): i progetti Access stanno nei livelli, nella cartella `MDB` del loro micro. Niente registro a parte: dove sta il database di un micro lo dice la colonna `DatabaseAccess` del catalogo (`03_CODICI\CODICI_SCHEMA.md`).
- **Nome del file:** `<NN>_<MICR>_<NOME>.mdb` o `.accdb` (`NOMI.md`), per esempio `04_SPES_GE_CASA.mdb`. Un micro con back-end e front-end separati usa `_DATI` (le tabelle) e `_GESTIONE` (maschere, query, report, codice): `05_MAST_DATI.accdb`, `05_MAST_GESTIONE.accdb`.
- **Copia, non spostamento:** i progetti Access sparsi in `C:\CASA` si copiano nel micro; l'originale resta dov'è finché la copia non funziona, poi va in `SALVATAGGI` a mano (un solo proprietario, regola d'oro 3). Le correzioni (per esempio a 64 bit: `Declare PtrSafe`, `LongPtr`) si fanno sulla copia.
- **Collegamenti dentro il macro** (decisione dell'utente, 2026-12-17): ogni tabella collegata punta al database del macro in cui la tabella è locale (il proprietario), mai a un altro macro o a cartelle fuori dal progetto. Una tabella che serve e sta fuori si importa nel database di un micro del macro, che ne diventa il proprietario. Strumento: `BAT\RICOLLEGA_MDB.ps1 -Cartella <macro>` (navigatore `K` 6): prima la prova (`-Prova`), poi le modifiche; `-Alias` per un'origine rinominata, `-TogliRotti` per togliere i collegamenti senza origine nel macro. Va rilanciato dopo aver spostato o rinominato un database.
- **Mai su GitHub:** il blocco generato del `.gitignore` di ogni repository esclude la cartella `MDB/` e i file `*.mdb`, `*.accdb`, `*.ldb`, `*.laccdb` (`BAT\GIT_REPOSITORY.ps1`, azione `Inizializza`).
- **Salvataggi separati:** le cartelle `MDB` non entrano nei salvataggi dei crate, di `TUTTO` e di `A`; ognuna si salva da sola, solo quando si sceglie (`PROCESSO.md`, Salvataggi locali): i database grandi non gonfiano ogni archivio.
- **Dati verso SQLite:** si sincronizzano micro per micro nel database SQLite del micro (`SQLITE.md`). Access è il proprietario dei dati finché il micro Rust non è completo; poi il `.mdb` resta in `MDB\` come backup e laboratorio (oggetti di prova con prefisso `ZZ_`).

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
