# NAVIGATORE - voci in uso (GENERATO)

> **File generato** da `01_MAPPE\genera_mappe.py` leggendo `BAT\NAVIGATORE.ps1`: **non si modifica a mano**. Si rigenera con la mappa (menu `P`, voce 2). Le regole del navigatore sono in `97_REGOLE\REGOLE.md`, capitolo 1 NAVIGATORE.

Ingresso unico: `NAVIGATORE_RUST.bat` nella cartella madre. Conferma `SI`: disattivata (`$ConfermaSI = $false`).

## Menu principale

| Lettera | Menu |
|---|---|
| `P` | MAPPE: altre voci, rigenerazione forzata, specifiche del navigatore |
| `R` | RUST: avvia il programma generale in DEBUG (controllo errori) o in RELEASE (versione definitiva) |
| `C` | COLLAUDO E CONTROLLI: fmt, clippy, test e controllo livelli |
| `K` | CATALOGO E MICRO: catalogo dei codici, raccordi, nuovo micro, Access ---> SQLite |
| `S` | SALVATAGGI: salva cartelle, apri SALVATAGGI |
| `G` | CLAUDE E AMBIENTE: Claude, profili, log, finestra ATTIVITA |
| `H` | GIT: SALVA = commit + push di un progetto (con i suoi micro) o T = tutti, pull, report, GitHub |
| `T` | SUBLIME TEXT: riordina gli appunti personali (sezione IDEE), apri in Sublime |
| `L` | LIVELLI E CARTELLE: naviga 01, 02, 03... e i loro micro |

## Tutte le voci

La colonna **Voce** dice dove si trova: `R 1` = menu `R`, voce 1; `rapida M` = azione a una lettera del menu principale; `L > cartella` = dentro una cartella del menu `L`.

