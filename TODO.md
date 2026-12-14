# TODO - da cui riprendere il lavoro (RUST_PROJECT)

Va letto per primo a ogni sessione. Le attività concluse sono in `DONE.md`. Le liste del vecchio progetto Access sono nel salvataggio `SALVATAGGI\RADICE_Backup\RADICE_Backup_2026_12_12` (archivio `.GE614`, file `MSYS_ACCESS_2026-12-12\TODO_MSYS_ACCESS.md`).

Aggiornato: 2026-12-12 — **F1-F6 concluse; repository separate su GitHub in corso (8 inviate); prossima fase: F7 (micro pilota).**

## ATTIVE
- **Navigatore in ufficio (2026-12-14):** per avere il bat che si scarica da solo serve il **commit e push della radice e di `RUST_95_HASH`, `RUST_01_MASTER_PLAN`** (solo con `SI`): finché non c'è, su GitHub manca `BAT\LUOGO_LOG.ps1` (lo scarico lo segnala come avviso e il navigatore usa il nome del PC per il log). In ufficio la Z resterà "con differenze" finché i micro non sono su GitHub (vedi NOTE, repository da creare).
- Nessuna in corso. Prossimo passo: F7.
- **MASTER RUST GENERALE (`99_MASTER\master`): primo scheletro da controllare insieme**; difetti e miglioramenti in `99_MASTER\TODO.md` (12 punti).
- **Da provare a video: menu `H` voce 1 SALVA SU GIT** (elenco ad albero con lo stato, progetto = macro con i micro, push solo con SI) e voci 4-5 REPORT COMMIT e REPORT PUSH. Bat git delle cartelle: da Esplora risorse e dal navigatore (dentro una cartella, voce `G`).
- **Da provare: finestra ATTIVITA CLAUDE** (menu `G`, voce 5): che si apra da sola alla prossima sessione e che lo stato RAGIONO e l'orologio siano chiari.
- **Interfaccia (D6):** studiata la libreria `egui_custom` (`C:\CASA\RUST_GIACOMO\egui_custom`), scheda in `96_LIB\EGUI_CUSTOM.md` e nel master plan (SERVIZI > EGUI_CUSTOM). Da decidere se adottarla per F7 (micro pilota) e se creare `lib_egui`.

## DECISIONI DA PRENDERE (piano, sezione 11)
D5 consegna eseguibile o sorgente, D6 interfaccia, D7 prefisso `P` sugli oggetti Access, D8 HTML del master plan versionato o no. Codici da confermare: `COND`, `LOTT`, `BILA`, `SPES` (`IMU` deciso il 2026-12-13).

## TODO (in ordine)
0. **Navigatore, voci per i micro** (regola in `97_REGOLE\NAVIGATORE.md`): nel menu `L`, dentro la cartella di un micro, "collaudo del solo micro" (`cargo test -p <crate>`) e, con F8, "avvia il master con il solo micro".
1. **F7 micro pilota** (`04_CASA\04_TARI`), **F8 master** (`99_MASTER`), **F9 navigatore**, **F10 migrazione degli altri micro**.

