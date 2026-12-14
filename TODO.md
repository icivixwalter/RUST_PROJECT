# TODO - da cui riprendere il lavoro (RUST_PROJECT)

Va letto per primo a ogni sessione. Solo attività da fare, **per argomento**: gli argomenti e il loro indice (regola, codice principale) sono nella tabella **Indice per argomento** di `CLAUDE.md`. Le attività concluse vanno in `DONE.md`, sotto lo stesso argomento. Le liste del vecchio progetto Access sono nel salvataggio `SALVATAGGI\RADICE_Backup\RADICE_Backup_2026_12_12` (archivio `.GE614`, file `MSYS_ACCESS_2026-12-12\TODO_MSYS_ACCESS.md`).

Aggiornato: 2026-12-14. **F1-F6 concluse; repository separate su GitHub in corso; prossima fase: F7 (micro pilota).**

## ATTIVE
Al massimo 3, con l'argomento tra parentesi quadre.
- **[GIT E GITHUB] Commit e push in sospeso** (solo con `SI`): le modifiche del 2026-12-14 (salvataggio, navigatore, regole, DONE/TODO per argomento) e, per il navigatore in ufficio, la radice, `RUST_95_HASH` e `RUST_01_MASTER_PLAN`. Finché non c'è il push, su GitHub manca `BAT\LUOGO_LOG.ps1` (lo scarico lo segnala come avviso e il navigatore usa il nome del PC per il log).
- **[SALVATAGGI E LOG] Prova dal navigatore** del 2026-12-14: domanda del luogo all'avvio; tasto `T` con la riga HASH nel file del giro; selezione con `G` (il file si riscrive con le sole cartelle scelte); tasto `L`.
- **[CODICE RUST E MASTER] MASTER RUST GENERALE (`99_MASTER\master`): primo scheletro da controllare insieme**; difetti e miglioramenti in `99_MASTER\TODO.md` (12 punti).

## TODO (per argomento)
0. **Prossimo passo:** F7 micro pilota (`04_CASA\04_TARI`), poi F8 master (`99_MASTER`), F9 navigatore, F10 migrazione degli altri micro.

### NAVIGATORE
1. **Voci per i micro** (regola in `97_REGOLE\NAVIGATORE.md`): nel menu `L`, dentro la cartella di un micro, "collaudo del solo micro" (`cargo test -p <crate>`) e, con F8, "avvia il master con il solo micro".
2. **F9 navigatore completo:** attiva i bat di servizio, le stampe e altro (il salvataggio collettivo `A` e la voce `Z` ci sono già).
3. **Da provare in console vera:** navigatore a due colonne, scelte con le frecce, intestazione; apertura nel browser delle pagine del master plan (incluse GIT E REPOSITORY e il master plan di un livello).
4. **Da provare** (fatto il 2026-12-12, provato solo con tasti simulati): menu `T` (riordino appunti, apertura in Sublime); avvio di Claude dalla cartella madre.

### SALVATAGGI E LOG
1. **A mano:** mandare nel cestino i due file delle prove del 2026-12-14 in `LOG\SALVATAGGI_LOCALI` (`ULTIMO_SALVATAGGIO.txt`, `ULTIMO_SALVATAGGIO_CASA_LOG.txt`).

### GIT E GITHUB
1. **Da provare a video: menu `H` voce 1 SALVA SU GIT** (elenco ad albero con lo stato, progetto = macro con i micro, push solo con SI) e voci 4-5 REPORT COMMIT e REPORT PUSH. Bat git delle cartelle: da Esplora risorse e dal navigatore (dentro una cartella, voce `G`).
2. **Push della radice `RUST_PROJECT`:** i file personali sono stati tolti (fatto); resta il push con `SI` e il controllo dal sito che non ci siano altri file da non rendere pubblici.
3. **Repository ancora da creare su GitHub** (poche per volta: GitHub ha risposto "troppe repository troppo in fretta"): `RUST_95_HASH` (origin già impostato), `RUST_08_LOTT`, `RUST_50_SQLI`, `RUST_96_LIB`, i micro (`RUST_04_AUTO`, `04_ASSI`, `04_BOLL`, `04_LIBR`, `04_IMU`, `04_SPES`, `04_TARI`, `06_MANU`, `06_PATR`; i 4 di `05_COND` non esistono ancora), `RUST_20_UTIL` quando sarà definita. Poi `Remote` (menu `H`, voce 8) e SALVA SU GIT (voce 1). Sul sito: ramo predefinito `main` (se GitHub mostra un altro nome) e Topic `rust-project`.
4. **Voce `Z` (costruita il 2026-12-13): da provare in ufficio** dopo che tutti i micro sono su GitHub (oggi la copia nuova si ferma su 12 membri del workspace mancanti) e con `C:\CASA\RUST_GIACOMO\egui_custom` presente. In ufficio la Z resterà "con differenze" finché i micro non sono su GitHub.

