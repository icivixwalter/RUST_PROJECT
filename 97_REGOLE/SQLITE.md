# SQLITE - il database dei micro Rust (livello 50)

**Stato: DECISA (D2, decisione dell'utente, 2026-12-13); primo database costruito il 2026-12-17 (`04_TARI`, micro pilota F7), sezione "Accesso dai micro".** I dati di Rust stanno in SQLite; Access è il proprietario dei dati finché il micro Rust non è completo, poi resta come backup e laboratorio. Obiettivo: la migrazione completa da Access a Rust, un micro progetto alla volta.

## Scopo
**Un database SQLite per ogni micro progetto** (decisione dell'utente, 2026-12-13): ogni micro è indipendente e ha il suo file, con le sue tabelle. Si popola dal database Access del micro, nella sua cartella `MDB` (`ACCESS.md`) e Rust lo usa per sviluppare gli oggetti del micro.

## Proprietario e scrittore (decisioni dell'utente, 2026-12-13)
- **Access è il proprietario dei dati finché il micro Rust non è completo.** In questa fase la sincronizzazione Access → SQLite è attiva e **Rust legge soltanto** il database del micro.
- **Un solo scrittore alla volta per ogni micro progetto.** Mai Access e Rust insieme sugli stessi dati.
- **Passaggio di proprietario, micro per micro:** quando il micro Rust è completo la sincronizzazione si spegne, il SQLite diventa il **proprietario unico** e Rust ci scrive. Il `.mdb` resta nella cartella `MDB` del micro come backup e come laboratorio per provare soluzioni da riportare in Rust (come idee e strutture, non come dati).
- **Tabelle usate da più micro:** stanno nel database del micro proprietario (tabella `TABELLE` del catalogo); gli altri le leggono collegandole (`ATTACH`, sola lettura), come la tabella `COLLEGAMENTI` del catalogo.

## Dove sta
- Livello **50**, libero (10-95): cartella `50_SQLI`, crate `sqli`. Il nome ha 3 o 4 lettere come tutti i livelli 10-95 (`NOMI.md`); `50_MSQLITE` ne ha 7 e non sarebbe ammesso. Se si preferisce il nome lungo, il posto giusto è un crate di servizio (96-99, nome da 3 a 6 lettere: `SQLITE` ne ha 6).
- I file dei dati: `50_SQLI\DATI\<NN>_<COD>.sqlite` (identità livello + codice, per esempio `04_TARI.sqlite`).
- **I dati vanno su GitHub solo in una repository PRIVATA** (decisione dell'utente, 2026-12-13): `50_SQLI\DATI` è una repository a sé, `RUST_50_SQLI_DATI`, privata, ignorata dalla repository pubblica `RUST_50_SQLI`. Tutto il resto del progetto resta pubblico. Le repository pubbliche non contengono mai dati (spese, condominio, presenze sono dati personali).
- Limite di GitHub: un file oltre 100 MB viene rifiutato (avviso già oltre 50 MB). Se un database ci arriva, per quel micro si passa a un'esportazione `.sql` in testo.
- In git pubblico va lo **schema** (la `struct` della riga nel crate del micro, che crea la tabella all'avvio), così la struttura si ricostruisce anche senza i dati.
- Registrare il livello in `CODICI.csv` (`NUOVO_MICRO.ps1`: oggi accetta solo 04-09 e 96, va esteso al 50).

## Nomi delle tabelle
Stessa regola degli oggetti Access (`NOMI.md`), senza il prefisso che non serve: `<NN>_<MICRO>_TB<NN>_<NOME>` (es. `04_ASSI_TB01_POLIZZE`). Così una tabella Access e la sua gemella SQLite hanno lo stesso nome, e l'importazione è 1 a 1. Massimo 64 caratteri, come in Access.

## Regole di dipendenza (importanti)
- Un macro non usa un altro macro (`DIPENDENZE.md`, R2). Il crate del livello 50 **non contiene la logica dei micro**: contiene solo apertura, connessione, creazione dello schema e importazione.
- Ogni micro accede **solo alle proprie tabelle**, nel proprio file: così nessun micro dipende da un altro. Come ci accede: sezione "Accesso dai micro" (dal 2026-12-17 SeaORM di `egui_custom`, non più il trait `base_db`).
- Schema: ogni micro dichiara le sue tabelle nel suo crate (la `struct` della riga genera la tabella).
- Niente `unwrap()`/`panic!`: errori con `base_err`, log con `base_log`.

## Accesso dai micro: SeaORM di `egui_custom` (decisione dell'utente, 2026-12-17, micro pilota `04_TARI`)
- Un micro con interfaccia legge e scrive il suo database con il backend **SeaORM** di `egui_custom` (feature `sea_orm`, `96_LIB\EGUI_CUSTOM.md`): la `struct` della riga, con `#[backend_sea_orm(module = .., generate, table = "<NN>_<MICRO>_TB<NN>_<NOME>")]`, genera la tabella; tabella e form della finestra scrivono da soli.
- Il micro stesso trova il file (`50_SQLI\DATI\<NN>_<COD>.sqlite`, risalendo dalla cartella del programma fino a quella che contiene `50_SQLI`), lo apre, allinea la tabella (`sync` di SeaORM: crea tabelle e colonne nuove, non cancella) e passa la connessione a `egui_custom`. Esempio: `04_CASA\04_TARI\src\database.rs`.
- Righe eliminate: nel cestino della libreria (colonne `deleted_at`, `deleted_by`), recuperabili (regola d'oro 7). Senza database remoto: `no_sync`.
- `50_SQLI\DATI` e i file `*.sqlite` sono esclusi dalla repository pubblica (`50_SQLI\.gitignore`).
- **Superato per i micro con interfaccia:** il passaggio dal trait `base_db` e il crate del livello 50 con `rusqlite`; restano per gli strumenti senza interfaccia (per esempio la sincronizzazione Access → SQLite), da decidere quando si costruiscono.

## Sincronizzazione Access → SQLite (decisione dell'utente, 2026-12-13)
- Uno script `.ps1` dedicato, lanciato **per un micro** da una voce del navigatore, porta nel database del micro **solo i record nuovi e quelli modificati** delle sue tabelle.
- Legge la **copia** nella cartella `MDB` del micro con DAO (mai l'originale sparso in `C:\CASA`); quali tabelle appartengono al micro lo dice la tabella `TABELLE` del catalogo.
- **Ogni tabella Access ha una chiave univoca** (confermato dall'utente): un record si riconosce dalla chiave; nuovo → si inserisce, diverso → si aggiorna.
- **Un record cancellato in Access non si cancella in SQLite:** si segna `ATTIVO = No` (regola 7: nulla si cancella).
- Alla fine controlla, tabella per tabella, che i record attivi coincidano; log in `LOG\SQLITE\` e riga `ESITO`.
- Funziona solo finché Access è il proprietario: dopo il passaggio di proprietario la voce rifiuta di sincronizzare quel micro.

## Da decidere
Libreria Rust per gli strumenti senza interfaccia (i micro usano SeaORM, sezione "Accesso dai micro"); nome dello script di sincronizzazione e dove si segna il passaggio di proprietario di un micro (proposta: colonna `Stato` del catalogo o campo apposito); nome finale del livello 50.