## NOTE
- **PUSH DELLA RADICE `RUST_PROJECT`:** i file personali sono stati tolti (fatto); resta il push con `SI` (e verificare dal sito che non ci siano altri file da non rendere pubblici).
- **Da provare nel browser e nel navigatore** (fatto il 2026-12-12, provato solo con tasti simulati e `node --check`): master plan con casella combinata piu' grande, doppio clic apri/chiudi tutto, pulsanti - e +; navigatore menu `T` (riordino appunti, apertura in Sublime); avvio di Claude dalla cartella madre.
- **Repository ancora da creare su GitHub** (a poche per volta: GitHub ha risposto "troppe repository troppo in fretta"): `RUST_95_HASH` (origin gia' impostato), `RUST_08_LOTT`, `RUST_50_SQLI`, `RUST_96_LIB`, i micro (`RUST_04_AUTO`, `04_ASSI`, `04_BOLL`, `04_LIBR`, `04_IMU`, `04_SPES`, `04_TARI`, `06_MANU`, `06_PATR`; i 4 di `05_COND` non esistono ancora), `RUST_20_UTIL` quando sara' definita. Poi `Remote` (menu `H`, voce 8) e SALVA SU GIT (voce 1). Sul sito: ramo predefinito `main` (se GitHub mostra un altro nome) e Topic `rust-project`.
- **Voce `Z` costruita** (2026-12-13): da provare in ufficio dopo che tutti i micro sono su GitHub (oggi la copia nuova si ferma su 12 membri del workspace mancanti) e con `C:\CASA\RUST_GIACOMO\egui_custom` presente. **ACCESS → SQLite → Rust: strategia DECISA** (2026-12-13, regole in `97_REGOLE\SQLITE.md` e `ACCESS.md`): il database Access di ogni micro sta nella sua cartella `MDB` (per esempio `04_CASA\04_SPES\MDB\`), la cartella `ACCESS` è superata; un database SQLite per micro in `50_SQLI\DATI\` (repository privata `RUST_50_SQLI_DATI`), sincronizzazione `.ps1` per micro (solo nuovi e modificati per chiave; cancellati = `ATTIVO = No`), Access proprietario finché il micro Rust non è completo, un solo scrittore per micro. **Da fare, in ordine:** ~~salvataggio separato~~ (fatto: cartelle `MDB`); ~~rinomina in `04_SPES_GE_CASA.mdb` e catalogo~~ (fatto); a mano: mandare `ACCESS` nel cestino; correzione a 64 bit della copia; repository privata e cartella `50_SQLI\DATI`; script di sincronizzazione (partendo da `04_SPES`).
- **Da provare in console vera:** navigatore a due colonne, scelte con le frecce, intestazione; apertura nel browser delle pagine del master plan (incluse GIT E REPOSITORY e il master plan di un livello).
- **Test Ctrl+V** in Windows Terminal (testo e immagine) ancora da riferire; poi decidere se ripristinare il backup di `settings.json`.
- Prossima fase di sviluppo: **F7** micro pilota `04_CASA\04_TARI`, poi F8, F9, F10.
- **F6 da completare con un `.mdb` vero:** lo scanner e' provato su un database creato con DAO (tabelle, query, collegamenti) e sul catalogo; la lettura di form, report, macro e moduli non e' provata perche' serve un `.mdb` creato da Access (non c'e' una copia di `TB12` su disco). Quando ce n'e' uno: `BAT\SCANNER_MDB.ps1 -Mdb <file>`.
- **`20_UTIL`** (ex `20_LOG`, rinominata a mano il 2026-12-12) e' una cartella di livello **da definire** (a cosa serve, codice, riga nel catalogo): finche' non c'e' una riga, `BAT\CONTROLLA_LIVELLI.ps1` la segnala come errore (e' voluto, e' il promemoria). Dentro restano i vecchi log (`NAVIGATORE_LOG.txt`, `NAVIGATORE\`), ignorati da git; regola 7: non si cancellano.
- **Avviso di `egui_custom`** (`unused import picture_picker` in `prelude.rs:40`): compare a ogni clippy/test ma non blocca; la libreria e' in sola lettura, si corregge solo nella sua repository (`96_LIB\CLAUDE.md`).
- Sublime tiene aperta la cartella: va chiuso prima di rinominare o spostare cartelle.
- `MSYS_COMANDI.txt` nella radice e' del progetto Access e non funziona qui; e' escluso da git in modo temporaneo (`.gitignore`) finche' non lo togli a mano. Il vecchio navigatore Access e' stato tolto (2026-12-12); si avvia il nuovo solo con `NAVIGATORE_RUST.bat` nella cartella madre (unico ingresso).
- Navigatore (F9): attiva i bat di servizio, le stampe e altro; il salvataggio collettivo (`A`: livelli 01-99, radice con file e cartelle libere) è già pronto nel bat. Voce `Z` = ricostruzione del progetto da GitHub, da costruire.
- Il salvataggio locale si lancia con `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` (archivio in `SALVATAGGI`, log in `LOG`).
- I database Access (cartella `MDB` di ogni micro) e `SALVATAGGI` non vanno su git: vivono solo in locale e nei salvataggi.
- **Da decidere:** livello 50 SQLite (`97_REGOLE\SQLITE.md`): nome `50_SQLI` o servizio 96-99, un file o uno per progetto, (`50_SQLI` creato come crate vuoto, `NUOVO_MICRO.ps1` esteso al 50).
