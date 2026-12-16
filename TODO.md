# TODO - da cui riprendere il lavoro (RUST_PROJECT)

Va letto per primo a ogni sessione. Solo attività da fare, **per argomento**: gli argomenti e il loro indice (regola, codice principale) sono nella tabella **Indice per argomento** di `CLAUDE.md`. Le attività concluse vanno in `DONE.md`, sotto lo stesso argomento. Le liste del vecchio progetto Access sono nel salvataggio `SALVATAGGI\RADICE_Backup\RADICE_Backup_2026_12_12` (archivio `.GE614`, file `MSYS_ACCESS_2026-12-12\TODO_MSYS_ACCESS.md`).

Aggiornato: 2026-12-16 (un solo CLAUDE.md, TODO_/DONE_ nei livelli; `04_SPES` aggiornato e rinominato `P04_SPES_`). **F1-F6 concluse; salvataggio e SALVA SU GIT con il loro file di riepilogo; repository separate su GitHub in corso (mancano 9 micro); prossima fase: F7 (micro pilota).**

## ATTIVE
Al massimo 3, con l'argomento tra parentesi quadre.
- **[GIT E GITHUB] Commit e push di chiusura (nulla è ancora su git):** le modifiche del 2026-12-14 (dopo il push delle 23:36) e del 2026-12-15 sono solo in locale, in 22 repository: radice, `01_MASTER_PLAN`, `02_BASE`, `03_CODICI` (file nuovo `OGGETTI\OGGETTI_04_SPES_GE_CASA.csv`), `96_LIB`, `99_MASTER` e i 16 livelli di progetto (rinomine `git mv` di `TODO_`/`DONE_` e `git rm` dei `CLAUDE.md`). Commit solo su richiesta dell'utente; al prossimo giro: salvataggio con T, poi menu `H`, voce 1, T.
- **[SALVATAGGI E LOG] Resta da provare dal navigatore:** selezione con `G` (il file del giro si riscrive con le sole cartelle scelte) e tasto `L`. Fatti il 2026-12-14: domanda del luogo e tasto `T` con il blocco HASH.
- **[CODICE RUST E MASTER] MASTER RUST GENERALE (`99_MASTER\master`): primo scheletro da controllare insieme**; difetti e miglioramenti in `99_MASTER\TODO_99_MASTER.md` (12 punti).

## TODO (per argomento)
0. **Prossimo passo:** F7 micro pilota (`04_CASA\04_TARI`), poi F8 master (`99_MASTER`), F9 navigatore, F10 migrazione degli altri micro.

### NAVIGATORE
1. **Voci per i micro** (regola in `97_REGOLE\NAVIGATORE.md`): nel menu `L`, dentro la cartella di un micro, "collaudo del solo micro" (`cargo test -p <crate>`) e, con F8, "avvia il master con il solo micro".
2. **F9 navigatore completo:** attiva i bat di servizio, le stampe e altro (il salvataggio collettivo `A` e la voce `Z` ci sono già).
3. **Da provare in console vera:** navigatore a due colonne, scelte con le frecce, intestazione; apertura nel browser delle pagine del master plan (incluse GIT E REPOSITORY e il master plan di un livello).
4. **Da provare** (fatto il 2026-12-12, provato solo con tasti simulati): menu `T` (riordino appunti, apertura in Sublime); avvio di Claude dalla cartella madre.
5. **Proposta (2026-12-14), da decidere:** avviso in cima al navigatore "Il navigatore è stato aggiornato: chiudilo e riaprilo" quando `BAT\NAVIGATORE.ps1` è più nuovo dell'avvio. Il 2026-12-14 una prova con T è stata fatta con il codice vecchio.

### SALVATAGGI E LOG
1. **A mano:** mandare nel cestino i due file delle prove del 2026-12-14 in `LOG\SALVATAGGI_LOCALI` (`ULTIMO_SALVATAGGIO.txt`, `ULTIMO_SALVATAGGIO_CASA_LOG.txt`).