| Voce | Cosa fa | Quando compare | File | Programmi | SI | Log |
|---|---|---|---|---|---|---|
| `rapida M` | AVVIO MAPPA: la aggiorna se serve e la apre nel browser | sempre | `01_MAPPE\genera_mappe.py` | python, browser | - | - |
| `rapida Z` | RICOSTRUZIONE DA GITHUB: crea o completa C:\CASA\RUST_PROJECT_NUOVA (la copia in uso non si tocca); chiede SI; alla fine controllo hash e risultato nel Blocco note | sempre | `BAT\RICOSTRUISCI_DA_GITHUB.ps1` | - | - | - |
| `P 1` | Avvia la mappa: la aggiorna se serve e la apre nel browser | sempre | `01_MAPPE\genera_mappe.py` | python, browser | - | - |
| `P 2` | Rigenera la mappa (forzato, dopo modifiche a TODO, DONE, regole, catalogo) e aprila | sempre | `01_MAPPE\genera_mappe.py` | python, browser | - | - |
| `P 3` | Apri la pagina NAVIGATORE (specifiche dei menu) | sempre | `01_MAPPE\genera_mappe.py` | python, browser | - | - |
| `P 4` | Apri TODO generale (attivita da fare) | sempre | `01_MAPPE\genera_mappe.py` | python, browser | - | - |
| `P 5` | Apri DONE generale (cosa e fatto) | sempre | `01_MAPPE\genera_mappe.py` | python, browser | - | - |
| `P 6` | Apri CLAUDE: regole di programmazione e tabella dei menu | sempre | `01_MAPPE\genera_mappe.py` | python, browser | - | - |
| `P 7` | Apri il PIANO di progetto e le decisioni | sempre | `01_MAPPE\genera_mappe.py` | python, browser | - | - |
| `P 8` | Apri il CATALOGO CODICI (tutti i progetti e i micro) | sempre | `01_MAPPE\genera_mappe.py` | python, browser | - | - |
| `P 9` | Apri la mappa di UN livello (04_CASA, 05_COND, ...): chiede il livello | sempre | - | - | - | - |
| `R 1` | PROGRAMMA DEBUG: per controllare gli errori. Compila le ultime modifiche e avvia il programma generale (con la finestra dei log) | sempre | - | cargo | - | `LOG\COMPILA` |
| `R 2` | PROGRAMMA RELEASE: versione definitiva. Se ci sono modifiche le compila in release, poi avvia il programma generale | sempre | - | cargo | - | `LOG\COMPILA` |
| `C 1` | Collaudo: fmt, clippy, test | sempre | - | cargo | - | `LOG\COLLAUDO` |
| `C 2` | Controlla i livelli: catalogo contro cartelle su disco | sempre | `BAT\CONTROLLA_LIVELLI.ps1` | - | - | - |
| `K 1` | Controlla il catalogo dei codici | sempre | `BAT\GENERA_RACCORDI.ps1` | - | - | - |
| `K 2` | Genera i raccordi CODICI_<COD>.MD | sempre | `BAT\GENERA_RACCORDI.ps1` | - | sì | - |
| `K 3` | Ricrea 03_CODICI.mdb dal csv (il vecchio va in SALVATAGGI) | sempre | `BAT\CREA_CATALOGO_MDB.ps1` | - | sì | - |
| `K 4` | Nuovo micro | sempre | `BAT\NUOVO_MICRO.ps1` | - | sì | - |
| `K 5` | Scanner Access: inventario e controllo nomi di un .mdb (lavora su una copia) | sempre | `BAT\SCANNER_MDB.ps1` | - | - | - |
| `K 6` | Ricollega Access: le tabelle collegate di un macro verso i suoi database (prima una prova) | sempre | `BAT\RICOLLEGA_MDB.ps1` | - | sì | - |
| `K 7` | AGGIORNA ACCESS ---> SQLITE: copia i dati di un micro nel database SQLite del macro | sempre | `BAT\AGGIORNA_ACCESS_SQLITE.ps1` | - | - | - |
| `S 1` | SALVA CARTELLE: menu di salvataggio (T tutti, selezione di piu cartelle, console) | sempre | `95_HASH\HASH_RUST.ps1`, `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | Esplora risorse | sì | - |
| `S 2` | Apri la cartella SALVATAGGI | sempre | - | Esplora risorse | - | - |
| `G 1` | Apri Claude in una nuova scheda (RUST_PROJECT) | sempre | `BAT\AVVIA_CLAUDE_RUST_PROJECT.bat` | - | - | - |
| `G 2` | Aggiorna i profili di Windows Terminal | sempre | `BAT\AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1` | - | sì | - |
| `G 3` | Stato di git della sola radice RUST_PROJECT (tutte le repository: menu H, voce 3) | sempre | - | - | - | - |
| `G 4` | Apri la cartella dei log | sempre | - | Esplora risorse | - | - |
| `G 5` | ATTIVITA DI CLAUDE: apre la finestra a parte con stato, orologio e ultime attivita (si apre da sola all'avvio di Claude) | sempre | `BAT\ATTIVITA_CLAUDE.ps1` | - | - | - |
| `H 1` | SALVA SU GIT = COMMIT + PUSH (T = collettivo, oppure un progetto: il macro con i suoi micro dentro): messaggio, commit, poi push con SI | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H 2` | PULL: di un progetto o T = tutti; solo --ff-only e solo senza commit da inviare | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H 3` | STATO in dettaglio: i file modificati di ogni repository (sola lettura) | sempre | - | git | - | - |
| `H 4` | REPORT COMMIT: i salvataggi, collettivi e singoli, con le repository e i codici dei commit | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H 5` | REPORT PUSH: gli invii a GitHub, collettivi e singoli, con quanti commit per repository | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H 6` | Piano delle repository RUST_<NN>_<COD> (una per macro, micro dentro) e controllo dei prerequisiti: sola lettura | sempre | `BAT\GITHUB_PIANO.ps1` | - | - | - |
| `H 7` | Inizializza le repository: git init per cartella e blocco .gitignore dal catalogo (una o T = tutte; nessun commit) | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H U` | UNISCI I MICRO AL MACRO: il .git di un micro (vecchia regola) va in SALVATAGGI\GIT_MICRO_Backup, poi .gitignore del macro (nessun commit) | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H 8` | Collega origin su GitHub (una o T = tutte): dopo aver creato la repository sul sito; chiede l'account | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H B` | BAT GIT DELLE CARTELLE: rigenera in ogni cartella i GIT_<COD>_*.BAT (si usano da Esplora risorse o, dentro la cartella, con la voce G) | sempre | `BAT\GENERA_BAT_GIT.ps1` | - | - | - |
| `H 9` | HASH: crea il file hash dell'originale (CASA); si crea anche a ogni commit collettivo e a ogni salvataggio collettivo | sempre | `95_HASH\HASH_RUST.ps1` | - | - | - |
| `H A` | HASH: verifica questa copia contro l'originale (dopo il pull su un altro PC: ufficio, San Giorno) | sempre | `95_HASH\HASH_RUST.ps1` | - | - | - |
| `T 1` | RIORDINA le idee: rinumera argomenti (##) e idee (###), sposta le idee fuori argomento in DA SMISTARE; il resto del file non cambia | sempre | `BAT\RIORDINA_APPUNTI.ps1` | - | sì | - |
| `T 2` | PROVA del riordino: mostra cosa cambierebbe, senza scrivere il file (risultato nel log LOG\APPUNTI) | sempre | `BAT\RIORDINA_APPUNTI.ps1` | - | sì | `LOG\APPUNTI` |
| `T 3` | Apri README_APPUNTI_PERSONALI.md in Sublime Text | sempre | - | - | - | - |
| `S 1 > T` | TUTTI: ogni cartella 01-99 una per una e la radice (le cartelle MDB no: si spuntano a parte) | sempre | `95_HASH\HASH_RUST.ps1`, `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | - | sì | - |
| `S 1 > U` | tutto il progetto in un archivio (no MDB) | sempre | `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | - | sì | - |
| `S 1 > R` | solo la radice (cartelle e file liberi) | sempre | `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | - | sì | - |
| `S 1 > C` | console del bat (scegli tu) | sempre | `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | - | - | - |
| `S 1 > V` | apri SALVATAGGI | sempre | - | Esplora risorse | - | - |
| `S 1 > L` | ultimo salvataggio | sempre | - | - | - | - |
| `L > cartella C` | Apri Claude qui (scheda con il profilo del livello) | sempre | `BAT\AVVIA_CLAUDE_RUST_PROJECT.bat` | - | - | - |
| `L > cartella S` | Salva questa cartella | solo nelle cartelle di livello (NN_...) | `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | - | sì | - |
| `L > cartella M` | Apri la pagina di questa cartella nella mappa | sempre | `01_MAPPE\genera_mappe.py` | python, browser | - | - |
| `L > cartella G` | GIT di questa cartella: i bat GIT_*.BAT (stato, salva, pull, report, apri o crea su GitHub) | solo se la cartella ha i bat GIT_*.BAT | - | - | - | - |
| `L > cartella E` | Apri in Esplora risorse | sempre | - | Esplora risorse | - | - |
| `L > cartella D` | Mostra TODO_<cartella>.md | sempre | - | - | - | - |
| `L > cartella R` | Mostra il raccordo CODICI_<COD>.MD | solo se la cartella è nel catalogo | - | - | - | - |
| `L > cartella N` | Nuovo micro dentro <COD> | solo nei macro 04-09 e nel livello 96 | `BAT\NUOVO_MICRO.ps1` | - | sì | - |

File di `BAT` che il navigatore non richiama: `LUOGO_LOG.ps1`, `ZIP_7ZIP_INCREMENTALE_{CRIPTA+DECODIFICA_INTERNO}.BAT`, `Zip_N70_CREA_ElencoFile.bat`, `Zip_N70_CRIPTA.bat`, `Zip_N70_DECODIFICA.bat`.

## Aiuto delle voci

Lo stesso testo che il navigatore mostra con `?` AIUTO DI QUESTO MENU (punto 8 della regola 1.1 di `97_REGOLE\REGOLE.md`): massimo 30 righe, poi il rimando alla regola. Voci senza aiuto: nessuna. Aiuti oltre 30 righe: nessuno.

### `menu P` MAPPE: altre voci, rigenerazione forzata, specifiche del navigatore

```
MENU P MAPPE: le pagine HTML generate che spiegano il progetto (non si modificano a mano).
  1 apri: rigenera da solo se una fonte è più recente, poi apre nel browser
  2 rigenera sempre, poi apre: dopo modifiche a TODO, DONE, regole, catalogo o navigatore
  3 pagina NAVIGATORE: menu, voci, file, programmi e log (anche 97_REGOLE\NAVIGATORE_VOCI.md)
  4 TODO e 5 DONE generali, per argomento
  6 CLAUDE: principi, regole d'oro, indice per argomento
  7 PIANO di progetto e decisioni, 8 CATALOGO dei codici
  9 mappa di un solo livello (04_CASA, 05_COND, ...)
Generatore: 01_MAPPE\genera_mappe.py; log in LOG\MAPPE.
La mappa spiega, il navigatore avvia (regola 6 del navigatore).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.8 Mappa

### `menu R` RUST: avvia il programma generale in DEBUG (controllo errori) o in RELEASE (versione definitiva)

```
MENU R RUST: avvio del programma generale (99_PROG\programma_generale), il programma con la finestra PROGRAMMA GENERALE.
Le due voci compilano SOLO SE SERVE: cargo confronta il codice con l'ultima compilazione;
  senza modifiche finisce in pochi secondi ("nessuna modifica"), con modifiche dice quanti crate ha compilato.
  1 PROGRAMMA DEBUG: 98_TARGET\debug\programma_generale.exe, di prova, più lento, con la finestra nera dei log accanto
  2 PROGRAMMA RELEASE: 98_TARGET\release\programma_generale.exe, definitivo, veloce, senza finestra nera (quello del cliente)
LA FINESTRA: titolo; barra dei menu e delle icone con la label del progetto, che si sposta (maniglia ⠿:
  in alto, in basso, libera) e si ridimensiona (70-200%); menu ad albero a sinistra con casella combinata
  (parti di parola, frecce su/giù, Invio; freccia rossa chiude, gialla apre); al centro 12 schede:
  Pagina, Rate TARI (da SQLite), Griglia (prova) ed Esplora SQLite (i database di 50_SQLI\DATI, sola
  lettura), con il navigatore dei record << < [n] di N > >> + -.
  In SERVIZI la funzione AGGIORNA ACCESS -> SQLITE (per ora ricognizione dei database).
ORDINE: dopo una modifica prima la 1 (controllo errori), poi la 2 quando è tutto a posto.
Se la compilazione fallisce il programma generale NON si avvia (si aprirebbe la versione vecchia):
  a video le ultime righe dell'errore, log completo in LOG\COMPILA.
Il collaudo (fmt, clippy, test) sta nel menu C.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 1 NAVIGATORE, sezione Avvio del programma generale e dei micro

### `menu C` COLLAUDO E CONTROLLI: fmt, clippy, test e controllo livelli

```
MENU C COLLAUDO E CONTROLLI: i controlli da fare prima di dichiarare finito un lavoro.
  1 collaudo: cargo fmt --check, cargo clippy --workspace -- -D warnings, cargo test --workspace
    (le righe di cargo in diretta; log in LOG\COLLAUDO)
  2 controllo dei livelli: il catalogo 03_CODICI\CODICI.csv contro le cartelle su disco (sola lettura;
    log in LOG\LIVELLI)
Se un controllo non è stato eseguito si dice; se un test fallisce si riporta l'output.
```

Spiegazione completa: CLAUDE.md, sezione Collaudo

### `menu K` CATALOGO E MICRO: catalogo dei codici, raccordi, nuovo micro, Access ---> SQLite

```
MENU K CATALOGO E MICRO: il catalogo dei codici e i database Access dei micro.
La fonte è 03_CODICI\CODICI.csv (in git): identità = (livello, codice), una riga per macro e per micro.
  1 controlla il catalogo (sola lettura)
  2 genera i raccordi CODICI_<COD>.MD nelle cartelle dei micro
  3 ricrea 03_CODICI.mdb dal csv (vista di lavoro in Access; il vecchio va in SALVATAGGI)
  4 nuovo micro: cartella dal modello, riga nel catalogo, crate nel workspace
  5 scanner Access: inventario e controllo dei nomi di un .mdb (su una copia, sola lettura)
  6 ricollega Access: tabelle collegate di un macro verso i database del macro stesso
  7 AGGIORNA ACCESS ---> SQLITE: i database SQLite dei micro dai loro .mdb (oggi ricognizione)
Le voci che scrivono mostrano prima cosa faranno. Ordine tipico dopo un micro nuovo: 4, poi 3.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 4 NOMI e 97_REGOLE\REGOLE.md, capitolo 5 ACCESS

### `menu S` SALVATAGGI: salva cartelle, apri SALVATAGGI

```
MENU S SALVATAGGI: copie locali del progetto in SALVATAGGI (non su git; non sostituiscono commit e push).
  1 SALVA CARTELLE: sottomenu (T tutti, selezione con Spazio e G, U tutto in un archivio, R radice, console)
  2 apre la cartella SALVATAGGI
COME SALVA: un archivio incrementale al giorno per crate, SALVATAGGI\<NOME>_Backup\<NOME>_Backup_<AAAA_MM_GG>,
  zip fatto con 7-Zip e rinominato .GE614; non salva 98_TARGET, SALVATAGGI, LOG.
  Le cartelle MDB (database Access, grandi) si salvano a parte, solo quando si spuntano.
DOVE SI LEGGE: LOG\SALVATAGGI_LOCALI\SALVATAGGIO_<LUOGO>_LOG.MD, il riepilogo del giro, si apre da solo.
Non si cancella mai un salvataggio di un giorno precedente (regola d'oro 7): il vecchio nel cestino a mano.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.3 Salvataggi locali

### `menu G` CLAUDE E AMBIENTE: Claude, profili, log, finestra ATTIVITA

```
MENU G CLAUDE E AMBIENTE: gli strumenti di lavoro.
  1 apre Claude in una nuova scheda di Windows Terminal, nella radice
  2 aggiorna i profili di Windows Terminal (uno per livello, con il suo colore; backup di settings.json)
  3 git status della sola radice (tutte le repository: menu H, voce 3)
  4 apre la cartella LOG
  5 finestra ATTIVITA CLAUDE: orologio e attività di Claude, in una finestra a parte
Claude di un livello o di un micro: menu L, dentro la cartella, voce C.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 2 PROCESSO, sezione Schede di Windows Terminal e Claude

### `menu H` GIT: SALVA = commit + push di un progetto (con i suoi micro) o T = tutti, pull, report, GitHub

```
MENU H GIT: salvare il lavoro su GitHub e controllarlo.
REPOSITORY: una per ogni macro, con dentro i suoi micro (RUST_04_CASA, ...), RUST_PROJECT per la radice
  e i servizi RUST_01_MAPPE, RUST_03_CODICI, RUST_99_PROG, RUST_95_HASH. Tutte pubbliche.
LAVORO DI TUTTI I GIORNI:
  1 SALVA SU GIT = commit + push (il push sempre con SI) di un progetto o T = tutti
  2 PULL --ff-only (prima del pull il push), 3 STATO in dettaglio
  4 REPORT COMMIT e 5 REPORT PUSH, dal più recente
IMPOSTAZIONE (una volta): 6 piano e prerequisiti, 7 inizializza, U unisci i micro al macro,
  8 collega origin, B rigenera i bat git delle cartelle
HASH: 9 crea l'impronta di casa, A verifica questa copia contro quella di casa.
REGOLE: commit solo su richiesta, push solo con SI, mai --force; in ufficio niente commit (regola d'oro 8).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git, regola 2.2 File hash

### `menu T` SUBLIME TEXT: riordina gli appunti personali (sezione IDEE), apri in Sublime

```
MENU T SUBLIME TEXT: il file personale README_APPUNTI_PERSONALI.md (non va su git, non è una fonte).
  1 RIORDINA la sezione ## IDEE: rinumera argomenti (## NN) e idee (### NN.MM), il resto non cambia
  2 PROVA del riordino: mostra cosa cambierebbe, senza scrivere
  3 apre il file in Sublime Text
Idea nuova: "### TITOLO" in fondo al suo argomento; argomento nuovo: "## NOME"; lo script mette i numeri.
```

Spiegazione completa: BAT\RIORDINA_APPUNTI.ps1 (intestazione)

### `menu L` LIVELLI E CARTELLE: naviga 01, 02, 03... e i loro micro

```
MENU L LIVELLI E CARTELLE: le cartelle del progetto, lette dal disco (crescono da sole).
MUOVERSI: Invio entra in una cartella, ESC sale di un livello, 0 o Home torna al menu principale, Q esce.
DENTRO UNA CARTELLA, le azioni (alcune solo dove servono):
  C Claude in quella cartella, S salva la cartella, M sua pagina nella mappa,
  G bat git della cartella, E Esplora risorse, D TODO del livello, R raccordo CODICI_<COD>.MD,
  N nuovo micro dentro il macro
Con ? dentro la cartella, la spiegazione di ognuna.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 1.5 Uso

### `rapida M` AVVIO MAPPA: la aggiorna se serve e la apre nel browser

```
A COSA SERVE: aprire la mappa HTML sempre aggiornata, con un tasto.
COSA FA, in ordine:
  1. confronta 01_MAPPE\MAPPA_GENERALE.html con le sue fonti: i .md di radice e livelli, CODICI.csv,
     il generatore e il suo modello, parole_chiave.csv, gli script .ps1 e .bat di BAT (pagina NAVIGATORE)
  2. se una fonte è più recente scrive MAPPA DA AGGIORNARE con il file più nuovo e la rigenera (Python)
  3. apre la mappa nel browser
NON CHIEDE NULLA. Log della rigenerazione in LOG\MAPPE.
La mappa spiega e basta: da lì non parte nessun programma, ogni avvio si fa dal navigatore.
È la stessa voce di menu P, voce 1 (tenuta qui per comodità). Per forzare la rigenerazione: menu P, voce 2.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.8 Mappa

### `rapida Z` RICOSTRUZIONE DA GITHUB: crea o completa C:\CASA\RUST_PROJECT_NUOVA (la copia in uso non si tocca); chiede SI; alla fine controllo hash e risultato nel Blocco note

```
A COSA SERVE: avere su questo PC (ufficio, San Giorno, PC nuovo) una copia completa del progetto presa da GitHub,
  senza toccare la copia in uso. CASA è l'origine di tutto: la Z porta qui l'ultimo lavoro salvato a casa.

COSA FA, in ordine:
  1. mostra la schermata COSA FA e chiede SI; il luogo è quello scelto all'avvio (a casa PROVA_CASA)
  2. destinazione SEMPRE C:\CASA\RUST_PROJECT_NUOVA, ovunque sia il navigatore che la lancia
  3. scarica da GitHub, per ogni repository: cartella assente o vuota -> git clone; con .git -> git pull --ff-only;
     piena senza .git -> ERRORE, non si tocca (regola 7); non esistente su GitHub -> avviso, saltata
     ordine: radice RUST_PROJECT, servizi (03_CODICI per primo: porta il catalogo; poi 01, 99, 95_HASH),
     poi i macro del catalogo RUST_<NN>_<COD>, che portano con sé i loro micro
  4. controlla la copia: membri del workspace presenti (se ne manca uno cargo non compila: errore)
     e libreria egui_custom in C:\CASA\RUST_GIACOMO (se manca: avviso, il programma generale non compila)
  5. CONTROLLO HASH, da solo: sulla cartella NUOVA, prima della rinomina, contro 95_HASH\HASH_RUST_CASA.txt
     appena arrivato da GitHub (l'impronta dell'ultimo SALVA di casa). Dopo la rinomina NON si ripete.
  6. scrive LOG\RICOSTRUZIONE\RIC_<data_ora>_LOG.txt (copiato anche nella NUOVA) e lo apre nel Blocco note:
     RISULTATO FINALE con CONTROLLO HASH IDENTICO / DIFFERENZE / NON VERIFICATO, DOVE, QUANDO, CONTRO, LUOGO,
     riepilogo ed ESITO (0 OK, 1 avvisi, 2 errori)

DOPO, a mano (navigatore, Sublime e terminali CHIUSI: il navigatore gira dentro la radice e non può rinominarla):
  a. C:\CASA\RUST_PROJECT  ->  RUST_PROJECT_OLD  (se esiste)
  b. C:\CASA\RUST_PROJECT_NUOVA  ->  RUST_PROJECT
  c. NAVIGATORE_RUST.bat della nuova, poi collaudo: menu C, voce 1 (la prima compilazione è lunga)
  d. avvio del programma generale: menu R, voce 1: deve aprirsi la finestra PROGRAMMA GENERALE
  e. la _OLD non si cancella da sola: nel cestino a mano, quando sei sicuro

NON TORNANO da GitHub: SALVATAGGI, LOG, 98_TARGET (si ricompila), cartelle MDB dei micro,
  .claude (hook della finestra ATTIVITA CLAUDE: si ricreano) e i file personali.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Ricostruzione

### `P 1` Avvia la mappa: la aggiorna se serve e la apre nel browser

```
COSA FA: se una fonte (.md, catalogo, generatore, script di BAT) è più recente dell'HTML lo rigenera,
  poi apre 01_MAPPE\MAPPA_GENERALE.html nel browser. Non chiede nulla.
Stessa voce dell'azione rapida M del menu principale.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.8 Mappa

### `P 2` Rigenera la mappa (forzato, dopo modifiche a TODO, DONE, regole, catalogo) e aprila

```
COSA FA: rigenera SEMPRE (01_MAPPE\genera_mappe.py), anche senza fonti più recenti, poi apre.
SCRIVE: 01_MAPPE\MAPPA_GENERALE.html (generale), <NN_PROGETTO>\MAPPA_<NN_PROGETTO>.html per
  ogni progetto (fuori da git) e 97_REGOLE\NAVIGATORE_VOCI.md (voci e aiuti del navigatore).
A VIDEO: i file scritti, gli AVVISI (per esempio una voce del navigatore senza aiuto) ed ESITO.
Log in LOG\MAPPE.
QUANDO: dopo modifiche a TODO, DONE, regole, catalogo o navigatore.
DOPO: controlla che la novità compaia nelle pagine (lista di chiusura del navigatore, passo 4).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.8 Mappa

### `P 3` Apri la pagina NAVIGATORE (specifiche dei menu)

```
Apre nel browser SERVIZI > NAVIGATORE: i menu e le voci con file, programmi e log (aggiorna prima se serve).
È la versione HTML di 97_REGOLE\NAVIGATORE_VOCI.md (generato).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 1 NAVIGATORE

### `P 4` Apri TODO generale (attivita da fare)

```
Apre nel browser la pagina del TODO generale (TODO.md della radice, per argomento); aggiorna prima se serve.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.8 Mappa

### `P 5` Apri DONE generale (cosa e fatto)

```
Apre nel browser la pagina del DONE generale (DONE.md della radice, per argomento); aggiorna prima se serve.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.8 Mappa

### `P 6` Apri CLAUDE: regole di programmazione e tabella dei menu

```
Apre nel browser la pagina di CLAUDE.md: principi, regole d'oro, indice per argomento; aggiorna prima se serve.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.8 Mappa

### `P 7` Apri il PIANO di progetto e le decisioni

```
Apre nel browser PIANO_PROGETTO_RUST.md: fasi e decisioni (aperte e prese); aggiorna prima se serve.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.8 Mappa

### `P 8` Apri il CATALOGO CODICI (tutti i progetti e i micro)

```
Apre nel browser il catalogo dei codici (03_CODICI\CODICI.csv): tutti i progetti e i micro; aggiorna prima se serve.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 4 NOMI

### `P 9` Apri la mappa di UN livello (04_CASA, 05_COND, ...): chiede il livello

```
CHIEDE il livello (elenco con le frecce) e apre <livello>\MAPPA_<livello>.html.
Se l'elenco è vuoto: rigenera con la voce 2 (le pagine di livello nascono insieme al generale).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.8 Mappa

### `R 1` PROGRAMMA DEBUG: per controllare gli errori. Compila le ultime modifiche e avvia il programma generale (con la finestra dei log)

```
A COSA SERVE: controllare gli errori dopo una modifica.
COSA FA, in ordine:
  1. cargo build --workspace: compila solo le modifiche (senza modifiche: pochi secondi)
  2. a video "nessuna modifica dall'ultima compilazione" oppure quanti crate ha compilato
  3. avvia 98_TARGET\debug\programma_generale.exe: di prova, più lento, con la finestra nera dei log accanto
Se la compilazione fallisce il programma generale NON si avvia (si aprirebbe la versione vecchia):
  a video le ultime 12 righe dell'errore.
DOVE SCRIVE: LOG\COMPILA\CMP_debug_<data_ora>_LOG.txt.
Il programma generale scrive debug nel titolo e nella barra in alto (in colore di avviso).
In alto: titolo, poi barra dei menu e delle icone (si sposta con la maniglia ⠿); al centro 12 schede.
DOPO: se è tutto a posto, voce 2 PROGRAMMA RELEASE.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 1 NAVIGATORE, sezione Avvio del programma generale e dei micro

### `R 2` PROGRAMMA RELEASE: versione definitiva. Se ci sono modifiche le compila in release, poi avvia il programma generale

```
A COSA SERVE: la versione definitiva, quella del cliente.
COSA FA, in ordine:
  1. cargo build --workspace --release: compila solo se ci sono modifiche non ancora compilate in release
  2. avvia 98_TARGET\release\programma_generale.exe: veloce, senza finestra nera
Se la compilazione fallisce il programma generale NON si avvia: a video le ultime righe dell'errore.
DOVE SCRIVE: LOG\COMPILA\CMP_release_<data_ora>_LOG.txt.
Il programma generale scrive release nel titolo e nella barra in alto (in verde).
QUANDO: dopo la voce 1, quando con il debug è tutto a posto. La prima release è lunga.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 1 NAVIGATORE, sezione Avvio del programma generale e dei micro

### `C 1` Collaudo: fmt, clippy, test

```
COSA FA, in ordine (tutti e tre, anche se uno fallisce):
  1. cargo fmt --check: il codice del workspace è formattato come vuole rustfmt (non modifica nulla; mai --all, che tocca egui_custom)
  2. cargo clippy --workspace -- -D warnings: il controllore del codice; ogni avviso è un errore
     (controlla anche i commenti //! e /// richiesti dalla regola d'oro 11)
  3. cargo test --workspace: tutti i test
A VIDEO: le righe di cargo in diretta; per ogni passo OK o ERRORE con le ultime righe dell'errore.
DOVE SCRIVE: LOG\COLLAUDO\COL_<data_ora>_LOG.txt con l'output completo; in fondo ESITO OK o ERRORE.
QUANDO: prima di dichiarare finito un lavoro. Un passo fallito si corregge; se si dichiara, con l'output.
La prima volta (o dopo la Z) è lunga: 98_TARGET si ricompila.
```

Spiegazione completa: CLAUDE.md, sezione Collaudo; 97_REGOLE\REGOLE.md, capitolo 3 RUST

### `C 2` Controlla i livelli: catalogo contro cartelle su disco

```
COSA FA: confronta il catalogo (03_CODICI\CODICI.csv) con le cartelle su disco. Non modifica nulla.
ERRORI: cartella o Cargo.toml mancanti per un ATTIVO, crate con nome diverso, cartella NN_XXXX fuori catalogo,
  TODO_/DONE_ mancanti, un CLAUDE.md fuori dalla radice. AVVISI: micro proposti non ancora creati.
DOVE SCRIVE: LOG\LIVELLI\LIV_<data_ora>_LOG.txt. Esito 0 OK, 1 avvisi, 2 errore.
```

Spiegazione completa: CLAUDE.md (Regole dei microprogetti) e 97_REGOLE\REGOLE.md, capitolo 4 NOMI

### `K 1` Controlla il catalogo dei codici

```
COSA FA: controlla 03_CODICI\CODICI.csv senza scrivere nulla (GENERA_RACCORDI.ps1 -SoloControlli).
ERRORI: (livello, codice) o crate doppi, padre mancante, cartella incoerente con livello e padre, cicli, formato dei codici.
AVVISI: cartella o crate non ancora creati (micro solo proposto).
DOVE SCRIVE: LOG\RACCORDI\RAC_<data_ora>_LOG.txt. Esito 0 OK, 1 avvisi, 2 errore.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 4 NOMI

### `K 2` Genera i raccordi CODICI_<COD>.MD

```
COSA FA: gli stessi controlli della voce 1; senza errori scrive CODICI_<COD>.MD in ogni cartella che esiste.
  Un raccordo scritto a mano (senza intestazione GENERATO) non si tocca. I raccordi non si modificano: si cambia il csv.
DOVE SCRIVE: le cartelle dei micro; log in LOG\RACCORDI.
QUANDO: dopo ogni modifica a CODICI.csv.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 4 NOMI

### `K 3` Ricrea 03_CODICI.mdb dal csv (il vecchio va in SALVATAGGI)

```
COSA FA: ricrea 03_CODICI\03_CODICI.mdb dallo schema, importa CODICI.csv e controlla che coincidano.
  Il vecchio .mdb non si cancella: va in SALVATAGGI\03_CODICI_Backup. Il .mdb è una vista: la fonte è il csv.
DOVE SCRIVE: LOG\CATALOGO\CAT_<data_ora>_LOG.txt.
QUANDO: dopo una riga nuova nel catalogo (per esempio dopo la voce 4).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 5 ACCESS

### `K 4` Nuovo micro

```
CHIEDE, in ordine:
  1. il codice: 3 o 4 lettere maiuscole (unico dentro il macro), oppure DFnn / TBnn / UTnn
  2. se il codice non è ancora nel catalogo: livello del progetto (04-09), codice del padre, nome esteso
COSA FA:
  1. PROVA: mostra cosa farebbe, senza scrivere nulla
  2. alla conferma: crea la cartella e i file dal modello 02_BASE\TEMPLATE_MICRO,
     aggiunge la riga a 03_CODICI\CODICI.csv (se nuovo) e il crate ai members di Cargo.toml,
     rigenera i raccordi CODICI_<COD>.MD e prova cargo check -p <crate>
Non cancella e non sovrascrive mai un file. Un codice già nel catalogo si completa soltanto.
DOVE SCRIVE: LOG\NUOVO_MICRO\NMI_<data_ora>_LOG.txt.
DOPO: menu K, voce 3 (il .mdb del catalogo non si aggiorna da solo); i bat git con menu H, voce B.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 4 NOMI e CLAUDE.md (Regole dei microprogetti)

### `K 5` Scanner Access: inventario e controllo nomi di un .mdb (lavora su una copia)

```
CHIEDE: il percorso del .mdb.
COSA FA: lavora su una copia in %TEMP%, in sola lettura: inventario degli oggetti e controllo dei nomi.
DOVE SCRIVE: 03_CODICI\OGGETTI\OGGETTI_<mdb>.csv (in git). Il database non si modifica.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 5.4 Lettura della struttura (scanner)

### `K 6` Ricollega Access: le tabelle collegate di un macro verso i suoi database (prima una prova)

```
REGOLA: ogni tabella collegata punta al database del macro in cui la tabella è locale (il proprietario),
  mai a un altro macro o a cartelle fuori dal progetto.
CHIEDE: la cartella del macro (per esempio 05_COND).
COSA FA, in ordine:
  1. PROVA (-Prova): elenca cosa cambierebbe, senza toccare i database
  2. alla conferma ricollega le tabelle come nella prova
  3. ultima domanda: togliere anche i collegamenti senza origine nel macro (ROTTO nella prova)
QUANDO: dopo aver spostato o rinominato un database del macro; una tabella che sta fuori
  si importa prima nel database di un micro del macro, che ne diventa il proprietario.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 5 ACCESS

### `K 7` AGGIORNA ACCESS ---> SQLITE: copia i dati di un micro nel database SQLite del macro

```
A COSA SERVE: portare i dati Access di un micro nel database SQLite del suo macro
  (50_SQLI\DATI\<NN>_<MACRO>.sqlite, uno per macro), da cui li leggono il programma generale e le finestre Rust.
CHIEDE: il codice del micro (per esempio ANAG); Invio vuoto = solo RICOGNIZIONE di tutti i micro.
COSA FA con un micro che ha SQLITE_COPIA.csv nella sua cartella (oggi: ANAG):
  1. legge con DAO, in sola lettura, le tabelle Access elencate nel file
  2. in una sola transazione: record nuovi inseriti, diversi aggiornati, tolti in Access ATTIVO = 0
  3. controllo finale tabella per tabella; se qualcosa non torna non salva niente
RICOGNIZIONE: dice micro per micro COPIA PRONTA, DA PREPARARE (manca SQLITE_COPIA.csv) o SOLO SQLITE.
PRIMA: chiudi il programma generale e le finestre Rust che usano il database.
STESSA FUNZIONE nel programma generale (solo ricognizione): SERVIZI > AGGIORNA ACCESS -> SQLITE, pulsante Avvia.
DOVE SCRIVE: LOG\SQLITE\SQL_<data_ora>_LOG.txt. Esito 0 fatto, 2 errore.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 6.7 Sincronizzazione Access -> SQLite

### `S 1` SALVA CARTELLE: menu di salvataggio (T tutti, selezione di piu cartelle, console)

```
Apre il sottomenu SALVA CARTELLE (BAT\SALVATAGGIO_LOCALE_7ZIP.BAT): per ogni cartella la data
  dell'ultimo salvataggio.
TASTI:
  T TUTTI: prima crea l'impronta HASH, poi salva ogni cartella 01-99 una per una e la radice
    (le cartelle MDB no); in cima al riepilogo il blocco HASH = OK
  Spazio spunta una riga, G salva le spuntate (anche le cartelle ...\MDB), X toglie le spunte
  U tutto il progetto in un archivio solo (no MDB), R solo la radice (file liberi, .git, .cargo, BAT)
  C console del bat (scegli tu), V apre SALVATAGGI, L rilegge il riepilogo dell'ultimo giro
  Invio o ESC torna al menu
DOVE SCRIVE: SALVATAGGI\<NOME>_Backup\<NOME>_Backup_<AAAA_MM_GG>\ (archivio .GE614 incrementale del giorno);
  riepilogo del giro in LOG\SALVATAGGI_LOCALI\SALVATAGGIO_<LUOGO>_LOG.MD, aperto nel Blocco note,
  con una riga per cartella (esito, avvisi, errori, log) ed ESITO DEL GIRO.
Non cancella e non sovrascrive mai un archivio di un giorno precedente.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.3 Salvataggi locali, regola 2.4 Log

### `S 2` Apri la cartella SALVATAGGI

```
Apre SALVATAGGI in Esplora risorse. Il vecchio si manda nel cestino solo a mano (regola d'oro 7).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.3 Salvataggi locali

### `G 1` Apri Claude in una nuova scheda (RUST_PROJECT)

```
Apre Claude in una nuova scheda di Windows Terminal nella radice (AVVIA_CLAUDE_RUST_PROJECT.bat).
Per un livello o un micro: menu L, dentro la cartella, voce C.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 2 PROCESSO, sezione Schede di Windows Terminal e Claude

### `G 2` Aggiorna i profili di Windows Terminal

```
COSA FA: un profilo per la radice, per ogni livello NN_CODICE e per BAT, ognuno con il suo colore, che apre claude lì.
  Prima di scrivere fa il backup di settings.json; i profili ACCESS del vecchio progetto non si toccano.
QUANDO: quando nasce un livello nuovo.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 2 PROCESSO, sezione Schede di Windows Terminal e Claude

### `G 3` Stato di git della sola radice RUST_PROJECT (tutte le repository: menu H, voce 3)

```
Sola lettura: git status della sola radice RUST_PROJECT. Tutte le repository: menu H, voce 3.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `G 4` Apri la cartella dei log

```
Apre LOG in Esplora risorse: una cartella per funzione, un file nuovo a ogni esecuzione,
  e il registro del luogo NAVIGATORE_<LUOGO>_LOG.MD. I log non si cancellano (regola d'oro 7).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.4 Log

### `G 5` ATTIVITA DI CLAUDE: apre la finestra a parte con stato, orologio e ultime attivita (si apre da sola all'avvio di Claude)

```
COSA FA: apre la finestra ATTIVITA CLAUDE in una finestra di Windows Terminal a parte (wt -w ATTIVITA);
  se è già aperta non ne apre una seconda.
COSA MOSTRA: in alto lo stato con l'orologio (da quanto dura):
  LAVORO (un comando in corso), RAGIONO (tra un comando e l'altro), ASPETTO TE (permesso o risposta),
  FERMO (ha finito); sotto, le attività dalla più recente (in alto) alla precedente.
DA DOVE: gli hook di .claude\settings.local.json chiamano BAT\attivita_claude.py, che scrive
  LOG\CLAUDE_ATTIVITA\CLAUDE_ATTIVITA_<AAAA_MM_GG>.log.
Si apre da sola all'avvio di Claude. Se resta vuota (NESSUNA ATTIVITA REGISTRATA OGGI) mancano gli hook:
  .claude non va su git e non torna con un pull o con la Z.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 2 PROCESSO, sezione Schede di Windows Terminal e Claude

### `H 1` SALVA SU GIT = COMMIT + PUSH (T = collettivo, oppure un progetto: il macro con i suoi micro dentro): messaggio, commit, poi push con SI

```
CHIEDE, in ordine:
  1. il progetto: un macro (con tutti i suoi micro dentro), la sola radice RUST_PROJECT, o T = tutti;
     accanto a ognuno lo stato: modifiche, commit da inviare, non collegata a GitHub
  2. il messaggio del commit (solo se ci sono modifiche; vuoto = annulla)
COSA FA, in ordine:
  1. commit delle repository scelte (con T: anche l'impronta HASH, prima di RUST_95_HASH)
  2. mostra cosa parte e dove, poi PUSH solo se scrivi SI
     senza SI i commit restano locali e partono con il prossimo SALVA (anche senza modifiche nuove)
  3. una repository senza origin si collega da sola; se non esiste su GitHub si salta e alla fine
     compare nell'elenco da creare, con il suo bat GIT_<COD>_7_CREA_GITHUB.BAT
RIFIUTA il commit se un micro ha ancora un suo .git (menu H, voce U) o se manca il blocco .gitignore.
DOVE SCRIVE: LOG\GIT\GIT_<LUOGO>_LOG.MD, riscritto a ogni SALVA e aperto nel Blocco note:
  tabella REPOSITORY / COMMIT / PUSH, totali, ESITO, avvisi ed errori. Storico in GIT_Salva_*_LOG.txt.
Mai --force. In ufficio niente commit (regola d'oro 8).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `H 2` PULL: di un progetto o T = tutti; solo --ff-only e solo senza commit da inviare

```
CHIEDE: il progetto (macro con i suoi micro, radice) o T = tutti.
COSA FA: git pull --ff-only di ogni repository scelta.
RIFIUTA (e non tocca nulla) se ci sono commit da inviare (prima del pull il push),
  modifiche locali o storie diverse da GitHub.
QUANDO: in ufficio o a San Giorno per avere il lavoro salvato a casa.
  La sola radice si aggiorna già all'avvio del navigatore (fuori casa); i macro con questa voce o con la Z.
DOPO: menu H, voce A (verifica hash) per controllare che la copia sia uguale a quella di casa.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `H 3` STATO in dettaglio: i file modificati di ogni repository (sola lettura)

```
Sola lettura: git status di RUST_PROJECT e di ogni repository dei macro, con i file modificati.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `H 4` REPORT COMMIT: i salvataggi, collettivi e singoli, con le repository e i codici dei commit

```
Sola lettura: i commit dal più recente, con repository e codici; COLLETTIVO = stesso messaggio, stesso giorno,
  in più repository. Il report resta anche in LOG\GIT.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `H 5` REPORT PUSH: gli invii a GitHub, collettivi e singoli, con quanti commit per repository

```
Sola lettura: gli invii a GitHub dal più recente, con quanti commit per repository;
  COLLETTIVO = invii a meno di 5 minuti l'uno dall'altro. Il report resta anche in LOG\GIT.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `H 6` Piano delle repository RUST_<NN>_<COD> (una per macro, micro dentro) e controllo dei prerequisiti: sola lettura

```
Sola lettura: le repository RUST_<NN>_<COD> previste dal catalogo e cosa manca (git, origin, micro da unire).
Non crea, non fa commit e non fa push. Log: LOG\GITHUB\GHB_<data_ora>_LOG.txt.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `H 7` Inizializza le repository: git init per cartella e blocco .gitignore dal catalogo (una o T = tutte; nessun commit)

```
CHIEDE: una cartella o T = tutte.
COSA FA: git init dove manca e blocco .gitignore generato dal catalogo. Nessun commit.
QUANDO: una volta, per un macro o un servizio nuovo.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `H U` UNISCI I MICRO AL MACRO: il .git di un micro (vecchia regola) va in SALVATAGGI\GIT_MICRO_Backup, poi .gitignore del macro (nessun commit)

```
COSA FA: il .git di un micro della vecchia regola non si cancella, va in SALVATAGGI\GIT_MICRO_Backup;
  poi riscrive il .gitignore del macro. Nessun commit.
QUANDO: se il commit di un macro rifiuta perché un micro ha ancora un suo .git.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `H 8` Collega origin su GitHub (una o T = tutte): dopo aver creato la repository sul sito; chiede l'account

```
CHIEDE: una cartella o T = tutte, poi l'account GitHub.
COSA FA: imposta origin https://github.com/<account>/RUST_<NN>_<COD>.git; un origin già impostato non si cambia.
PRIMA: crea sul sito la repository vuota (lo script non crea repository su GitHub).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `H B` BAT GIT DELLE CARTELLE: rigenera in ogni cartella i GIT_<COD>_*.BAT (si usano da Esplora risorse o, dentro la cartella, con la voce G)

```
COSA FA: riscrive in ogni cartella del catalogo e nei servizi i 7 bat GIT_<COD>_<N>_<ATTIVITA>.BAT
  (stato, salva, pull, report commit e push, apri e crea su GitHub). Sono generati: non si modificano a mano.
Log: LOG\GIT\GENERA_BAT_GIT_<data_ora>_LOG.txt.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `H 9` HASH: crea il file hash dell'originale (CASA); si crea anche a ogni commit collettivo e a ogni salvataggio collettivo

```
A COSA SERVE: l'impronta di casa, per controllare che una copia su un altro PC sia identica.
COSA FA: scrive 95_HASH\HASH_RUST_CASA.txt (95_HASH\HASH_RUST.ps1 -Azione Genera):
  [REPOSITORY] con il commit di ognuna, [FILE] con lo SHA-256 di ogni file di codice
  (.rs .toml .lock .md .ps1 .bat .py .csv .sql, .gitignore, .gitattributes; senza i CR di fine riga);
  esclusi log, salvataggi, build, .mdb, HTML generati.
SI CREA ANCHE DA SOLO: a ogni commit collettivo (SALVA con T) e a ogni salvataggio T.
QUANDO a mano: a casa, che è l'originale. Esito 0 OK, 2 errore.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.2 File hash di controllo

### `H A` HASH: verifica questa copia contro l'originale (dopo il pull su un altro PC: ufficio, San Giorno)

```
COSA FA: confronta questa copia con 95_HASH\HASH_RUST_CASA.txt (l'impronta dell'ultimo SALVA di casa)
  e scrive 95_HASH\CONFRONTO_RUST_<LUOGO>.txt con i file diversi, mancanti o in più.
IL LUOGO è quello scelto all'avvio del navigatore; a casa vale PROVA_CASA (e mostra come differenze
  le modifiche non ancora salvate).
QUANDO: in ufficio o a San Giorno, dopo un pull. Dopo la Z non serve: la Z lo fa da sola.
ESITO: 0 identico, 1 differenze, 2 errore.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.2 File hash di controllo

### `T 1` RIORDINA le idee: rinumera argomenti (##) e idee (###), sposta le idee fuori argomento in DA SMISTARE; il resto del file non cambia

```
COSA FA: nella sezione ## IDEE di README_APPUNTI_PERSONALI.md rinumera argomenti (## NN) e idee (### NN.MM);
  le idee prima del primo argomento vanno in DA SMISTARE; il resto del file non cambia.
PRIMA: salva il file se è aperto in Sublime con modifiche. Copia del file in SALVATAGGI\RADICE_Backup.
Per vedere prima cosa cambia: voce 2.
```

Spiegazione completa: BAT\RIORDINA_APPUNTI.ps1 (intestazione)

### `T 2` PROVA del riordino: mostra cosa cambierebbe, senza scrivere il file (risultato nel log LOG\APPUNTI)

```
Come la voce 1 ma senza scrivere il file: mostra cosa cambierebbe; risultato in LOG\APPUNTI.
```

Spiegazione completa: BAT\RIORDINA_APPUNTI.ps1 (intestazione)

### `T 3` Apri README_APPUNTI_PERSONALI.md in Sublime Text

```
Apre il file in Sublime Text (cercato in C:\Program Files). Sublime tiene aperta la cartella: chiudilo
  prima di rinominare o spostare cartelle.
```

Spiegazione completa: BAT\RIORDINA_APPUNTI.ps1 (intestazione)

### `L > cartella C` Apri Claude qui (scheda con il profilo del livello)

```
Apre Claude in una nuova scheda, con il profilo del livello, partendo da questa cartella.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 2 PROCESSO, sezione Schede di Windows Terminal e Claude

### `L > cartella S` Salva questa cartella

```
Salva solo questa cartella (con i micro sotto, senza MDB) in SALVATAGGI, archivio incrementale del giorno.
Il riepilogo del giro si apre nel Blocco note. Più cartelle insieme: menu S, voce 1.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.3 Salvataggi locali

### `L > cartella M` Apri la pagina di questa cartella nella mappa

```
Apre nel browser la pagina di questa cartella nella mappa (aggiorna prima se serve).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.8 Mappa

### `L > cartella G` GIT di questa cartella: i bat GIT_*.BAT (stato, salva, pull, report, apri o crea su GitHub)

```
Elenco dei bat GIT_<COD>_*.BAT della cartella: stato, salva, pull, report, apri o crea su GitHub.
Valgono per questa cartella con i micro sotto; per un micro push e pull valgono per tutta la repository del macro.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 2.1 Git

### `L > cartella E` Apri in Esplora risorse

```
Apre questa cartella in Esplora risorse.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, regola 1.5 Uso

### `L > cartella D` Mostra TODO_<cartella>.md

```
Mostra a video le prime 40 righe di TODO_<cartella>.md: dove ripartire nel livello (max 3 attività ATTIVE).
```

Spiegazione completa: CLAUDE.md, Regole dei microprogetti, R6

### `L > cartella R` Mostra il raccordo CODICI_<COD>.MD

```
Mostra a video CODICI_<COD>.MD, generato dal catalogo: identità, padre, crate, link alla mappa.
Non si modifica a mano: si cambia CODICI.csv e si rigenera (menu K, voce 2).
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 4 NOMI

### `L > cartella N` Nuovo micro dentro <COD>

```
Come menu K, voce 4, con livello e padre già presi da questa cartella: chiede codice e nome,
  mostra cosa farebbe, poi crea il micro. DOPO: menu K, voce 3.
```

Spiegazione completa: 97_REGOLE\REGOLE.md, capitolo 4 NOMI e CLAUDE.md (Regole dei microprogetti)