### MASTER PLAN
1. **Da provare nel browser** (fatto il 2026-12-12, provato solo con `node --check`): casella combinata più grande, doppio clic apri/chiudi tutto, pulsanti - e +.

### CODICE RUST E MASTER
Nessuna attività oltre a quella ATTIVA e alla fase F7-F8 (passo 0).

### LIVELLI, CODICI E DIPENDENZE
1. **`20_UTIL`** (ex `20_LOG`, rinominata a mano il 2026-12-12) è una cartella di livello **da definire** (a cosa serve, codice, riga nel catalogo): finché non c'è una riga, `BAT\CONTROLLA_LIVELLI.ps1` la segnala come errore (è voluto, è il promemoria). Dentro restano i vecchi log (`NAVIGATORE_LOG.txt`, `NAVIGATORE\`), ignorati da git; regola 7: non si cancellano.
2. **`MSYS_COMANDI.txt`** nella radice è del progetto Access e non funziona qui: da togliere a mano; finché c'è è escluso da git in modo temporaneo (`.gitignore`, poi si toglie la riga).

### ACCESS E SQLITE
1. **ACCESS → SQLite → Rust (strategia decisa il 2026-12-13**, regole in `97_REGOLE\SQLITE.md` e `ACCESS.md`). **Da fare, in ordine:** ~~salvataggio separato~~ (fatto: cartelle `MDB`); ~~rinomina in `04_SPES_GE_CASA.mdb` e catalogo~~ (fatto); a mano: mandare `ACCESS` nel cestino; correzione a 64 bit della copia; repository privata `RUST_50_SQLI_DATI` e cartella `50_SQLI\DATI`; script di sincronizzazione (partendo da `04_SPES`).
2. **F6 da completare con un `.mdb` vero:** lo scanner è provato su un database creato con DAO (tabelle, query, collegamenti) e sul catalogo; la lettura di form, report, macro e moduli non è provata perché serve un `.mdb` creato da Access (non c'è una copia di `TB12` su disco). Quando ce n'è uno: `BAT\SCANNER_MDB.ps1 -Mdb <file>`.
3. **Da verificare se ancora aperto:** livello 50 SQLite (`97_REGOLE\SQLITE.md`): nome `50_SQLI` o servizio 96-99, un file o uno per progetto (`50_SQLI` creato come crate vuoto, `NUOVO_MICRO.ps1` esteso al 50). La D2 del 2026-12-13 ha deciso un database per micro.

### INTERFACCIA
1. **Interfaccia (D6):** studiata la libreria `egui_custom` (`C:\CASA\RUST_GIACOMO\egui_custom`), scheda in `96_LIB\EGUI_CUSTOM.md` e nel master plan (SERVIZI > EGUI_CUSTOM). Da decidere se adottarla per F7 (micro pilota) e se creare `lib_egui`.
2. **Avviso di `egui_custom`** (`unused import picture_picker` in `prelude.rs:40`): compare a ogni clippy/test ma non blocca; la libreria è in sola lettura, si corregge solo nella sua repository (`96_LIB\CLAUDE.md`).

### STRUMENTI DI LAVORO
1. **Da provare: finestra ATTIVITA CLAUDE** (menu `G`, voce 5): che si apra da sola alla prossima sessione e che lo stato RAGIONO e l'orologio siano chiari.
2. **Test Ctrl+V** in Windows Terminal (testo e immagine) ancora da riferire; poi decidere se ripristinare il backup di `settings.json`.
3. Nota: Sublime tiene aperta la cartella; va chiuso prima di rinominare o spostare cartelle.

### REGOLE, PIANO E DECISIONI
1. **Decisioni da prendere** (piano, sezione 11): D5 consegna eseguibile o sorgente, D6 interfaccia, D7 prefisso `P` sugli oggetti Access, D8 HTML del master plan versionato o no. Codici da confermare: `COND`, `LOTT`, `BILA`, `SPES` (`IMU` deciso il 2026-12-13).