### GIT E GITHUB
1. **Da provare a video:** voci 4-5 del menu `H`, REPORT COMMIT e REPORT PUSH; bat git delle cartelle, da Esplora risorse e dal navigatore (dentro una cartella, voce `G`). La voce 1 SALVA SU GIT è provata (2026-12-14).
2. **Controllo dal sito di `RUST_PROJECT`:** il push della radice è fatto (2026-12-14); resta da controllare su GitHub che non ci siano file da non rendere pubblici.
3. **Repository ancora da creare su GitHub** (poche per volta: GitHub ha risposto "troppe repository troppo in fretta"). Dal SALVA SU GIT del 2026-12-14 mancano i 9 micro `RUST_04_AUTO`, `04_ASSI`, `04_BOLL`, `04_LIBR`, `04_IMU`, `04_SPES`, `04_TARI`, `06_MANU`, `06_PATR`; i 4 di `05_COND` (MILL, DF01, BILA, ANAG) non hanno ancora la repository locale (Inizializza); `RUST_20_UTIL` quando sarà definita. Poi SALVA SU GIT (voce 1). Sul sito: ramo predefinito `main` (se GitHub mostra un altro nome) e Topic `rust-project`.
4. **Voce `Z` (costruita il 2026-12-13): da provare in ufficio** dopo che tutti i micro sono su GitHub (oggi la copia nuova si ferma su 12 membri del workspace mancanti) e con `C:\CASA\RUST_GIACOMO\egui_custom` presente. In ufficio la Z resterà "con differenze" finché i micro non sono su GitHub.
5. **Proposta (2026-12-14), da decidere:** nel riepilogo `GIT_CASA_LOG.MD` ogni micro senza repository compare due volte tra gli avvisi, una per il commit e una per il push; si può ridurre a una riga per micro.

### MASTER PLAN
1. **Da provare nel browser** (fatto il 2026-12-12, provato solo con `node --check`): casella combinata più grande, doppio clic apri/chiudi tutto, pulsanti - e +.

### CODICE RUST E MASTER
Nessuna attività oltre a quella ATTIVA e alla fase F7-F8 (passo 0).

### LIVELLI, CODICI E DIPENDENZE
1. **`20_UTIL`** (ex `20_LOG`, rinominata a mano il 2026-12-12) è una cartella di livello **da definire** (a cosa serve, codice, riga nel catalogo): finché non c'è una riga, `BAT\CONTROLLA_LIVELLI.ps1` la segnala come errore (è voluto, è il promemoria). Dentro restano i vecchi log (`NAVIGATORE_LOG.txt`, `NAVIGATORE\`), ignorati da git; regola 7: non si cancellano.
2. **`MSYS_COMANDI.txt`** nella radice è del progetto Access e non funziona qui: da togliere a mano; finché c'è è escluso da git in modo temporaneo (`.gitignore`, poi si toglie la riga).

