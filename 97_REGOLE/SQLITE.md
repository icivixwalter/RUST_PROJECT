# SQLITE - il database dei micro Rust (livello 50)

**Stato: PROPOSTA (2026-12-12), non ancora costruita.** Realizza la raccomandazione D2 del piano (sezione 9, opzione B: i dati di Rust stanno in SQLite; Access resta strumento di costruzione e di lettura).

## Scopo
Un solo database SQLite per **tutti i micro Rust**: ogni micro ha le sue tabelle, riconoscibili dal livello e dal codice del crate (`01`, `02`... del livello + `CODICE`). All'inizio è **vuoto**; dopo sarà popolato prelevando i dati dai progetti Access (cartella `ACCESS`, da costruire o copiare).

## Dove sta
- Livello **50**, libero (10-95): cartella `50_SQLI`, crate `sqli`. Il nome ha 4 lettere come tutti i livelli 10-95 (`NOMI.md`); `50_MSQLITE` ne ha 7 e non sarebbe ammesso. Se si preferisce il nome lungo, il posto giusto è un crate di servizio (96-99, nome da 3 a 6 lettere: `SQLITE` ne ha 6).
- Il file `.db` è un **dato**, non codice: sta fuori da git (`*.db`, `*.sqlite`) e nei salvataggi locali. In git va lo **schema** (script `.sql` di creazione), così il database si ricostruisce.
- Registrare il livello in `CODICI.csv` (`NUOVO_MICRO.ps1`: oggi accetta solo 04-09 e 96, va esteso al 50).

## Nomi delle tabelle
Stessa regola degli oggetti Access (`NOMI.md`), senza il prefisso che non serve: `<NN>_<MICRO>_TB<NN>_<NOME>` (es. `04_ASSI_TB01_POLIZZE`). Così una tabella Access e la sua gemella SQLite hanno lo stesso nome, e l'importazione è 1 a 1. Massimo 64 caratteri, come in Access.

## Regole di dipendenza (importanti)
- Un macro non usa un altro macro (`DIPENDENZE.md`, R2). Il crate del livello 50 **non contiene la logica dei micro**: contiene solo apertura, connessione, creazione dello schema e importazione.
- Ogni micro accede **solo alle proprie tabelle**, attraverso il trait di `02_BASE` (`base_db`, fase F5). Il trait sta in `02_BASE`, il database concreto a livello 50: così nessun micro dipende da un altro.
- Schema: ogni micro dichiara le sue tabelle (file `.sql` nel suo crate); il livello 50 le raccoglie e crea il database.
- Niente `unwrap()`/`panic!`: errori con `base_err`, log con `base_log`.

## Importazione da Access
Lettura dei `.mdb` con DAO su una **copia** (`ACCESS.md`), mai con apertura diretta; poi scrittura in SQLite tabella per tabella con controllo del numero di righe (come `CREA_CATALOGO_MDB.ps1`). Lo scanner è la fase F6.

## Da decidere
Libreria Rust (`rusqlite` consigliata, da isolare in `96_LIB` come `lib_sqlite`), un file unico o uno per progetto (D3), nome finale del livello 50.