### ACCESS E SQLITE
1. **ACCESS → SQLite → Rust (strategia decisa il 2026-12-13**, regole in `97_REGOLE\SQLITE.md` e `ACCESS.md`). **Da fare, in ordine:** ~~salvataggio separato~~ (fatto: cartelle `MDB`); ~~rinomina in `04_SPES_GE_CASA.mdb` e catalogo~~ (fatto); a mano: mandare `ACCESS` nel cestino; ~~correzione a 64 bit della copia~~ (fatto il 2026-12-15 per `04_SPES`); repository privata `RUST_50_SQLI_DATI` e cartella `50_SQLI\DATI`; script di sincronizzazione (partendo da `04_SPES`).
2. **Scanner (F6):** provato il 2026-12-15 su un `.mdb` vero (`04_SPES`, 192 oggetti con maschere, report, macro e moduli; 52 fuori schema = gli `ZZ_`). Da fare: decidere se riempire il catalogo con `BAT\SCANNER_MDB.ps1 -Mdb <file> -Riempi` (tabella OGGETTI di `03_CODICI.mdb`), poi passare gli altri `.mdb` dei micro.
3. **Da verificare se ancora aperto:** livello 50 SQLite (`97_REGOLE\SQLITE.md`): nome `50_SQLI` o servizio 96-99, un file o uno per progetto (`50_SQLI` creato come crate vuoto, `NUOVO_MICRO.ps1` esteso al 50). La D2 del 2026-12-13 ha deciso un database per micro.
4. **`04_SPES_GE_CASA.mdb`** (aggiornato dallo zip e rinominato con `P04_SPES_` il 2026-12-15, vedi `DONE.md`): da provare a video in Access la maschera **`P04_SPES_TB00_Frm_01_GESTIONE`** (ex `GE_CASA_Frm01_M01_GESTIONE`): scelta dell'anno (2026 e un anno vecchio: l'elenco deve cambiare), inserimento di un movimento (deve prendere l'anno scelto), chiusura con numerazione, pagine TOTALI con i centesimi, report. **Da decidere dall'utente:** il campo `ENTRATE_lng` del mastro è `Long` (entrate senza centesimi; `USCITE_lng` è `Double`); i 52 oggetti `ZZ_` (prove e copie, fra cui le tabelle copia che gonfiano il file: `ZZ_GE_CASA_Tb01_MASTRO_NW` 6733 righe, `ZZ_GE_CASA_Tb01_MASTRO_XLS` collegata a un `.xls`) da togliere a mano o tenere; `P04_SPES_TB04_MASTRO_ARCHIVIO` (7716 righe) e `P04_SPES_TB02_MASTRO_TMP` (7707) sono in uso dalla maschera; 3 movimenti con anno `0` (12/09/2017, 259 euro in tutto) da assegnare a un anno; 32 movimenti del vecchio `04` (soprattutto doppioni 2002-2003) non sono nel nuovo: vecchio file nel salvataggio `04_SPES_MDB_Backup_2026_12_15`; moduli senza `Option Explicit` (ora `ZZ_Modulo1`, `ZZ_Modulo2_...`, `P04_SPES_TB00_Mdl_12_FILE_OGGETTOFILESISTEM`, `P04_SPES_TB00_Mdl_09_FILE_APRI_PDF`). **Attenzione:** l'esportazione in Excel scrive i fogli con i nomi nuovi delle tabelle (`P04_SPES_TB01_MASTRO`...): un file `.xls` fatto prima ha i fogli con i nomi vecchi. Nel codice restano riferimenti già rotti prima della rinomina (oggetti che non esistono: `GeCasa_Qry01_01_MASTRO`, `GE_CASA_Tb11_POSTA_MOVIM_TMP`, `GE_CASA_TB90_SALVATAGGI_ARCHIVI.mdb`).
5. **Regola dei nomi per i `.mdb` (provvisoria, 2026-12-15, `97_REGOLE\NOMI.md`):** da confermare `TB00` per gli oggetti non legati a una tabella e `TB51`-`TB59` con `DEF_` per le definizioni interne di un `.mdb` esistente (o farle diventare `DFnn` del catalogo).
6. **Rinomina degli altri `.mdb` dei micro** con la stessa regola, quando si comincia a lavorarci: il metodo usato per `04_SPES` (mappa vecchio → nuovo, separatori via, `ZZ_` alle prove, sostituzione solo dentro stringhe e commenti del VBA, `NoSaveCTIWhenDisabled`/`Checksum`/`NameMap` tolti prima di `LoadFromText`, verifica per anno prima e dopo) è descritto in `DONE.md`, ACCESS E SQLITE; gli script di lavoro erano temporanei e vanno rifatti come `BAT\RINOMINA_MDB.ps1` se serve ripeterlo.

### INTERFACCIA
1. **Interfaccia (D6):** studiata la libreria `egui_custom` (`C:\CASA\RUST_GIACOMO\egui_custom`), scheda in `96_LIB\EGUI_CUSTOM.md` e nel master plan (SERVIZI > EGUI_CUSTOM). Da decidere se adottarla per F7 (micro pilota) e se creare `lib_egui`.
2. **Avviso di `egui_custom`** (`unused import picture_picker` in `prelude.rs:40`): compare a ogni clippy/test ma non blocca; la libreria è in sola lettura, si corregge solo nella sua repository (`97_REGOLE\LIB.md`).

### STRUMENTI DI LAVORO
1. **Da provare: finestra ATTIVITA CLAUDE** (menu `G`, voce 5): che si apra da sola alla prossima sessione e che lo stato RAGIONO e l'orologio siano chiari.
2. **Test Ctrl+V** in Windows Terminal (testo e immagine) ancora da riferire; poi decidere se ripristinare il backup di `settings.json`.
3. Nota: Sublime tiene aperta la cartella; va chiuso prima di rinominare o spostare cartelle.

### REGOLE, PIANO E DECISIONI
1. **Decisioni da prendere** (piano, sezione 11): D5 consegna eseguibile o sorgente, D6 interfaccia, D8 HTML del master plan versionato o no (D7 prefisso `P` decisa il 2026-12-15: sì, `P04_SPES_`). Codici da confermare: `COND`, `LOTT`, `BILA`, `SPES` (`IMU` deciso il 2026-12-13).
2. **A mano:** mandare nel cestino `ACCESS\CLAUDE_SUPERATO.txt` (era `ACCESS\CLAUDE.md`, fuori da git; rinominato il 2026-12-15 perché c'è un solo `CLAUDE.md`), poi la cartella `ACCESS` intera (vedi ACCESS E SQLITE, punto 1).
