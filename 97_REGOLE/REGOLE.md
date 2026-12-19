# 97_REGOLE - REGOLE di programmazione (un solo file)

Decisione dell'utente (2026-12-18): **le regole di programmazione stanno in questo solo file**, sintetizzate nella tabella qui sotto con un **numero unico** (`capitolo.regola`, per esempio 2.1), per trovarle e citarle senza dubbi ("regola 2.1"). Sotto la tabella il dettaglio di ogni regola, con lo stesso numero nel titolo. Le regole d'oro e le regole dei microprogetti stanno in `CLAUDE.md` (decisione dell'utente, 2026-12-18); le voci del navigatore in `97_REGOLE\NAVIGATORE_VOCI.md` (generato).

- **Nella mappa generale:** SERVIZI > REGOLE mostra la stessa tabella; **doppio clic su una regola** apre il dettaglio.
- **Come è scritta ogni regola** (decisione dell'utente, 2026-12-19): sotto il titolo `### k.m` una tabella **N. | Parola chiave | Descrizione**, una riga per punto, numerata `k.m.n` (es. 4.6.8), da citare così; le tabelle di dettaglio stanno sotto, con il numero della riga che le richiama.
- **Come si cambia:** una regola nuova prende il numero successivo del suo capitolo, con una riga nella tabella e un titolo `### <numero> <titolo>`; un punto nuovo prende il numero successivo della sua regola; i numeri usati non si riassegnano a un'altra regola. A ogni rigenerazione la mappa controlla che tabella e titoli corrispondano (avviso se no).
- Fino al 2026-12-18 le regole erano in 8 file (`NAVIGATORE`, `PROCESSO`, `RUST`, `NOMI`, `ACCESS`, `SQLITE`, `LIB`, `DIPENDENZE`); i vecchi file sono in `SALVATAGGI\97_REGOLE_Backup`.

## Tabella delle regole

| N. | Regola | Sintesi |
|---|---|---|
| **1** | **NAVIGATORE** | il punto di partenza di ogni attività |
| 1.1 | Regole | Ogni attività ha una voce nel navigatore, in un solo menu, con il suo aiuto (massimo 30 righe); la mappa spiega, il navigatore avvia. |
| 1.2 | Lista di chiusura di ogni modifica (decisa il 2026-12-14) | Una modifica al navigatore o ai suoi script è finita solo con: regola aggiornata, aiuto, voce in DONE, mappa rigenerata e controllato, messaggio finale. |
| 1.3 | Avvio del programma generale e dei micro | Il programma generale si prova dal menu `R`: voce 1 debug (errori), voce 2 release (definitiva); compilano solo se serve. Com'è fatta la finestra. |
| 1.4 | Avvio su un PC nuovo | `NAVIGATORE_RUST.bat` basta da solo; fuori casa all'avvio `git pull --ff-only` della radice; il luogo del PC si sceglie a ogni avvio. |
| 1.5 | Uso | Menu a frecce: Invio apre, ESC sale, `0` torna al generale, `Q` esce, `?` aiuto; `-Tasti` per la prova simulata; il push chiede sempre `SI`. |
| 1.6 | Piano originale | Voci previste e non ancora costruite (`B` build, `X` esporta cliente). |
| **2** | **PROCESSO** | come si lavora: git, hash, salvataggi, log, consegna, mappa |
| 2.1 | Git | Una repository `RUST_<NN>_<COD>` per macro, con i suoi micro; commit su richiesta, push solo con `SI`, mai `--force`, pull solo `--ff-only`; ricostruzione con `Z`. |
| 2.2 | File hash di controllo (`95_HASH`) | `HASH_RUST.ps1` scrive l'impronta SHA-256 dei file che vanno su GitHub e la confronta con quella di casa (voce `Z`; menu `H`, voce `A`). |
| 2.3 | Salvataggi locali | `SALVATAGGIO_LOCALE_7ZIP.BAT` salva per crate un archivio incrementale al giorno in `SALVATAGGI`; le cartelle `MDB` a parte; nessun archivio si cancella. |
| 2.4 | Log | Tutti i log in `LOG\`, un file nuovo a ogni esecuzione, registro per luogo `NAVIGATORE_<LUOGO>_LOG.MD`, riga finale `ESITO`. |
| 2.5 | Schede di Windows Terminal e Claude | Profili di Windows Terminal per livello; finestra ATTIVITA CLAUDE sempre attiva, alimentata dagli hook. |
| 2.6 | Consegna al cliente | `99_PROG\programma_generale` è l'unico crate di consegna, con le feature dei macro scelti dal cliente. |
| 2.7 | 98_TARGET | La build di Cargo resta solo sul PC: niente git, niente salvataggi; si rigenera con `cargo build`. |
| 2.8 | Mappa (`01_MAPPE`, fase F4b) | HTML generato da `genera_mappe.py`: non si modifica a mano, non va su git; si rigenera dal menu `P`, voce 2. |
| **3** | **RUST** | codice Rust |
| 3.1 | Toolchain e workspace | Un solo workspace, edition 2024, 64 bit; ogni crate eredita `[workspace.package]` e `[workspace.lints]`. |
| 3.2 | Qualità (collaudo) | Dopo ogni modifica `fmt`, `clippy -D warnings`, `test`, `check`; un crate con test rossi non si consegna. |
| 3.3 | Lint del workspace | Niente `unsafe`, documentazione obbligatoria, `unwrap`/`expect` solo nei test. |
| 3.4 | Commenti: la spiegazione del codice | `//!` in cima al file, `///` su ogni elemento anche privato, `//` nei passaggi non ovvi: ne nasce la documentazione del codice. |
| 3.5 | Clippy: a cosa serve | Il controllore ufficiale del codice Rust: errori probabili, codice complicato, lentezze, regole del progetto. |
| 3.6 | Errori e log | `Risultato<T>` di `base_err` con il punto di chiamata; log solo da `base_log`. |
| 3.7 | Organizzazione del codice | Un file, una responsabilità; oltre 500 righe si divide; niente funzioni duplicate; percorsi relativi; dati di test finti. |
| 3.8 | Interfaccia: treeview a scomparsa e schede | Ogni finestra Rust e ogni mappa: treeview a sinistra a scomparsa (freccia rossa e gialla) e al centro schede, ognuna una volta sola. |
| 3.9 | Dati Access | I dati in SQLite con SeaORM; l'inventario degli oggetti Access solo via DAO. |
| **4** | **NOMI** | nomi, codici e livelli |
| 4.1 | Identità di un progetto e di un micro | Identità = (livello, codice); codici di 3 o 4 caratteri, unici nel macro; livelli di servizio 96-99. |
| 4.2 | Schema dei nomi | Cartelle `NN_COD`, crate in minuscolo, oggetti Access `P<NN>_<MICR>_TB<NN>_...`, massimo 64 caratteri, niente caratteri vietati. |
| 4.3 | Filtri di estrazione | Dal nome si estrae per livello, micro, tabella o tipo (`P04_*`, `*_TB01_*`); la discendenza la dà il catalogo. |
| 4.4 | Definizioni `DFnn`, archivi `TBnn`, utilità `UTnn` | Definizioni, archivi e utilità appartengono al macro, con numeri unici nel macro; micro unico `DEF` delle definizioni. |
| 4.5 | Ogni oggetto Access ha la Description | Ogni oggetto Access ha la Description, altrimenti il collaudo non lo accetta. |
| 4.6 | Nomi certi: MAPPA (`.html`), PROGRAMMA (`.exe`), REPOSITORY (`.git`), niente "master" | `MAPPA_GENERALE.html`, `MAPPA_<NN_COD>.html`; `programma_generale.exe`, `programma_<nn>_<cod>.exe`; cartelle `01_MAPPE`, `99_PROG`; micro di regia `<NN>_REGI` (es. `05_REGI`). "Master" non si usa più. |
| **5** | **ACCESS** | oggetti Access |
| 5.1 | Principi | Il codice sta in Rust; i `.mdb` non vanno su git; una tabella, una responsabilità, con i campi standard. |
| 5.2 | Il database Access sta nel suo micro: cartella `MDB` | Il database Access di un micro sta nella sua cartella `MDB` (`_DATI` e `_GE`); collegamenti solo dentro il macro; mai su GitHub (al massimo il `_GE` senza dati; i dati da SQLite, repository privata). |
| 5.3 | Nomi e versioni | Niente separatori, date o `_OLD` nei nomi; prove con `ZZ_`; correzione automatica dei nomi spenta prima di rinominare. |
| 5.4 | Lettura della struttura (scanner) | `MSysObjects` si legge solo con DAO, su una copia, in sola lettura. |
| 5.5 | Librerie e riferimenti | Riferimenti rotti con il riaggancio per GUID; un `.mdb` non fa da libreria a un altro. |
| 5.6 | Collaudo degli oggetti (scanner, F6) | `SCANNER_MDB.ps1` controlla nomi, Description e collegamenti e scrive l'inventario; non corregge da solo. |
| **6** | **SQLITE** | il database dei micro Rust (livello 50) |
| 6.1 | Scopo | Un database SQLite per ogni macro (dal 2026-12-19), con le tabelle di tutti i suoi micro, popolato dai loro Access. |
| 6.2 | Proprietario e scrittore | Access è il proprietario finché il micro Rust non è completo; un solo scrittore alla volta. |
| 6.3 | Dove sta | `50_SQLI\DATI\<NN>_<MACRO>.sqlite` (per esempio `05_COND.sqlite`); i dati solo nella repository privata `RUST_50_SQLI`. |
| 6.4 | Nomi delle tabelle | `<NN>_<MICRO>_TB<NN>_<NOME>`: il nome Access senza la `P`. |
| 6.5 | Regole di dipendenza | Ogni micro scrive solo le proprie tabelle (il prefisso del nome dice chi è il proprietario); il livello 50 non contiene la logica dei micro. |
| 6.6 | Accesso dai micro: SeaORM di `egui_custom` | SeaORM di `egui_custom`; griglia comune con `DatiGriglia`; le righe eliminate vanno nel cestino. |
| 6.7 | Sincronizzazione Access → SQLite | Script per micro guidato da `SQLITE_COPIA.csv`, solo record nuovi e modificati, in una transazione; i cancellati si segnano `ATTIVO = 0`; controllo finale (navigatore `K` 7). |
| 6.8 | Da decidere | Libreria per gli strumenti senza interfaccia, segno del passaggio di proprietario, nome del livello 50. |
| **7** | **LIB** | librerie di servizio (`96_LIB`) |
| 7.1 | A cosa serve | `96_LIB` contiene i wrapper di librerie esterne e DLL. |
| 7.2 | Come si usa | Un crate `lib_<nome>` per libreria, dipende solo dalla libreria e da `02_BASE`, mai da un progetto; niente copie di codice di terzi. |
| 7.3 | Perché 96 | I livelli 96-99 sono crate di servizio, in fondo alla catena. |
| 7.4 | Librerie esterne in sola lettura: `egui_custom` | Da `C:\CASA\RUST_GIACOMO\egui_custom\` **si possono prendere esempi** (codice, `examples`, `docs`), ma **non si possono fare modifiche**; **gli aggiornamenti solo con il pull**. Vietato modificare e fare push; mai `cargo fmt --all`. |

**Per aprire questa tabella:** `apri tabella regole` · `apri elenco regole` · `apri regole`. Per una regola sola: `apri regola <numero>` (es. `apri regola 4.6`, oppure un punto: `apri regola 4.6.8`).

## 1 NAVIGATORE: il punto di partenza di ogni attività

Il navigatore (`BAT\NAVIGATORE.ps1`, si avvia solo con `NAVIGATORE_RUST.bat` nella cartella madre) è l'**ingresso unico di sviluppo**: ogni attività del progetto, già sviluppata o in sviluppo, parte da una sua voce. Le voci in uso, con file, programmi e log, sono in **`97_REGOLE\NAVIGATORE_VOCI.md`** (generato).

### 1.1 Regole

| N. | Parola chiave | Descrizione |
|---|---|---|
| 1.1.1 | Ogni attività ha una voce | Uno script, una compilazione, un avvio, un controllo nuovo nasce insieme alla sua voce nel navigatore; senza voce non si usa. Nelle istruzioni all'utente si scrive "menu X, voce N". |
| 1.1.2 | Un solo posto per attività | Una stessa azione non sta in due menu (per esempio debug e release solo nel menu `R` RUST). Fa eccezione l'azione rapida `M` del menu principale (apre la mappa, come `P` 1), tenuta per comodità; e la voce `G` dentro la cartella di un progetto, che lancia i bat git della cartella (`GIT_<COD>_*.BAT`, generati): fanno le stesse cose del menu `H` sulla sola cartella (con i micro sotto), richiamando lo stesso script (regola 2.1 Git). |
| 1.1.3 | Cosa c'è si legge nel file generato, non nel codice | Per sapere quali voci esistono, cosa fanno e dove scrivono il log si legge `NAVIGATORE_VOCI.md`; il codice `.ps1` si apre solo per modificarlo. Il file si rigenera con la mappa (menu `P`, voce 2) e non si modifica a mano (regola d'oro 10). |
| 1.1.4 | Cosa fare e cosa è fatto stanno altrove | le voci da costruire vanno in `TODO.md` (radice) o `TODO_<NN>_<COD>.md` (livello), le voci concluse in `DONE.md` o `DONE_<NN>_<COD>.md` come cronistoria. In `REGOLE.md` solo le regole. |
| 1.1.5 | Ogni voce mostra e registra il lavoro | righe `STATO` a video e, per i programmi lunghi (cargo), ogni riga in diretta (`Esegui-Cargo`); un file di log nuovo in `LOG\<FUNZIONE>\` a ogni esecuzione; riga finale `ESITO`; una riga nel registro del luogo, `LOG\NAVIGATORE_<LUOGO>_LOG.MD` (regola 2.4 Log). |
| 1.1.6 | La mappa spiega, il navigatore avvia | (decisione dell'utente, 2026-12-13): nella mappa HTML ci sono solo le istruzioni di funzionamento dei menu del navigatore e dei menu della mappa stessa; dalla mappa non parte nessun programma. Ogni avvio, compilazione o controllo si fa da una voce del navigatore. |
| 1.1.7 | Sviluppo e uso sono separati | il navigatore è per chi sviluppa (casa). Il cliente usa `programma_generale.exe` (`99_PROG\programma_generale`), che è il punto di partenza dell'applicazione; il navigatore lo compila, lo collauda e lo avvia. |
| 1.1.8 | Ogni voce ha il suo aiuto | (decisione dell'utente, 2026-12-17). Una voce nuova o cambiata non è finita senza il suo aiuto: · **Dove si legge:** in ogni menu (principale, sottomenu, cartelle) la voce **`?` AIUTO DI QUESTO MENU** (tasto `?`) apre l'elenco delle voci di quel menu, con `(manca)` accanto a quelle ancora senza aiuto; si sceglie con le frecce, Invio mostra l'aiuto della voce, un tasto torna all'elenco (sulla stessa voce), ESC torna al menu con il cursore sull'ultima voce letta. Sotto il menu non compaiono più righe di aiuto. · **Cosa contiene:** al massimo **30 righe**, solo quando servono (decisione dell'utente, 2026-12-17: con 10 le spiegazioni erano troppo brevi, soprattutto la `Z`) con i punti essenziali (cosa fa, in che ordine, cosa chiede, dove scrive il risultato, cosa fare dopo) e, in fondo, il rimando alla regola completa. È un riassunto: la spiegazione completa resta nella regola (regola d'oro 6) e, se la regola cambia, l'aiuto si aggiorna con lei. · **Dove si scrive:** dentro `BAT\NAVIGATORE.ps1`, accanto alla voce (`Con-Aiuto <voce> <regola> <righe>`), così c'è anche su un PC nuovo, dove arriva solo il navigatore. Il generatore della mappa lo riporta in `NAVIGATORE_VOCI.md` (sezione **Aiuto delle voci**, con l'elenco delle voci senza aiuto o troppo lunghe) e a ogni rigenerazione dà un AVVISO per ogni voce senza aiuto, con l'aiuto vuoto o con più di 30 righe. Le righe stanno una per riga, `'testo',` (ammesse anche più stringhe sulla stessa riga); un aiuto lungo può stare in una variabile (`$AiutoZ`). · **Stato (2026-12-17):** costruiti elenco `?`, aiuti di tutte le voci (menu principale, sottomenu, cartelle) e controllo del generatore. |

### 1.2 Lista di chiusura di ogni modifica (decisa il 2026-12-14)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 1.2.1 | A cosa vale | Vale per ogni modifica al navigatore (`BAT\NAVIGATORE.ps1`) o a uno script richiamato da una sua voce (salvataggio, HASH, git, mappa, ...). La modifica non è finita finché non sono fatti tutti e cinque i passi: |
| 1.2.2 | Regola aggiornata | la regola che descrive quel funzionamento (`97_REGOLE\REGOLE.md`) si riscrive con il funzionamento di **adesso**, in un solo posto. La regola non diventa un diario: la storia va in `DONE.md`. |
| 1.2.3 | Aiuto della voce aggiornato | (regola 1.1.8): le sue righe dicono ancora il vero, al massimo 30, con il rimando alla regola. |
| 1.2.4 | Voce in `DONE.md` | cosa è cambiato, perché (con la decisione dell'utente, se c'è) e quali prove sono state fatte. |
| 1.2.5 | Mappa rigenerata | **Mappa rigenerato** (menu `P`, voce 2) e **controllato**: la novità deve comparire nelle pagine generate (`NAVIGATORE_VOCI.md`, tabelle dei menu, pagina GIT E REPOSITORY). |
| 1.2.6 | Messaggio finale all'utente | quali regole sono state aggiornate e cosa non è stato provato. |

### 1.3 Avvio del programma generale e dei micro

| N. | Parola chiave | Descrizione |
|---|---|---|
| 1.3.1 | Dove si prova | Il programma generale (`99_PROG\programma_generale`) si prova sempre dal menu principale **`R` RUST**, con **due voci separate**: prima debug per controllare gli errori, poi release per la versione definitiva. Il collaudo sta nel menu `C` (COLLAUDO E CONTROLLI). |
| 1.3.2 | Voci di avvio e collaudo | vedi la tabella 1.3.2 sotto (Voce, Cosa fa, Quando) |
| 1.3.3 | Compila solo se serve | Tutte e due compilano **solo se serve**: cargo confronta il codice con l'ultima compilazione e, senza modifiche, finisce in pochi secondi (a video: "nessuna modifica dall'ultima compilazione"); con modifiche le compila e dice quanti crate. Se la compilazione fallisce il programma generale **non** si avvia (si aprirebbe la versione vecchia) e a video compaiono le ultime righe dell'errore; il log completo è in `LOG\COMPILA`. |
| 1.3.4 | Debug e release | **Debug e release** sono due compilazioni dello stesso programma, in due file: |
| 1.3.5 | File debug e release | vedi la tabella 1.3.5 sotto (Versione, File, Com'è) |
| 1.3.6 | Versione nel titolo | Il programma generale scrive la sua versione nel titolo della finestra e nella barra in alto (`debug` in colore di avviso, `release` in verde). |
| 1.3.7 | Com'è la finestra del programma generale | (debug e release uguali; dal 2026-12-18), dall'alto: |
| 1.3.8 | barra del titolo | PROGRAMMA GENERALE, `debug`/`release`, percorso della voce scelta; a destra zoom, tema, Chiudi; |
| 1.3.9 | barra dei menu e delle icone | insieme, **spostabile e ridimensionabile**: in alto, in basso o libera (si trascina la maniglia `⠿`; contro il bordo alto o basso si riaggancia), dimensione 70-200% (clic destro sulla maniglia o Visualizza); posizione e dimensione restano in `Config\PROGRAMMA_GENERALE.ini`: · menu File (apri cartella, apri documento, ricarica, esci), Visualizza (menu a sinistra, apri/chiudi tutto, zoom, tema, modifica barra, posizione e dimensione della barra, mostra tutte le 12 schede), Strumenti (mappa, navigatore), Aiuto (informazioni); · icone, con all'inizio la **label del progetto** della voce scelta (colore, codice e nome del livello); comandi modificabili con "Modifica barra"; |
| 1.3.10 | menu ad albero a sinistra | (in fondo SERVIZI: documenti e la funzione **AGGIORNA ACCESS → SQLITE**, che si avvia dal pulsante della sua pagina) con la **casella combinata**: filtra fra tutti i progetti e micro anche con parti di parola, frecce su e giù per scegliere nell'elenco, Invio apre; la freccia rossa chiude il menu, la gialla lo riapre; |
| 1.3.11 | corpo centrale a 12 schede | la prima, Pagina, mostra la voce scelta ed è quella da riempire con le funzioni; la seconda, **Rate TARI**, mostra le rate dal database SQLite del macro (`50_SQLI\DATI\04_CASA.sqlite`, SeaORM); la terza, Griglia (prova), ha 8000 record per provare il **navigatore dei record** `<< < [n] di N > >>` con `+` (nuovo record) e `-` (elimina il corrente); la quarta, **Esplora SQLite**, naviga in qualunque database dei micro (`50_SQLI\DATI\*.sqlite`: caselle Database e Tabella, poi la griglia con il navigatore dei record), in sola lettura (regola 6.6); le altre 8 si vedono con Visualizza > Mostra tutte le 12 schede. |
| 1.3.12 | Dove sta il codice | Il codice è in `99_PROG\programma_generale\src`; barra, schede e griglia sono in **`lib_egui`** (`96_LIB\96_EGUI`), lo stesso codice per tutti i progetti; `egui_custom` si usa da lì, **mai copiata** (regola 7.4). Il 2026-12-13 debug e release sono passati dal menu `C` al menu `R` RUST, ed è stata tolta la vecchia voce di avvio del più recente senza ricompilare: due voci separate sono più chiare e non avviano mai una versione vecchia. |
| 1.3.13 | Micro (da costruire, F7-F9) | i micro sono librerie e non si avviano da soli: si provano dentro il programma generale. Dal menu `L`, nella cartella del micro, si aggiungeranno le voci "collaudo del solo micro" (`cargo test -p <crate>`) e "avvia il programma generale con il solo micro" (feature del master di consegna, F8). |

**Tabella 1.3.2**

| Voce | Cosa fa | Quando |
|---|---|---|
| `R` 1 | **PROGRAMMA DEBUG:** compila le ultime modifiche in debug e avvia il programma generale, con la finestra nera dei log | per **controllare gli errori** dopo una modifica |
| `R` 2 | **PROGRAMMA RELEASE:** se ci sono modifiche non ancora compilate in release le compila, poi avvia il programma generale | quando con il debug è tutto a posto: **versione definitiva** |
| `C` 1 | collaudo: `fmt`, `clippy`, `test`, con le righe di cargo in diretta | prima di dichiarare finito un lavoro |

**Tabella 1.3.5**

| Versione | File | Com'è |
|---|---|---|
| debug | `98_TARGET\debug\programma_generale.exe` | di prova: più lento, con la finestra nera dei log accanto |
| release | `98_TARGET\release\programma_generale.exe` | definitiva: veloce, senza finestra nera; è quella del cliente |

### 1.4 Avvio su un PC nuovo (ufficio, San Giorno, ...)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 1.4.1 | `NAVIGATORE_RUST.bat` basta da solo | (2026-12-14): nella cartella madre usa il suo `BAT\NAVIGATORE.ps1`; copiato in una cartella qualunque (per esempio Download) crea `C:\CASA\RUST_PROJECT\BAT` se manca, vi scarica da GitHub `NAVIGATORE.ps1`, `LUOGO_LOG.ps1` e `RICOSTRUISCI_DA_GITHUB.ps1` (prima in `.nuovo`, poi al posto del vecchio solo se lo scarico è riuscito) e avvia il navigatore di `C:\CASA\RUST_PROJECT`. Se `C:\CASA\RUST_PROJECT` è una copia git (casa) non scarica niente: lì i file si aggiornano solo con git. Da quel navigatore la voce `Z` ricostruisce tutto il progetto (regola 2.1 Ricostruzione). |
| 1.4.2 | Aggiornamento da GitHub all'avvio | (decisione dell'utente, 2026-12-17: **CASA è l'origine di tutto**), subito dopo la scelta del luogo: |
| 1.4.3 | Aggiornamento per luogo | vedi la tabella 1.4.3 sotto (Luogo, Cartella, All'avvio) |
| 1.4.4 | Aggiornamento dei macro | I macro si aggiornano con la voce `Z` o con il pull del menu `H`. Ogni esito va nel registro del navigatore (riga `AGGIORNA_AVVIO`). Con `-Tasti` (prova simulata) non si aggiorna. |
| 1.4.5 | Pull giornaliero di `egui_custom` | (decisione dell'utente, 2026-12-19): subito dopo, in ogni luogo, una volta al giorno, `git pull --ff-only` di `..\RUST_GIACOMO\egui_custom` (riga `PULL_EGUI_CUSTOM` nel registro, giorno in `LOG\EGUI_CUSTOM_PULL.txt`); se la libreria ha file modificati non scarica e avvisa in rosso (regola 7.4: vietato modificarla). |
| 1.4.6 | Luogo del PC | a ogni avvio (dal 2026-12-14) il navigatore chiede dove ci si trova: `C` CASA, `U` UFFICIO, `S` SANGIORNO, `A` un altro nome; ESC tiene il luogo attuale. Lo scrive in `LOG\LUOGO_<NOME_PC>.txt` (non va su git: ogni PC tiene il suo). Dal luogo vengono il nome del registro (`LOG\NAVIGATORE_CASA_LOG.MD`, `LOG\NAVIGATORE_UFFICIO_LOG.MD`, ...), quello del file dei salvataggi (`SALVATAGGIO_<LUOGO>_LOG.MD`) e il luogo delle voci HASH e `Z`, che non lo richiedono più. Il nome lo calcola solo `BAT\LUOGO_LOG.ps1` (un solo posto); per cambiare luogo: `BAT\LUOGO_LOG.ps1 -Imposta <LUOGO>`. |

**Tabella 1.4.3**

| Luogo | Cartella | All'avvio |
|---|---|---|
| CASA | qualunque | **niente**: si lavora qui, gli aggiornamenti partono da qui con SALVA SU GIT (scaricare sovrascriverebbe il lavoro non inviato) |
| UFFICIO, SANGIORNO, altro | copia git (dopo la `Z`) | **`git pull --ff-only` della sola radice** (dove sta `BAT`). Già aggiornata: si va dritti al menu. Aggiornata: commit prima e dopo, file cambiati e, se è cambiato il navigatore, "chiudilo e riaprilo" (lo script in esecuzione è quello vecchio). Modifiche locali, niente rete o storia diversa: git rifiuta, **nessun file toccato**, avviso a video |
| qualunque | senza git (PC nuovo) | lo scarico dei `.ps1` lo fa `NAVIGATORE_RUST.bat` prima di avviare il navigatore (punto sopra) |

### 1.5 Uso

| N. | Parola chiave | Descrizione |
|---|---|---|
| 1.5.1 | Menu a frecce | Menu a frecce. In cima il TITOLO del livello (livello 0 = generale), sotto il PERCORSO completo, in fondo i tasti. Su/Giù scelgono, Invio apre o esegue, `ESC` sale di un livello, `0` o Home torna sempre al generale, `Q` esce; nel generale ESC, `0` e `Q` escono. Livelli e micro si leggono dal disco: crescono da soli. Ogni voce torna al menu con un tasto (Invio o `0`); nessuna schermata blocca l'utente. |
| 1.5.2 | Aiuto delle voci | tasto `?` in ogni menu (regola 1.1.8). |
| 1.5.3 | Prova senza console | `-Tasti "Down,Enter,Esc"` (simula i tasti, non esegue le voci). |
| 1.5.4 | Conferma | basta scegliere la voce e premere Invio (decisione dell'utente, 2026-12-12): l'interruttore `$ConfermaSI` all'inizio dello script è `$false`; con `$true` le voci che modificano file chiedono `SI`. Il push chiede sempre `SI` (regola 2.1 Git). Le operazioni restano non distruttive (salvataggi incrementali, vecchi `.mdb` e `settings.json` salvati prima di sostituirli). |
| 1.5.5 | Pagina NAVIGATORE della mappa | La pagina mappa > SERVIZI > NAVIGATORE mostra le stesse voci in HTML, con il raccordo voce → file. |

### 1.6 Piano originale (fase F9)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 1.6.1 | Voci previste all'inizio | Voci previste all'inizio, non ancora tutte costruite: `B` build di un crate o di un profilo, `X` esporta cliente, stampe e altri servizi (la `Z`, ricostruzione da GitHub, è costruita: regola 2.1 Ricostruzione). Quando una si costruisce, si toglie da qui e compare in `NAVIGATORE_VOCI.md`. |

## 2 PROCESSO: come si lavora: git, hash, salvataggi, log, consegna, mappa

### 2.1 Git

| N. | Parola chiave | Descrizione |
|---|---|---|
| 2.1.1 | Una repository per macro | **Una repository per ogni macro del catalogo, con dentro tutti i suoi micro**, più una per la radice e le repository di servizio (decisione D3 del 2026-12-12, **rivista dall'utente il 2026-12-16**: prima c'era una repository anche per ogni micro; motivi in `PIANO_PROGETTO_RUST.md`, sez. 8). `RUST_04_CASA` contiene `04_AUTO` (con `04_ASSI`, `04_BOLL`, `04_LIBR`), `04_IMU`, `04_SPES`, `04_TARI`; `RUST_06_LLPP` contiene `06_MANU`, `06_PATR`; lo stesso per `05_COND` e gli altri. Ramo `main`. · **Micro della vecchia regola:** un micro che ha ancora un suo `.git` blocca il commit del macro. Si unisce con il navigatore, menu `H`, voce `U` (`GIT_REPOSITORY.ps1 -Azione Unisci`): il `.git` del micro **non si cancella** (regola 7), va in `SALVATAGGI\GIT_MICRO_Backup\GIT_MICRO_Backup_<AAAA_MM_GG>\<cartella>\` con il suo `.gitignore` generato; poi si riscrive il `.gitignore` del macro. Fatto il 2026-12-16 per i 9 micro di `04_CASA` e `06_LLPP` (nessuno era su GitHub). · **Nomi:** `RUST_<livello>_<codice>` dal catalogo, solo per i macro (`RUST_04_CASA`, `RUST_05_COND`); la radice è `RUST_PROJECT`; i servizi `RUST_<cartella>` (`RUST_01_MAPPE`, `RUST_95_HASH`). Un nome diverso dal catalogo non si usa. · **Regola del prefisso `RUST_` (obbligatoria):** **ogni repository su GitHub che appartiene al progetto Rust si chiama `RUST_...`**, senza eccezioni (anche `RUST_02_BASE`, mai `02_BASE`). Serve a estrarle e raggrupparle tutte con un filtro (su GitHub: cerca `RUST_` nel filtro delle repository o usa il Topic `rust-project`) e a non confonderle con le altre repository dell'account (per esempio le vecchie `MSYS_...`). `BAT\GIT_REPOSITORY.ps1` rifiuta il push se `origin` non porta il nome atteso. · **Visibilità (decisione del 2026-12-12):** per ora **tutte le repository su GitHub sono pubbliche** e si lavora così. Quindi su git non vanno mai credenziali, token, dati personali e note private (vedi i file personali sotto); prima di ogni primo push si controlla cosa parte. Se in futuro diventano private, si cambia qui. · **Un solo albero di lavoro:** le cartelle restano annidate come sono; ogni macro e ogni servizio ha il suo `.git` e versiona i propri file **e quelli dei suoi micro**; la radice ignora le cartelle dei macro e dei servizi (blocco generato dal catalogo nel suo `.gitignore`). Il blocco del `.gitignore` di un macro tiene fuori solo i file di servizio (`MDB/`, `.mdb`, `target/`, `LOG/`, ...), anche nelle cartelle dei micro. · **Nella repository della radice (`RUST_PROJECT`):** `Cargo.toml`, `Cargo.lock` (unico), `CLAUDE.md`, `TODO.md`, `DONE.md`, `PIANO`, `README`, `BAT`, `97_REGOLE` e tutto ciò che non ha una riga propria nel catalogo (provvisorio: `99_PROG` finché non ha una riga). · **Repository di servizio (fuori dal catalogo, nome `RUST_<cartella>`):** `RUST_01_MAPPE`, `RUST_03_CODICI`, `RUST_99_PROG`, `RUST_95_HASH` (e `RUST_20_UTIL` quando `20_UTIL` sarà definita); la radice le ignora. Il prefisso `RUST_` c'è sempre, perché le repository appartengono al progetto Rust (anche `RUST_02_BASE`). · **Si costruisce solo con l'albero completo:** una repository di macro da sola serve a consultare e a salvare. Recupero da zero: clone di `RUST_PROJECT`, poi dal catalogo il clone di ogni macro `RUST_<NN>_<COD>` nella sua cartella (i micro arrivano con il macro), poi `cargo check --workspace`. · **Coordinamento:** un cambio a un crate di `02_BASE` può toccare più repository; i commit si fanno in ordine dal basso (`RUST_02_BASE`, poi i macro, poi `RUST_PROJECT`) e si controlla lo stato di tutte con il menu `H` del navigatore. · **Cartelle locali vuote su git (decisione dell'utente, 2026-12-13):** **ogni cartella che serve a tenere dati in locale** (salvataggi, database, log) va su git **vuota**. Oggi è `LOG` (**`SALVATAGGI` no:** dal 2026-12-18, decisione dell'utente, **non va su GitHub nemmeno vuota**, esclusa dal `.gitignore` della radice con `/SALVATAGGI/`; gli script la creano da soli quando manca. `98_TARGET` no: dal 2026-12-17, decisione dell'utente, resta **solo sul PC**, esclusa dal `.gitignore` della radice con `/98_TARGET/`, perché cargo la ricrea da sola; la vecchia cartella `ACCESS` è stata mandata nel cestino il 2026-12-16: i database stanno nella cartella `MDB` di ogni micro, esclusa dal `.gitignore` generato) ; una cartella nuova di questo tipo si aggiunge allo stesso modo. Stanno nella repository della radice **vuote**: ognuna ha il **suo `.gitignore`** (`*` e `!.gitignore`), che è **l'unico file che va su GitHub** (decisione dell'utente, 2026-12-13): nessun altro file, sottocartelle comprese; a cosa serve la cartella lo spiega il commento in cima al `.gitignore` (il vecchio `LEGGIMI.md` resta solo sul PC); il `.gitignore` della radice non le elenca. Dopo il download su un altro PC (ufficio) le cartelle esistono e si riempiono lì; il contenuto non va mai su GitHub (è grande, si rigenera o contiene dati personali). `BAT` e `97_REGOLE` sono nella radice con tutto il loro contenuto. Niente repository separate per queste cartelle. · **Principio: si salva un progetto, oppure T = tutti (decisioni dell'utente, 2026-12-13).** Un **progetto** e' il macro **con tutti i micro che ha dentro**, nella stessa repository (scegliendo `04_CASA` si salvano anche `04_AUTO`, `04_ASSI`, `04_TARI`, ...); un micro scelto da solo (bat della sua cartella, o voce `G` del navigatore dentro la cartella) fa stato, commit e report **solo sulla sua cartella** (con i sotto-micro) dentro la repository del macro, mentre push e pull valgono per tutta la repository del macro; `RUST_PROJECT` (la radice) si sceglie da sola. **T = tutti** salva tutte le repository. Navigatore menu `H` GIT, voce 1 **SALVA SU GIT**: **il commit attiva anche il push** (collettivo con `T`), sempre con `SI`; un solo passo: elenco ad albero con lo stato di ogni repository (modifiche, commit da inviare, non collegata a GitHub), messaggio, commit, poi **push solo se si scrive `SI`**; senza `SI` restano i commit locali e si inviano la volta dopo (anche senza modifiche nuove). **I micro sono sempre compresi** (decisione dell'utente, 2026-12-13; dal 2026-12-16 perché sono dentro la repository del macro): nel push una repository senza origin si collega da sola (`https://github.com/<account>/RUST_<NN>_<COD>.git`, account preso dall'origin di `RUST_PROJECT`); se su GitHub non esiste ancora, il push delle altre continua e alla fine si elencano quelle da creare, con il loro bat `GIT_<COD>_7_CREA_GITHUB.BAT` (lo script non crea repository su GitHub); dopo averle create, un nuovo SALVA invia i commit che aspettano. **Riepilogo di SALVA SU GIT** (decisione dell'utente, 2026-12-14): alla fine lo script riscrive da zero `LOG\GIT\GIT_<LUOGO>_LOG.MD` (a casa `GIT_CASA_LOG.MD`) e lo apre nel Blocco note. Dentro ci sono separatore, data, selezione e messaggio; una tabella REPOSITORY / COMMIT / PUSH, con prima le repository con un commit, un push o un errore e poi quelle saltate; le repository senza niente da fare in una riga sola; i totali e l'ESITO; in fondo gli avvisi e gli errori. Lo storico resta nei log `GIT_Salva_*_LOG.txt` e nel registro. **Report** (decisione dell'utente, 2026-12-13): voce 4 **REPORT COMMIT** e voce 5 **REPORT PUSH**, letti da git (log dei commit e registro dei push `update by push`), dal piu' recente; un salvataggio e' **COLLETTIVO** se tocca piu' repository (commit: stesso messaggio nello stesso giorno; push: a meno di 5 minuti l'uno dall'altro). Il report resta anche in `LOG\GIT`. · **Bat git in ogni cartella (decisione dell'utente, 2026-12-13, sul modello di MSys_DF02):** ogni cartella del catalogo (macro e micro) e ogni servizio (01, 03, 95, 99; non la radice, che ha il navigatore) ha 7 bat `GIT_<COD>_<N>_<ATTIVITA>.BAT`: 1 STATO, 2 SALVA (chiede il messaggio, push con `SI`), 3 PULL, 4 REPORT_COMMIT, 5 REPORT_PUSH, 6 APRI_GITHUB, 7 CREA_GITHUB (git init, `.gitignore`, origin con l'account preso dall'origin di `RUST_PROJECT`, e pagina di GitHub per creare la repository vuota con il nome gia' scritto). Valgono per la cartella **con i micro che ha sotto**; nei bat di un micro si lavora sulla repository del macro, limitati alla cartella del micro (push e pull: tutta la repository del macro; APRI_GITHUB apre la cartella del micro sul sito; CREA_GITHUB crea, se manca, la repository del macro). Sono **generati** da `BAT\GENERA_BAT_GIT.ps1` (menu `H`, voce B; anche da `NUOVO_MICRO.ps1`), di poche righe, e richiamano `GIT_REPOSITORY.ps1`: non si modificano a mano e non contengono logica. Si lanciano da Esplora risorse oppure dal navigatore, dentro la cartella, voce `G`. · **Compilazione, commit e push (decisione del 2026-12-12):** si compila **solo l'albero completo**; commit, push e pull invece si fanno **in due modi, sempre a scelta**: *collettivi* (tutto l'albero, dal basso verso l'alto, `RUST_PROJECT` per ultima) oppure *parziali* (una sola repository, per esempio solo `RUST_04_CASA`, o i soli file di un micro, per esempio `04_CASA\04_TARI`). Strumento unico: `BAT\GIT_REPOSITORY.ps1` (`-Azione Stato\|Inizializza\|Unisci\|Remote\|Salva\|Commit\|Push\|Pull\|ReportCommit\|ReportPush`, con `-Tutte` o `-Cartella`; `Salva` = commit e push con `SI`), richiamato dal menu `H` del navigatore. · **Regole che lo script fa rispettare (Claude le applica con rigore, anche quando l'utente chiede "fai tutto"):** commit solo su richiesta, con messaggio; **push sempre con `SI`** (anche con la conferma del navigatore spenta), mai `--force`, e solo dopo aver mostrato l'elenco di cosa parte e dove; **prima del pull il push** (il pull rifiuta se ci sono commit da inviare) e solo `--ff-only`; il commit rifiuta se manca il blocco `.gitignore` delle cartelle figlie o se un micro ha ancora un suo `.git` (altrimenti una repository registrerebbe l'altra); `origin` già impostato non si cambia; non crea repository su GitHub. Prima di ogni azione si legge lo stato e si dice cosa cambia. · **Stato di attuazione (2026-12-12):** repository locali create (`git init` collettivo) e primo commit fatto nelle repository già presenti su GitHub; `origin` impostato dove la repository esiste su GitHub; il push parte solo con `SI`. La mappa (pagina GIT E REPOSITORY) mostra ogni repository con stato locale e `origin`. · **Salvataggi e git:** il salvataggio per crate (`SALVATAGGIO_LOCALE_7ZIP.BAT`) include il `.git` di ogni cartella e scrive nel log lo stato della radice e della cartella salvata; il salvataggio collettivo `T` del navigatore genera prima il file hash. Salvare non è un commit e non sostituisce il push. |
| 2.1.2 | Commit | **Commit** solo su richiesta dell'utente. **Push** solo con `SI`. Mai `--force`. |
| 2.1.3 | Librerie esterne in sola lettura | (`C:\CASA\RUST_GIACOMO\egui_custom`): mai push, mai commit; regola e aggiornamenti nella regola 7.4. |
| 2.1.4 | Prima di modificare | Prima di ogni modifica si legge `git status` e si dice all'utente cosa cambia. Prima di un salvataggio lo stato entra nel log. |
| 2.1.5 | Prima del pull, il push | Pull solo `--ff-only`. |
| 2.1.6 | A casa si sviluppa | A casa si sviluppa, in ufficio solo pull (R7). |
| 2.1.7 | Fuori da git (`.gitignore`) | `target/`, `LOG/`, `SALVATAGGI/`, `MDB/` (in ogni micro), `BACKUP_*/`, `*.mdb`, `*.accdb`, `*.ldb`, `*.sublime-workspace`. |
| 2.1.8 | Su git vanno i sorgenti | Su git vanno i sorgenti, i `.md`, `.gitignore`, `.gitattributes`, i progetti Sublime, i csv del catalogo. **Mai su git i file personali della radice** (`README_APPUNTI_PERSONALI.md`, `Project_MSYS_PROJECT.sublime-project`): le repository sono pubbliche; stanno nel `.gitignore` e restano nei salvataggi locali. |
| **2.1.9** | **Cosa fa e cosa non fa il `.gitignore` (decisione del 2026-12-12)** | gruppo: le righe seguenti |
| 2.1.10 | Resta in locale (ignorato) | solo `LOG\` (e i vecchi log rimasti in `20_UTIL\`, ex `20_LOG`) e `SALVATAGGI\`, più ciò che si rigenera o non è codice: build (`98_TARGET\`, `target\`), mappa HTML generata, file di editor e di sistema. I database `.mdb`/`.accdb` **non vanno mai su GitHub** (decisione dell'utente, 2026-12-19, che supera la repository `RUST_ACCESS` prevista il 2026-12-12): i dati arrivano in ufficio dal database SQLite del micro, nella repository privata `RUST_50_SQLI` (regola 6.3); al massimo andrà su git il gestore `_GE` senza dati (regola 5.2, Mai su GitHub). |
| 2.1.11 | Va su GitHub (non si ignora mai) | tutto il resto, **compresi `BAT\`, `.cargo\`, `.gitignore`, `.gitattributes`, i csv del catalogo e `95_HASH\`**: servono a ricostruire e a controllare il progetto su un altro PC. |
| 2.1.12 | `.gitattributes` non decide cosa va su git | fissa solo il fine riga (`.rs`, `.toml`, `.md`, `.csv` in LF; `.bat`, `.ps1`, `.cmd` in CRLF; `.mdb`/`.accdb` binari). Per questo il file hash calcola l'impronta senza i CR. |
| 2.1.13 | Repository figlie | Nelle repository figlie il blocco generato da `GIT_REPOSITORY.ps1` aggiunge solo le cartelle figlie e i file di servizio; non si modifica a mano. |
| **2.1.14** | **Ricostruzione su un altro PC (ufficio Frosinone, San Giorno): voce `Z` del navigatore (costruita il 2026-12-13)** | gruppo: le righe seguenti |
| 2.1.15 | Modello | la voce `Z` del navigatore MSYS (`RICOSTRUISCI_LIVELLI.ps1`). Script: `BAT\RICOSTRUISCI_DA_GITHUB.ps1`, richiamato dal menu principale, azione rapida **`Z`**. · **Passi, nell'ordine in cui la voce `Z` li esegue** (controllati sul codice il 2026-12-17): |
| 2.1.16 | Destinazione | **Destinazione sempre `C:\CASA\RUST_PROJECT_NUOVA`** (decisione dell'utente, 2026-12-13), in qualunque cartella si trovi il navigatore che la lancia; la copia in uso non viene mai toccata. Se la destinazione è piena e senza `.git`, si ferma: non cancella e non sovrascrive nulla (regola 7). Se è già una copia con `.git`, la completa e la aggiorna. |
| 2.1.17 | Schermata COSA FA e domanda `SI` | Il luogo per il controllo hash è quello del PC, scelto al primo avvio del navigatore (a casa `PROVA_CASA`, così l'originale `CASA` non si confronta con se stesso). |
| 2.1.18 | Scarico da GitHub | la radice `RUST_PROJECT`, le repository di servizio (`03_CODICI` per prima, perché porta il catalogo; poi `01_MAPPE`, `99_PROG`, `95_HASH`) e quelle dei macro del catalogo, che portano con sé i loro micro. Per ogni repository: cartella assente o vuota → `git clone`; con `.git` → `git pull --ff-only`; piena senza `.git` → errore, non si tocca; non esistente su GitHub → avviso, saltata. |
| 2.1.19 | Controlli sulla copia | membri del workspace presenti (se ne manca uno cargo non compila: errore); libreria `egui_custom` in `C:\CASA\RUST_GIACOMO` (avviso se manca: il programma generale non compila). |
| 2.1.20 | CONTROLLO HASH, da solo | (decisione del 2026-12-17; `95_HASH\HASH_RUST.ps1 -Azione Verifica`): · **dove:** sulla cartella appena scaricata, `C:\CASA\RUST_PROJECT_NUOVA`, **prima della rinomina** in `RUST_PROJECT`; · **quando:** alla fine dello scarico, dopo i controlli del passo 4; nessuna voce da lanciare; · **contro cosa:** `95_HASH\HASH_RUST_CASA.txt` appena arrivato da GitHub con `RUST_95_HASH`, cioè l'impronta di casa scritta dall'ultimo SALVA; · **perché lì:** la copia contiene solo ciò che è arrivato da GitHub e la rinomina non cambia i file; dopo, le modifiche locali renderebbero il confronto diverso. **Dopo la rinomina non si ripete.** |
| 2.1.21 | Prossimi passi scritti nel log | (e quindi nel txt finale), da fare **a mano** con navigatore, Sublime e terminali chiusi (il navigatore gira dentro la radice e non può rinominarla): · 1. `C:\CASA\RUST_PROJECT` → `RUST_PROJECT_OLD` (se esiste); · 2. `C:\CASA\RUST_PROJECT_NUOVA` → `RUST_PROJECT`; · 3. navigatore della nuova (`NAVIGATORE_RUST.bat`) e collaudo: menu `C`, voce 1 (la prima compilazione è lunga: `98_TARGET` si rifà); · 4. **avvio del programma generale:** menu `R`, voce 1 (PROGRAMMA DEBUG): deve aprirsi la finestra PROGRAMMA GENERALE; · 5. la `_OLD` non si cancella da sola (regola 7): la si manda nel cestino a mano quando si è sicuri. |
| 2.1.22 | RISULTATO FINALE e apertura del txt | il log `LOG\RICOSTRUZIONE\RIC_<data_ora>_LOG.txt` finisce con la riga `CONTROLLO HASH: IDENTICO / DIFFERENZE / NON VERIFICATO`, le righe **DOVE** (cartella), **QUANDO** (data e ora), **CONTRO** (file e commit di `RUST_95_HASH`), **LUOGO** (e file del confronto), il riepilogo e l'**ESITO** (0 OK, 1 avvisi, 2 errori). Il log sta nella radice da cui è partito il navigatore, **si copia anche in `LOG\RICOSTRUZIONE` della copia scaricata** (dopo la rinomina resta in `RUST_PROJECT`) e **si apre nel Blocco note** (non con `-Si`, l'opzione delle prove). Gli altri controlli hash: tabella della regola 2.2. |
| 2.1.23 | Primo avvio in ufficio, senza nessuna copia | basta scaricare `NAVIGATORE_RUST.bat` in una cartella qualunque e lanciarlo: si scarica da solo il navigatore in `C:\CASA\RUST_PROJECT\BAT` (regola 1.4 Avvio su un PC nuovo); poi `Z`. In alternativa: `git clone https://github.com/icivixwalter/RUST_PROJECT.git C:\CASA\RUST_PROJECT_NUOVA`, `NAVIGATORE_RUST.bat` di quella cartella e `Z`: la copia si completa da sola (solo clone e pull). |
| 2.1.24 | Esito della prova vera del 2026-12-17 | (a casa, con i micro dentro i macro su GitHub): 14 repository clonate, 23 membri presenti, `egui_custom` presente, hash IDENTICO 325/325, ESITO OK. Superato l'esito con ERRORE delle prove del 2026-12-14, quando i micro non erano ancora su GitHub. |
| 2.1.25 | Non tornano da GitHub | il contenuto di `SALVATAGGI`, `LOG`, `98_TARGET`, le cartelle `MDB` dei micro (la compilazione si rifà), `.claude` e i file personali. |

### 2.2 File hash di controllo (`95_HASH`)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 2.2.1 | Livello 95_HASH | Livello di servizio `95_HASH` con repository propria `RUST_95_HASH` (fuori dal catalogo, salvata per ultima). `HASH_RUST.ps1`: `Genera` scrive `95_HASH\HASH_RUST_<LUOGO>.txt` (testata, `[REPOSITORY]` con il commit di ognuna, `[FILE]` con SHA-256 di ogni file di codice: `.rs .toml .lock .md .ps1 .bat .py .csv .sql`, `.gitignore`, `.gitattributes`; esclusi log, salvataggi, build, `.mdb`, HTML generati e, dal 2026-12-18 (decisione dell'utente), **i file ignorati da git**, chiesti con `git check-ignore` alla repository più interna: l'impronta contiene solo ciò che va su GitHub, così la `Z` non segnala più come mancanti i dati esclusi apposta, per esempio `05_COND\05_REGI\SRC\DATI`); `Verifica` confronta questo PC con `HASH_RUST_CASA.txt` e scrive `CONFRONTO_RUST_<LUOGO>.txt`. Esito 0 identico, 1 differenze, 2 errore. |
| 2.2.2 | Si crea da solo a ogni salvataggio collettivo | commit collettivo (`GIT_REPOSITORY.ps1`, dopo le altre repository e prima di `RUST_95_HASH`) e salvataggio collettivo `T` del menu SALVA CARTELLE; a mano: menu `H`, voci 9 (genera) e A (verifica). |
| 2.2.3 | Quale controllo, dove e quando | (decisione del 2026-12-17): |
| 2.2.4 | Controlli hash per luogo | vedi la tabella 2.2.4 sotto (Quando, Dove, Cosa si usa) |
| 2.2.5 | Il luogo `CASA` è l'originale | Il luogo `CASA` è l'originale; sui PC ospiti si verifica soltanto (in ufficio niente commit, regola 8). I vecchi file `MSYS` dentro `95_HASH` (copiati dal progetto Access, con `.git` che punta a `MSYS_HASH`) non sono stati toccati: `origin` è stato portato a `RUST_95_HASH` (stesso account della vecchia `MSYS_HASH`; la repository su GitHub va creata a mano, vuota). |

**Tabella 2.2.4**

| Quando | Dove | Cosa si usa |
|---|---|---|
| dopo aver scaricato tutto da GitHub (casa o ufficio) | `C:\CASA\RUST_PROJECT_NUOVA`, prima della rinomina | voce `Z`: controllo automatico alla fine, il risultato si apre da solo (regola 2.1, Ricostruzione, passi 5 e 7) |
| in ufficio o a San Giorno, dopo un pull | la copia di quel PC | menu `H`, voce `A` (luogo del PC, preso dall'avvio del navigatore) |
| a casa, nel lavoro di tutti i giorni | - | nessun controllo: il SALVA (salvataggio `T` o SALVA SU GIT) rigenera l'impronta di casa; a casa la voce `A` usa `PROVA_CASA` e mostra come differenze le modifiche non ancora salvate |

### 2.3 Salvataggi locali (non su git)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 2.3.1 | Salvataggio per crate | `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT`: salvataggio **per crate**. Senza parametri mostra un menu; con un parametro salva quello: `02_BASE` (o solo `02`), `RADICE` (file liberi, `.git`, `.gitignore`, `BAT`, `.cargo`), `TUTTO`, `A` (tutti i crate uno per uno più la radice), `<cartella>\MDB` (i database Access di un micro, per esempio `04_CASA\04_SPES\MDB`, archivio `04_SPES_MDB_Backup`). **Le cartelle `MDB` hanno salvataggi separati** (decisione dell'utente, 2026-12-13: i database sono grandi): i salvataggi dei crate, `TUTTO` e `A` non le includono; si salvano una per una, solo quando si sceglie (navigatore, menu `S`, SALVA CARTELLE: le righe `...\MDB` si spuntano e si salvano con `G`; menu del bat). Un archivio incrementale al giorno in `SALVATAGGI\<NOME>_Backup\<NOME>_Backup_<AAAA_MM_GG>\`; non salva `98_TARGET`, `SALVATAGGI`, `LOG`; rinomina `.zip` in `.GE614` e viceversa (all'avvio decodifica, alla fine cripta). |
| 2.3.2 | File liberi della cartella madre | **File liberi della cartella madre** (`C:\CASA\RUST_PROJECT`, i file fuori dalle cartelle; deciso il 2026-12-14): hanno due destinazioni, indipendenti. · 1. **Salvataggio locale:** tutti, nessuno escluso (anche quelli personali), con `.git`, `.cargo` e `BAT`, vanno nell'archivio della voce `RADICE`: `SALVATAGGI\RADICE_Backup\RADICE_Backup_<AAAA_MM_GG>\RADICE_Backup_<AAAA_MM_GG>.GE614` (archivio zip fatto con 7-Zip e rinominato; elenco del contenuto in `RADICE_Backup_<AAAA_MM_GG>_LISTA.TXT`). La voce `RADICE` è anche l'ultima del giro `A` (tasto `T` del navigatore), quindi ogni salvataggio collettivo li comprende. · 2. **GitHub:** solo con commit e push, mai con il salvataggio. Vanno nella repository della radice, **`RUST_PROJECT`**, tranne quelli che `.gitignore` tiene solo in locale: `README_APPUNTI_PERSONALI.md` e `Project_MSYS_PROJECT.sublime-project` (personali: le repository sono pubbliche), `*.sublime-workspace` (editor), `MSYS_COMANDI.txt` (vecchio progetto Access, esclusione temporanea). Per sapere quali vanno su GitHub oggi: `git ls-files` nella radice. Al 2026-12-14 sono 13: `CLAUDE.md`, `TODO.md`, `DONE.md`, `PIANO_PROGETTO_RUST.md`, `README_RUST_PROJECT.MD`, `Cargo.toml`, `Cargo.lock`, `NAVIGATORE_RUST.bat`, `AVVIA_CLAUDE_RUST_PROJECT.bat`, `.gitignore`, `.gitattributes` e i due separatori `A____A.txt` / `Z____Z.txt`. · Un file libero nuovo va su GitHub al prossimo commit, a meno che non lo si aggiunga a `.gitignore`. I file personali si mettono in `.gitignore` **prima** del commit. |
| 2.3.3 | Non si cancella e non si sovrascrive mai | **Non si cancella e non si sovrascrive mai** un archivio di un giorno precedente. Il vecchio materiale si manda nel cestino solo a mano. |
| 2.3.4 | Dopo il salvataggio | Dopo il salvataggio si legge l'ESITO in `LOG\SALVATAGGI_LOCALI\SALVATAGGIO_<LUOGO>_LOG.MD` (regola 2.4). Opzioni: `NOPAUSE`, `NOOPEN`, `HASH0`/`HASH1`/`HASH2`. Codice di uscita 0 = OK, 1 = avvisi, 2 = errore. |
| 2.3.5 | Recupero da zero | clone di `RUST_PROJECT` e delle repository del catalogo (regola 2.1), poi copiare da `SALVATAGGI` ciò che git non ha (archivio Access, `.mdb`). Poi `cargo check --workspace`. |

### 2.4 Log

| N. | Parola chiave | Descrizione |
|---|---|---|
| 2.4.1 | Tutti i log vanno in `LOG\` | Tutti i log vanno in `LOG\`, mai accanto ai bat. Non vanno su git. |
| 2.4.2 | Registro generale | **uno per luogo**, `LOG\NAVIGATORE_<LUOGO>_LOG.MD` (`NAVIGATORE_CASA_LOG.MD`, `NAVIGATORE_UFFICIO_LOG.MD`, ...), una riga per evento (INIZIO, FINE con esito), sempre in aggiunta. Il nome lo dà solo `BAT\LUOGO_LOG.ps1` (luogo del PC in `LOG\LUOGO_<NOME_PC>.txt`, scelto a ogni avvio del navigatore: regola 1.4 Avvio su un PC nuovo); ogni script e bat lo richiama. Fino al 2026-12-14 il registro era `LOG\NAVIGATORE_LOG.txt`. |
| 2.4.3 | Un log per funzione | Ogni funzione ha la sua cartella (`LOG\SALVATAGGI_LOCALI\`, poi una per ogni opzione del navigatore) e **un file nuovo a ogni esecuzione** con data e ora nel nome: intestazione, ogni passo, output dei programmi, riepilogo, ESITO. Si apre con il Blocco note alla fine. |
| 2.4.4 | Salvataggio: file del giro | (deciso il 2026-12-14): ogni chiamata di `SALVATAGGIO_LOCALE_7ZIP.BAT` è un giro (una cartella, `A` = tasto `T` del navigatore, oppure un elenco = selezione del navigatore). Il giro riscrive da zero `LOG\SALVATAGGI_LOCALI\SALVATAGGIO_<LUOGO>_LOG.MD` (uno per luogo: a casa `SALVATAGGIO_CASA_LOG.MD`, in ufficio `SALVATAGGIO_UFFICIO_LOG.MD`): separatore con data (`2026 12 14  22:45:42`) e cartelle, le attività (le righe INIZIO/FINE del registro), e **in fondo il riepilogo** (una riga per cartella con esito, avvisi, errori, log; con il tasto `T`, in cima, il blocco `HASH = OK (impronta prima del giro, N file)` staccato da due separatori `____`, per l'impronta fatta prima, che il navigatore passa al bat come `HASH0`/`HASH1`/`HASH2`) e `ESITO DEL GIRO`. Alla fine lo apre nel Blocco note (non con `NOOPEN`); si rilegge con il tasto `L` del menu SALVA CARTELLE. Nel registro `NAVIGATORE_<LUOGO>_LOG.MD`, sempre in aggiunta, ogni giro comincia con lo stesso separatore e finisce con la riga `ESITO DEL GIRO`. I log con la data e il registro restano tutti come storico (regola d'oro 7). |
| 2.4.5 | A schermo | righe `STATO` (passo e ora) e una riga finale `ESITO` (OK, OK CON AVVISI, ERRORE). |
| 2.4.6 | Nei bat | mai `>` `<` `&` nei messaggi stampati con `ECHO` senza espansione ritardata (`->` sovrascrive file); le subroutine di log usano `SETLOCAL ENABLEDELAYEDEXPANSION`. |

### 2.5 Schede di Windows Terminal e Claude

| N. | Parola chiave | Descrizione |
|---|---|---|
| 2.5.1 | Profili di Windows Terminal | `BAT\AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1` genera dal disco un profilo per la radice (etichetta `RUST_PROJECT`, colore ruggine) e uno per ogni livello `NN_CODICE` e per `BAT` (etichetta = nome del livello, colore diverso per livello). Ogni profilo apre `claude` nella cartella del livello. Si rilancia (navigatore, menu `G`, voce 2) quando nasce un livello nuovo; `-Prova` mostra senza scrivere; prima di scrivere fa il backup di `settings.json`. I profili `ACCESS ...` del vecchio progetto non si toccano. |
| 2.5.2 | Avvio di Claude | `AVVIA_CLAUDE_RUST_PROJECT.bat [livello] [cartella]` (nella cartella madre, come `NAVIGATORE_RUST.bat`: in `BAT` restano solo gli script di servizio) apre la scheda: senza argomenti la radice; con `04_CASA` il profilo del livello; con una cartella in più usa lo stesso profilo ma parte da quella cartella (micro). |
| 2.5.3 | Finestra ATTIVITA CLAUDE | (2026-12-13, richiesta dell'utente: vedere se Claude lavora o è fermo, anche mentre ragiona): gli hook di `.claude\settings.local.json` (personale, fuori da git) chiamano `BAT\attivita_claude.py`, che scrive una riga per evento in `LOG\CLAUDE_ATTIVITA\CLAUDE_ATTIVITA_<AAAA_MM_GG>.log`; `BAT\ATTIVITA_CLAUDE.ps1` la mostra in una finestra di Windows Terminal tutta sua (`ATTIVITA`, ridimensionabile; dal 2026-12-17, prima era un pannello a destra), con stato (LAVORO, RAGIONO, ASPETTO TE, FERMO) e orologio che avanza ogni secondo. Le attività compaiono **dalla più recente (in alto) alla precedente** (richiesta dell'utente, 2026-12-17). **Deve essere sempre attiva mentre Claude lavora:** si apre da sola all'avvio di Claude (hook SessionStart, una sola volta) e dal navigatore, menu `G`, voce 5. Se non c'è, Claude la apre; se resta senza righe mentre Claude lavora, mancano gli hook (`.claude\settings.local.json` non va su git e non torna con un pull o con la `Z`: si ricrea con gli eventi SessionStart, UserPromptSubmit, Pre/PostToolUse, PostToolUseFailure, Notification, Stop, tutti verso `python C:/CASA/RUST_PROJECT/BAT/attivita_claude.py`, più `ATTIVITA_CLAUDE.ps1 -Apri` su SessionStart); la finestra stessa lo segnala con l'avviso NESSUNA ATTIVITA REGISTRATA OGGI. Il ragionamento non ha un evento suo: è il tempo tra due comandi (stato RAGIONO); `showThinkingSummaries` mostra in più i riassunti del ragionamento nella conversazione. |

### 2.6 Consegna al cliente (livello 99)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 2.6.1 | Un solo crate di consegna | `99_PROG\programma_generale` è l'unico crate di consegna: dipende dai macro come dipendenze **opzionali** attivate da feature. |
| 2.6.2 | Cliente con tutto | `cargo build --release -p programma_generale --features completo`. Solo lavori pubblici e presenze: `--features llpp,pres`. I profili stanno in `99_PROG\PROFILI.txt` (un cliente per riga). |
| 2.6.3 | Sorgente al cliente | `BAT\ESPORTA_CLIENTE.ps1 -Profilo <NOME>` copia in una cartella nuova solo `02_BASE` e i macro scelti con un workspace ridotto e verifica con `cargo check`. Non scrive mai dentro il workspace. |
| 2.6.4 | Cosa esce verso i clienti | Verso i clienti escono solo i crate dei macro scelti e `02_BASE`; il catalogo, la mappa e i bat non escono. |
| **2.6.5** | **Crate `programma_generale` (PROGRAMMA GENERALE)** | gruppo: le righe seguenti |
| 2.6.6 | Programma con finestra (egui) | menu ad albero a sinistra con le stesse voci della mappa (livelli `NN_`, micro `NN_XXXX`, nomi dal catalogo, SERVIZI in fondo), casella combinata con filtro, barra del titolo, barra comandi modificabile, zoom, tema chiaro/scuro, Chiudi. |
| 2.6.7 | Componenti grafici | Componenti grafici dalla libreria esterna `egui_custom` (dipendenza dalla cartella locale, **sola lettura, mai push**: regola 7.4; scheda `96_LIB\EGUI_CUSTOM.md`). |
| 2.6.8 | Ricerca della radice | Cerca la radice del progetto risalendo dalla cartella del programma (la cartella con `03_CODICI\CODICI.csv`); impostazioni in `<cartella del programma>\Config\PROGRAMMA_GENERALE.ini`, log in `<cartella del programma>\Logs\`. |
| 2.6.9 | Avvio | `cargo run -p programma_generale`; dal navigatore menu `R` RUST, voce 1 (debug, per controllare gli errori) o 2 (release, versione definitiva): compilano solo se serve e avviano `programma_generale.exe` (regola 1.3). |
| 2.6.10 | Stato | **primo scheletro** (2026-12-13), da controllare insieme; difetti e miglioramenti in `99_PROG\TODO_99_PROG.md`. |
| 2.6.11 | Feature dei macro | Le feature dei macro (consegna per cliente) non ci sono ancora: fase F8. |

### 2.7 98_TARGET (build di Cargo)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 2.7.1 | Cos'è | la cartella dove Cargo mette tutto ciò che compila (`.cargo\config.toml`: `target-dir = "98_TARGET"`). Eseguibili, librerie, file intermedi e cache: oggi `debug`, 150 MB circa, con `release` diventa più grande. |
| 2.7.2 | Ruolo nel progetto | tiene il risultato della compilazione **fuori dalle cartelle del codice**, così `02_BASE`, i macro e i micro contengono solo sorgenti e documenti, e i salvataggi e git non si portano dietro i binari. Sta al livello 98, tra `97_REGOLE` e `99_PROG`, perché il programma di consegna (99) è l'ultimo prodotto della catena e finisce qui: `cargo build --release -p programma_generale` produce `98_TARGET\release\programma_generale.exe`. |
| 2.7.3 | Regole | non contiene codice né documenti da conservare; **non va su git, nemmeno vuota** (`/98_TARGET/` nel `.gitignore` della radice, dal 2026-12-17; il suo `.gitignore` interno resta solo sul PC) e **non entra nei salvataggi** (`SALVATAGGIO_LOCALE_7ZIP.BAT`). Si rigenera sempre con `cargo build`. Non si modifica a mano. Non ha `TODO_`/`DONE_`: ogni `cargo clean` ne cancellerebbe il contenuto. |
| 2.7.4 | Nella mappa | compare come nodo di sola spiegazione (questa scheda); le sue sottocartelle non si navigano. |

### 2.8 Mappa (`01_MAPPE`, fase F4b)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 2.8.1 | Mappa generale | **Mappa generale** `01_MAPPE\MAPPA_GENERALE.html` (un solo file, racchiude le mappe di tutti i progetti) più un **mappa di livello** per ogni progetto, dentro la sua cartella (`04_CASA\MAPPA_04_CASA.html`). **Generati** in Python (`01_MAPPE\genera_mappe.py`, modello `modello_mappa.html`) dai `.md` di ogni livello, da `97_REGOLE`, dal piano e dal catalogo. Non si modifica a mano e **non va su git** (`.gitignore`: `**/MAPPA_*.html`). Il menu (albero a sinistra, SERVIZI come ultima voce) si costruisce dal disco e da `CODICI.csv`; non entrano `BAT`, `LOG`, `SALVATAGGI`, `ACCESS` né il README personale; `98_TARGET` entra solo come nodo con la spiegazione del suo ruolo (regola 2.7). La casella combinata filtra per parte di parola; la tabella `SERVIZI > RIFERIMENTI` usa le parole chiave del disco e di `01_MAPPE\parole_chiave.csv` (si modifica a mano). Dopo una modifica a regole, `TODO.md`, `DONE.md` o catalogo si rigenera dal navigatore, menu `P`, voce 2. |
| 2.8.2 | Menu a sinistra a scomparsa | (frecce rossa e gialla) in ogni mappa: regola 3.8. |
| 2.8.3 | Pubblico, privato, escluso | (richiesta dell'utente, 2026-12-18): la pagina SERVIZI > GIT E REPOSITORY ha una tabella con una riga per la radice, ogni servizio, ogni macro e ogni micro (micro sotto il loro macro): repository **pubblica** in cui va, repository **privata** (`REPO_PRIVATE` del generatore, oggi `RUST_50_SQLI` per intero, regola 6.3) e cosa resta **escluso**, solo sul PC. Gli esclusi si leggono da git (`git ls-files --others --ignored --exclude-standard --directory`) a ogni rigenerazione: mostrano i file che ci sono adesso. |
| 2.8.4 | Il generale contiene le mappe di livello | (richiesta dell'utente, 2026-12-18): nella mappa generale l'albero ha i menu di tutti i livelli e dei loro micro, gli stessi delle mappe di livello (`MAPPA_<NN_COD>.html`). Scegliendo una voce si aprono da soli il percorso fino a lei e i suoi sottomenu, anche da un link diretto (per esempio `MAPPA_GENERALE.html#05_COND`: menu principale `05_COND` con `05_ANAG`, `05_BILA`, ...); la freccia ▾/▸ li richiude. Dove sta: `modello_mappa.html`, funzione `disegnaPagina`. |
| 2.8.5 | Guida alla costruzione di un progetto | (richiesta dell'utente, 2026-12-18): un file `PROGETTO_<COD>.md` nella cartella del livello, per esempio `05_COND\PROGETTO_COND.md`, entra nella pagina del livello come **prima scheda, GUIDA PROGETTO**, prima di TODO e DONE (anche nel programma generale); si segue passo per passo. |
| 2.8.6 | Link diretto alla pagina | Ogni livello e micro ha un **link diretto alla sua pagina**: `MAPPA_GENERALE.html#<cartella con />[@SCHEDA\|TODO\|DONE\|README\|CODICI]`, per esempio `#04_CASA/04_AUTO@TODO`. Compare nel raccordo `CODICI_<COD>.MD` dei micro; voce `M` del navigatore. |
| 2.8.7 | Log | `LOG\MAPPE\`. |

## 3 RUST: codice Rust

### 3.1 Toolchain e workspace

| N. | Parola chiave | Descrizione |
|---|---|---|
| 3.1.1 | Un solo workspace | Un solo workspace alla radice (`Cargo.toml`, un solo `Cargo.lock`). Edition 2024, resolver 3. Target `x86_64-pc-windows-msvc`, solo 64 bit (il compilatore lo garantisce: non servono le regole `PtrSafe`/`LongPtr` di Access). |
| 3.1.2 | Membri del workspace | I membri si aggiungono a `members` quando il crate viene creato. Un crate nuovo eredita da `[workspace.package]` e da `[workspace.lints]`. |
| 3.1.3 | description e versione | Ogni `Cargo.toml` ha `description` e, per i micro, `[package.metadata.msys] livello = "NN"`. |

### 3.2 Qualità (collaudo)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 3.2.1 | Dopo ogni modifica, nell'ordine |  |
| 3.2.2 | Comandi | `cargo fmt --check` · `cargo clippy --workspace -- -D warnings` · `cargo test --workspace` · `cargo check --workspace` |
| 3.2.3 | Sostituto del collaudo Access | Sono il sostituto del "collaudo" di Access. Un crate con test rossi non si consegna. |

### 3.3 Lint del workspace

| N. | Parola chiave | Descrizione |
|---|---|---|
| 3.3.1 | Niente unsafe | `unsafe_code = "forbid"`: niente `unsafe`. Un'eccezione (per esempio COM/DAO) sta in un crate dedicato, con la motivazione nel `README_<COD>.MD` di quel crate. |
| 3.3.2 | Documentazione obbligatoria | `missing_docs = "warn"`: ogni elemento pubblico ha un commento `///` (è la "Description" del codice). |
| 3.3.3 | unwrap ed expect | `clippy::unwrap_used` e `expect_used`: solo nei test. |

### 3.4 Commenti: la spiegazione del codice

| N. | Parola chiave | Descrizione |
|---|---|---|
| 3.4.1 | Commenti chiari e completi | I commenti si scrivono **chiari e completi, in italiano**, perché da loro si genera la **documentazione del codice** (mappa > SERVIZI > DOCUMENTAZIONE CODICE RUST): chi la legge deve capire cosa fa ogni parte senza aprire il sorgente. |
| 3.4.2 | `//!` in cima a ogni file | a cosa serve il modulo, come si usa, le scelte importanti. |
| 3.4.3 | `///` su ogni elemento, anche privato | funzioni, struct e i loro campi, enum e le loro varianti, costanti. Si scrive **cosa fa** e **perché**, non come è scritto riga per riga: cosa riceve, cosa restituisce, quando dà errore, i casi particolari. Per un difetto corretto, il motivo (per esempio la costante `BORDO_CASELLA` del programma generale). |
| 3.4.4 | `//` dentro le funzioni | per spiegare un passaggio non ovvio. Dentro una funzione `///` non si usa (Rust lo segnala). |
| 3.4.5 | Clippy lo controlla | `missing_docs_in_private_items` nel `Cargo.toml` della radice, oltre a `missing_docs` per gli elementi pubblici. Un elemento senza `///` fa fallire il collaudo. |

### 3.5 Clippy: a cosa serve

| N. | Parola chiave | Descrizione |
|---|---|---|
| 3.5.1 | Cos'è Clippy | Clippy è il **controllore ufficiale del codice Rust**: un programma che si installa con il compilatore, legge il codice senza eseguirlo e segnala i problemi prima che diventino errori veri. È un revisore automatico che rilegge ogni riga. |
| 3.5.2 | Errori probabili | codice che compila ma rischia di sbagliare o di fermarsi (un `unwrap()` su un file che può mancare, un confronto sempre vero, un ciclo senza fine). |
| 3.5.3 | Codice complicato | suggerisce la forma più semplice (`if x == true` diventa `if x`, una copia inutile di una variabile si toglie). |
| 3.5.4 | Lentezze evitabili | per esempio una stringa ricostruita a ogni giro di un ciclo. |
| 3.5.5 | Le regole del progetto | quelle della regola 3.3, tradotte per la macchina nel `Cargo.toml` della radice (`[workspace.lints.rust]` e `[workspace.lints.clippy]`): niente `unsafe`, documentazione `///` di ogni elemento pubblico, niente `unwrap`/`expect` fuori dai test. Oltre a queste, clippy ha centinaia di controlli suoi già attivi. |
| 3.5.6 | Esempi di controlli | vedi la tabella 3.5.6 sotto (Chi, Cosa controlla) |
| 3.5.7 | Clippy nel collaudo | Nel collaudo si lancia con `cargo clippy --workspace -- -D warnings` (navigatore: menu `C`, voce 1): `-D warnings` trasforma ogni avviso in errore, quindi basta un avviso perché l'ESITO sia ERRORE e il codice non si consegni. Gli avvisi di librerie esterne in sola lettura (per esempio `egui_custom`) compaiono ma non bloccano. |

**Tabella 3.5.6**

| Chi | Cosa controlla |
|---|---|
| compilatore (`cargo build`) | che il codice sia **corretto**: si può trasformare in un programma |
| `cargo fmt` | che il testo sia **in ordine** (rientri, spazi, a capo) |
| `cargo clippy` | che il codice sia **scritto bene** e rispetti le regole |
| `cargo test` | che il programma **si comporti** come previsto |

### 3.6 Errori e log

| N. | Parola chiave | Descrizione |
|---|---|---|
| 3.6.1 | Errori con Risultato | Ogni funzione che può fallire restituisce `base_err::Risultato<T>`; il punto di chiamata entra nell'errore. |
| 3.6.2 | Log da base_log | Il log passa da `base_log` (R4). Un `println!` non è un log. |

### 3.7 Organizzazione del codice

| N. | Parola chiave | Descrizione |
|---|---|---|
| 3.7.1 | Un file ha una responsabilità | Un file ha una responsabilità. Un modulo sopra le 500 righe si divide. |
| 3.7.2 | Nessuna funzione duplicata tra tipi | una funzione parametrica (lezione di TB30: sei funzioni quasi uguali per sei tipi di oggetto). |
| 3.7.3 | Percorsi relativi | Percorsi sempre relativi alla cartella del programma o alla radice del workspace. |
| 3.7.4 | Dati di test in `tests\` del crate | Dati di test in `tests\` del crate, mai dati reali. |

### 3.8 Interfaccia: treeview a scomparsa e schede (Rust e HTML)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 3.8.1 | Regola dell'utente | Regola dell'utente (2026-12-18, regola d'oro 13 di `CLAUDE.md`), **per tutte le finestre Rust e per tutti le mappe HTML** (generale e di ogni livello). Ogni mappa e ogni finestra nuova si **progetta** con due parti: |
| 3.8.2 | treeview a sinistra a scomparsa e comparsa | (sotto); |
| 3.8.3 | al centro un tab control con più pagine (schede) | una per ogni cosa da usare, ciascuna una volta sola (niente schede doppie): nella mappa SCHEDA, GUIDA PROGETTO, TODO, DONE, README, CODICI, nella barra in alto della pagina; nel programma generale le 12 schede di `lib_egui::schede` (Pagina, Rate TARI, Griglia di prova, le altre da riempire) e, nella Pagina, le schede dei documenti. |
| 3.8.4 | Il treeview a scomparsa |  |
| 3.8.5 | Menu ad albero | il menu ad albero a sinistra **si nasconde e ricompare con una freccia**: **rossa ⏴** accanto ai comandi in cima al menu lo nasconde; **gialla ⏵** in alto a sinistra della pagina, visibile solo a menu nascosto, lo fa ricomparire; |
| 3.8.6 | Menu nascosto | a menu nascosto la pagina prende tutta la larghezza; la scelta si ricorda alla prossima apertura dove si può (mappa: nel browser, `localStorage`); |
| 3.8.7 | Dove sta | dove sta: programma generale `99_PROG\programma_generale\src\albero_ui.rs` (`freccia`, `FRECCIA_CHIUDI`, `FRECCIA_APRI`) e `app.rs`, anche da Visualizza > Menu a sinistra; mappa `01_MAPPE\modello_mappa.html` (`#chiudiLato`, `#apriLato`), quindi in ogni mappa generata. Una finestra nuova con un menu a sinistra fa lo stesso, con gli stessi colori. |

### 3.9 Dati Access

| N. | Parola chiave | Descrizione |
|---|---|---|
| 3.9.1 | Lettura/scrittura dei dati normali | SQLite, un file per macro; i micro con interfaccia usano SeaORM di `egui_custom` (regola 6.6 Accesso dai micro). |
| 3.9.2 | Inventario degli oggetti Access | Lettura dell'inventario degli oggetti (`MSysObjects`): solo via **DAO**, non via ODBC (permesso negato). Vedi regola 5.4. |

## 4 NOMI: nomi, codici e livelli

Fonte dei codici: `03_CODICI\CODICI.csv` (schema in `03_CODICI\CODICI_SCHEMA.md`). Se un codice cambia, si cambia prima lì. Motivazioni e storia: `PIANO_PROGETTO_RUST.md`, sezione 4.

### 4.1 Identità di un progetto e di un micro

| N. | Parola chiave | Descrizione |
|---|---|---|
| 4.1.1 | Progetto (macro) | livello a 2 cifre + codice di **3 o 4 lettere** (`04_CASA`). È il crate madre. |
| 4.1.2 | Lunghezza del codice: 3 o 4 caratteri | (decisione dell'utente, 2026-12-13: un po' di flessibilità; prima solo 4). Si preferiscono 4 lettere; 3 quando la sigla naturale è di 3 (`IMU`). Il resto della regola non cambia: maiuscole o cifre, unico dentro il macro. |
| 4.1.3 | Micro | (anche annidato): codice di 3 o 4 caratteri, con il livello del macro ripetuto (`04_CASA\04_AUTO\04_ASSI`). |
| 4.1.4 | Identità completa = (livello, codice) | Il codice è unico dentro il macro, a qualsiasi profondità: `DF01` può esistere in `05_COND` e in `08_LOTT`, perché cambia il livello. |
| 4.1.5 | Due famiglie di codici micro | **descrittivi** di 3 o 4 lettere (`AUTO`, `ASSI`, `ANAG`, `MILL`, `IMU`) e **di tipo** con 2 lettere + 2 cifre: `DFnn` definizioni, `TBnn` archivi, `UTnn` utilità. |
| 4.1.6 | Livelli di servizio 96-99 | (`96_LIB`, `97_REGOLE`, `98_TARGET`, `99_PROG`): il nome può avere da 3 a 6 lettere. Sono crate di servizio con una loro logica (vedi `CLAUDE.md`). |
| 4.1.7 | Il livello `02` (`02_BASE`) è il comune | ciò che serve a più macro sale in `02_BASE` (R2). |
| 4.1.8 | Parentela | La parentela (chi è figlio di chi) sta nel catalogo, non nel nome. |

### 4.2 Schema dei nomi

| N. | Parola chiave | Descrizione |
|---|---|---|
| 4.2.1 | Schema dei nomi | vedi la tabella 4.2.1 sotto (Cosa, Schema, Esempio) |
| 4.2.2 | Il prefisso dice il proprietario, non dove l'oggetto si trova | Una tabella collegata mantiene il nome che ha nel database di origine. |
| 4.2.3 | `P` davanti al livello | i moduli e le classi VBA non possono iniziare con una cifra. Una regola per tutti gli oggetti. Le cartelle restano `NN_...`. |
| 4.2.4 | Livello nei crate | Nei crate il livello non entra nel nome (Cargo non accetta nomi che iniziano con una cifra): sta nella cartella e in `[package.metadata.msys] livello = "04"`. |
| 4.2.5 | Tipi di oggetto | Tipi di oggetto (elenco chiuso; uno nuovo si aggiunge qui prima di usarlo): `QrySlc`, `QryUpd`, `QryIns`, `QryDlt`, `Frm`, `Rpt`, `Mcr` (macro, aggiunto il 2026-12-15), `Mdl`, `Cls`, `Srv`. |
| 4.2.6 | `TB<NN>` di un oggetto di servizio | **`TB<NN>` di un oggetto di servizio** = la tabella di cui l'oggetto lavora i dati: per le query che scrivono, la tabella in cui scrivono. **`TB00`** = oggetto non legato a una tabella (moduli, macro, maschere di menu). Provvisorio (2026-12-15, primo `.mdb` rinominato: `04_SPES`): in un `.mdb` esistente le tabelle di definizione interne al micro prendono `TB51`-`TB59` con il nome che inizia per `DEF_` (`P04_SPES_TB55_DEF_ANNI`), finché non diventano `DFnn` del catalogo (regola 4.4). Access non distingue le maiuscole: i codici differiscono per le lettere. |
| 4.2.7 | Massimo 64 caratteri | **Massimo 64 caratteri** per il nome completo (limite Access). Parte fissa massima 24 (con un codice di 4 lettere; 23 con uno di 3), restano 40 per il nome. |
| 4.2.8 | Vietati | spazi, accenti, `- . ! [ ]`, separatori decorativi (`}---@`, `{@@}`), date e `_OLD` in oggetti in uso (le versioni stanno in git), oggetti `Copia di ...`. Oggetti di prova: prefisso `ZZ_`, mai nella versione consegnata. |

**Tabella 4.2.1**

| Cosa | Schema | Esempio |
|---|---|---|
| Cartella macro | `NN_MACR` | `04_CASA` |
| Cartella micro | `NN_MICR` | `04_CASA\04_AUTO\04_ASSI` |
| Crate macro | `macr` minuscolo | `casa` |
| Crate micro | `macr_micr[_sotto]` | `casa_auto`, `casa_auto_assi` |
| Crate base | `base_<nome>` | `base_log` |
| Database Access | `<NN>_<MICR>_<NOME>.mdb` (o `.accdb`) | `04_ASSI_ASSICURAZIONE.mdb`, `05_REGI_DATI.accdb` |
| Tabella | `P<NN>_<MICR>_TB<NN>_<NOME>` | `P04_AUTO_TB01_ARCHIVIO` |
| Oggetto di servizio | `P<NN>_<MICR>_TB<NN>_<TIPO>_<NN>_<NOME>` | `P04_AUTO_TB01_QrySlc_01_ELENCO` |
| File Rust | `snake_case` | `bolli.rs` |

### 4.3 Filtri di estrazione

| N. | Parola chiave | Descrizione |
|---|---|---|
| 4.3.1 | Filtri | vedi la tabella 4.3.1 sotto (Estrae, Filtro) |
| 4.3.2 | Figli di un oggetto | Per risalire ai figli (tutta la discendenza di AUTO) serve il catalogo: il nome non basta. |
| 4.3.3 | Repository su GitHub | tutte iniziano con `RUST_` (filtro di estrazione `RUST_`): regola e nomi in regola 2.1 Git. |

**Tabella 4.3.1**

| Estrae | Filtro |
|---|---|
| tutto il progetto 04 | `P04_*` |
| un micro | `P04_AUTO_*` |
| un sotto-micro | `P04_ASSI_*` |
| tutto ciò che deriva da una tabella 1 | `*_TB01_*` |
| le select di un micro sulla tabella 1 | `P04_ASSI_TB01_QrySlc_*` |
| tutte le `DF01` di tutti i macro | `P*_DF01_*` |

### 4.4 Definizioni `DFnn`, archivi `TBnn`, utilità `UTnn`

| N. | Parola chiave | Descrizione |
|---|---|---|
| 4.4.1 | Appartengono al macro | Appartengono a un macro e prendono il suo livello (`P05_DF01_TB01_CODICI`). |
| 4.4.2 | Numero unico nel macro | Il numero `DFnn`/`TBnn` è unico **dentro il macro**, anche tra micro diversi: il catalogo assegna il successivo libero. |
| 4.4.3 | Usati da più macro | salgono al livello 02 (`02_BASE`; `P02_DF01_...`, crate `base_df01`). |
| 4.4.4 | Crate delle definizioni | Sono un crate (`cond_df01`) solo se hanno codice Rust; se sono solo una tabella, sono una riga del catalogo e un oggetto nel `.mdb`. |
| 4.4.5 | Micro unico delle definizioni `DEF` | (decisione dell'utente, 2026-12-17, prima applicazione `05_COND\05_DEF`): un macro può raccogliere tutte le sue definizioni in un micro descrittivo `DEF`, che prende il posto dei `DFnn` di quel macro. Le tabelle portano il codice dell'area che le usa: `P<NN>_DEF_TB<NN>_<XXX>_<NOME>` (`P05_DEF_TB01_ANAG_RUOLI`), con un blocco di numeri per area. `DEF` è il micro più in basso del macro: tutti lo usano, lui usa solo `02_BASE`. |

### 4.5 Ogni oggetto Access ha la Description

| N. | Parola chiave | Descrizione |
|---|---|---|
| 4.5.1 | Nome esteso e attività | Nome esteso e attività. Senza Description l'oggetto non è accettato dal collaudo. |

### 4.6 Nomi certi: MAPPA (`.html`), PROGRAMMA (`.exe`), REPOSITORY (`.git`) (decisione dell'utente, 2026-12-19)
Dal nome si capisce il tipo. Vale per testi, nomi di file e cartelle, navigatore e risposte di Claude.

| N. | Parola chiave | Descrizione |
|---|---|---|
| 4.6.1 | MAPPA = `.html` | Pagina HTML generata: si apre nel browser e si legge. Nomi: `MAPPA_GENERALE.html` (in `01_MAPPE`) e `MAPPA_<NN_COD>.html` nella cartella del livello (es. `MAPPA_05_COND.html`). |
| 4.6.2 | PROGRAMMA = `.exe` | Eseguibile Rust: si compila e si avvia, lavora sui dati. Nomi: `programma_generale.exe` (in `99_PROG`) e `programma_<nn>_<cod>.exe` per un micro (es. `programma_04_tari.exe`), in minuscolo. |
| 4.6.3 | REPOSITORY = `.git` | Copia su GitHub di una cartella con la sua storia. Nomi: `RUST_PROJECT` (radice) e `RUST_<NN>_<COD>` (es. `RUST_05_COND`). |
| 4.6.4 | Solo nomi certi | Ci si riferisce a mappe, programmi e repository solo con i nomi dei tre elenchi (4.6.9-4.6.11). |
| 4.6.5 | Niente "master" | La parola "master" non si usa più, né nel testo né in un nome nuovo. |
| 4.6.6 | Micro di regia | Il micro che guida le operazioni su più micro di un macro si chiama `<NN>_REGI` (es. `05_COND\05_REGI`). |
| 4.6.7 | Nome nuovo `.html` | Non si sceglie: il generatore dà a un livello nuovo la sua `MAPPA_<NN_COD>.html`. |
| 4.6.8 | Nome nuovo `.exe` | Nel `Cargo.toml` del micro: `[[bin]] name = "programma_<nn>_<cod>"` e la `description` scritta come attività in breve ("gestire la TARI: ..."). Il generatore avvisa se un `.exe` non comincia con `programma_`. |
| 4.6.9 | `apri elenco .html` | Mostra i file `.html` con la loro attività (`ELENCO_MAPPE_E_PROGRAMMI.md`). Sinonimi: `apri file .html`, `apri elenco file .html`; nella casella combinata della mappa generale anche `mappa .html`, `html`, `.html`. |
| 4.6.10 | `apri elenco rust.exe` | Mostra i file `.exe` con la loro attività (`ELENCO_MAPPE_E_PROGRAMMI.md`). Sinonimi: `apri file rust.exe`, `apri elenco file rust.exe`; nella casella combinata della mappa generale anche `mappa.exe`, `.exe`, `rust.exe`. |
| 4.6.11 | `apri elenco repository` | Mostra le repository in ordine alfabetico (`REPOSITORY_GITHUB.md`). Sinonimi: `apri file .git`, `apri elenco file .git`; nella casella combinata della mappa generale anche `repository`, `elenco repository`, `mappa repository`. |
| 4.6.12 | `apri regole` | Mostra la tabella di tutte le regole. Sinonimi: `apri tabella regole`, `apri elenco regole`; nella casella combinata della mappa generale anche `regole`, `mappa regole`, `nomi certi` (SERVIZI › REGOLE). `apri regola <numero>` mostra una regola (o un punto: `apri regola 4.6.8`); `apri regola nomi` mostra questa. |
| 4.6.13 | Chiavi per Sublime | `$Elenco$Html`, `$Elenco$Rust_exe`, `$Elenco$Repository`: scritte dal generatore dentro gli elenchi. |
| 4.6.14 | Testi di storia | `DONE*.md`, `PIANO_PROGETTO_RUST.md`, log e salvataggi restano con i nomi di allora. |
| 4.6.15 | Pagina NOMI CERTI della mappa | In `MAPPA_GENERALE.html`, SERVIZI > **NOMI CERTI**: le tre tabelle (4.6.9-4.6.11) navigabili, generate dagli stessi dati degli elenchi; clic sul nome di una mappa = il livello, su un crate = la sua cartella, su una repository = la sua pagina GitHub. Le chiavi `apri elenco ...` portano lì nella ricerca della mappa; la pagina si apre con `apri nomi certi` o `mappa nomi`. |
| 4.6.16 | Griglia dei sinonimi | In fondo alla pagina NOMI CERTI: per ogni destinazione (elenco `.html`, `.exe`, repository, pagina NOMI CERTI, REGOLE) i suoi sinonimi e la descrizione, letti da `01_MAPPE\parole_chiave.csv` (una chiave nuova si aggiunge solo lì). Si apre con `apri griglia sinonimi`, `griglia sinonimi` o `sinonimi`. |

## 5 ACCESS: oggetti Access

Valgono per i database Access (`.mdb`) che accompagnano i crate. Lo schema dei nomi è nella regola 4.2.

### 5.1 Principi

| N. | Parola chiave | Descrizione |
|---|---|---|
| 5.1.1 | Il codice sta in Rust | in testo e in git. Un database Access contiene tabelle, query e form di servizio: non è la fonte del codice. |
| 5.1.2 | I `.mdb` | I `.mdb`, `.accdb`, `.ldb`, `.laccdb` **non vanno in git** (`.gitignore`). Il loro inventario (catalogo e oggetti) si esporta in csv, che va in git. |
| 5.1.3 | Una tabella ha una sola responsabilità (R1) | Una tabella ha una sola responsabilità (R1). Lezione di TB30: una tabella con 58 campi che mescola inventario, comandi e flag non si rifà. |
| 5.1.4 | Tabelle di lavoro | niente `_TMP` fisse; la copia di lavoro è una **transazione** di `base_db`. |
| 5.1.5 | Tabelle collegate | Le tabelle collegate hanno nel front-end lo stesso nome che hanno nel back-end. |
| 5.1.6 | Campi | `ID` chiave primaria, indice unico sulla chiave di business, e `ATTIVO`, `DATA_INS`, `DATA_MOD`, `NOTE` (modello di TB12). Niente campi usati come separatori (`PK____`, `EX____`). |

### 5.2 Il database Access sta nel suo micro: cartella `MDB` (decisioni dell'utente, 2026-12-13)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 5.2.1 | Un micro, un posto | il database Access di un micro sta in `<cartella del micro>\MDB\` (per esempio `04_CASA\04_SPES\MDB\`); un database che serve tutto un macro sta in `<macro>\MDB\`. La cartella `MDB` distingue Access da Rust: nel micro, Rust sta nelle sue cartelle (`src\`, ...), Access in `MDB\`. Ogni micro è indipendente. |
| 5.2.2 | Cartella ACCESS tolta | La cartella **`ACCESS` della radice è superata** (decisione dell'utente, 2026-12-13) ed è stata **mandata nel cestino il 2026-12-16** su richiesta dell'utente (conteneva solo `.gitignore`, `LEGGIMI.md` e `CLAUDE_SUPERATO.txt`): i progetti Access stanno nei livelli, nella cartella `MDB` del loro micro. Niente registro a parte: dove sta il database di un micro lo dice la colonna `DatabaseAccess` del catalogo (`03_CODICI\CODICI_SCHEMA.md`). |
| 5.2.3 | Nome del file | `<NN>_<MICR>_<NOME>.mdb` o `.accdb` (regola 4.2), per esempio `04_SPES_GE_CASA.mdb`. Un micro con back-end e front-end separati usa `_DATI` (solo le tabelle di cui è proprietario) e `_GE` (il **gestore**: collegamenti alle proprie tabelle e, in sola lettura, a quelle dei micro che usa, più gli oggetti di servizio: query, maschere, report, codice). Esempio: `05_ANAG_DATI.accdb`, `05_ANAG_GE.accdb`. Un micro usa i servizi di un altro aggiungendo il `_GE` del proprietario come riferimento VBA, senza copiarli (`CLAUDE.md`, Regole dei microprogetti, R8). Il micro di regia (`<NN>_REGI`) di un macro ha solo il `_GE`. Decisione dell'utente del 2026-12-17: prima si usava `_GESTIONE`. I file che esistono già con `_GESTIONE` (`05_REGI`, `05_ANAG`, `05_GIUR`, `05_MILL`) mantengono il nome finché non vengono sostituiti (`05_COND\PROGETTO_COND.md`, 4.4). |
| 5.2.4 | Copia, non spostamento | i progetti Access sparsi in `C:\CASA` si copiano nel micro; l'originale resta dov'è finché la copia non funziona, poi va in `SALVATAGGI` a mano (un solo proprietario, regola d'oro 3). Le correzioni (per esempio a 64 bit: `Declare PtrSafe`, `LongPtr`) si fanno sulla copia. |
| 5.2.5 | Collegamenti dentro il macro | (decisione dell'utente, 2026-12-17): ogni tabella collegata punta al database del macro in cui la tabella è locale (il proprietario), mai a un altro macro o a cartelle fuori dal progetto. Una tabella che serve e sta fuori si importa nel database di un micro del macro, che ne diventa il proprietario. Strumento: `BAT\RICOLLEGA_MDB.ps1 -Cartella <macro>` (navigatore `K` 6): prima la prova (`-Prova`), poi le modifiche; `-Alias` per un'origine rinominata, `-TogliRotti` per togliere i collegamenti senza origine nel macro. Va rilanciato dopo aver spostato o rinominato un database. |
| 5.2.6 | Mai su GitHub | il blocco generato del `.gitignore` di ogni repository esclude la cartella `MDB/` e i file `*.mdb`, `*.accdb`, `*.ldb`, `*.laccdb` (`BAT\GIT_REPOSITORY.ps1`, azione `Inizializza`). Confermato dall'utente il 2026-12-19: i database con i dati non vanno mai su GitHub (la repository `RUST_ACCESS` prevista il 2026-12-12 non si fa); **i dati si recuperano da SQLite**, salvato nella repository privata `RUST_50_SQLI` (regola 6.3). **Al massimo** si può costruire per ogni micro un gestore `_GE` **senza dati** (solo tabelle collegate, query, maschere, report, codice) che va nella repository del macro; finché non c'è, anche il `_GE` resta fuori da git. |
| 5.2.7 | Salvataggi separati | le cartelle `MDB` non entrano nei salvataggi dei crate, di `TUTTO` e di `A`; ognuna si salva da sola, solo quando si sceglie (regola 2.3 Salvataggi locali): i database grandi non gonfiano ogni archivio. |
| 5.2.8 | Dati verso SQLite | si sincronizzano micro per micro nel database SQLite del macro (capitolo 6). Access è il proprietario dei dati finché il micro Rust non è completo; poi il `.mdb` resta in `MDB\` come backup e laboratorio (oggetti di prova con prefisso `ZZ_`). |

### 5.3 Nomi e versioni

| N. | Parola chiave | Descrizione |
|---|---|---|
| 5.3.1 | Nessun separatore decorativo | Nessun separatore decorativo (`}---@`, `{@@}`), nessuna data o `_OLD` nel nome di un oggetto in uso: le versioni stanno in git. |
| 5.3.2 | Oggetti di prova con prefisso `ZZ_` | Oggetti di prova con prefisso `ZZ_`, mai nella versione consegnata. |
| 5.3.3 | Correzione automatica dei nomi | (Opzioni, Database corrente) disattivata prima di rinominare: corregge solo una parte dei riferimenti. |
| 5.3.4 | Riferimenti come testo | Riferimenti scritti come testo (`DoCmd.OpenForm "..."`, `DLookup`, SQL in `RecordSource`, macro, `SourceObject`): si cercano nei file prima di rinominare e si registrano. |
| 5.3.5 | Sottoform | Il controllo sottoform ha nome diverso dalla form che contiene: `Sfr_` + il progressivo. |

### 5.4 Lettura della struttura (scanner)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 5.4.1 | MSysObjects solo con DAO | `MSysObjects` **non è leggibile via ODBC**. Si legge con **DAO** (`DAO.DBEngine.120`, driver ACE a 64 bit) su una **copia** del `.mdb`, in sola lettura: aprire un `.mdb` con Access lo modifica. |
| 5.4.2 | Oggetti ignorati | Lo scanner ignora gli oggetti temporanei (`~sq_*`) e le tabelle di sistema (`MSys*` senza underscore); segnala i separatori decorativi e i collegamenti rotti. |

### 5.5 Librerie e riferimenti

| N. | Parola chiave | Descrizione |
|---|---|---|
| 5.5.1 | Riferimento VBA rotto | Un riferimento VBA rotto si ripara con una routine di riaggancio indicando GUID e versione; non si copiano librerie di sistema in System32. |
| 5.5.2 | Riferimento VBA a un .mdb | Il riferimento VBA a un altro `.mdb` come libreria è escluso (R2/R8): se il file manca, il cliente non compila più. |

### 5.6 Collaudo degli oggetti (scanner, F6)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 5.6.1 | Scanner | `BAT\SCANNER_MDB.ps1 -Mdb <file.mdb>` (navigatore: menu `K`, voce 5): lavora su una **copia** in `%TEMP%`, in sola lettura, e **non modifica** il database. Scrive l'inventario in `03_CODICI\OGGETTI\OGGETTI_<mdb>.csv` (in git, un file per database); con `-Riempi` sostituisce le righe di quel database nella tabella `OGGETTI` di `03_CODICI.mdb`. |
| 5.6.2 | Per ogni oggetto controlla | nome conforme allo schema, lunghezza ≤ 64, caratteri vietati, data o `_OLD`, `Copia di`, `ZZ_`, codice (livello, micro) in catalogo, tipo del nome uguale al tipo reale, Description presente, collegamento non rotto, nome collegato uguale all'origine. Gli oggetti fuori regola finiscono nell'elenco e nella colonna `Motivo`: **non si correggono da soli**. |
| 5.6.3 | Tipi del csv | `QrySlc QryUpd QryIns QryDlt Frm Rpt Mdl Cls` (schema dei nomi) e `Tbl` tabella, `Lnk` tabella collegata, `Mcr` macro (solo dello scanner). |
| 5.6.4 | Oggetto senza proprietario | Un oggetto senza proprietario valido (nessun `P<NN>_<MICR>_` o codice fuori catalogo) resta nel csv ma non entra nella tabella `OGGETTI`, che richiede (livello, codice) presenti in `CODICI`. |
| 5.6.5 | Limiti noti | form, report, macro e moduli si leggono dai contenitori DAO, che esistono solo nei database creati da Access; **non provato su un `.mdb` di Access vero**. |

## 6 SQLITE: il database dei micro Rust (livello 50)

**Stato: DECISA (D2, decisione dell'utente, 2026-12-13); primo database costruito il 2026-12-17 (`04_TARI`, micro pilota F7), regola 6.6.** I dati di Rust stanno in SQLite; Access è il proprietario dei dati finché il micro Rust non è completo, poi resta come backup e laboratorio. Obiettivo: la migrazione completa da Access a Rust, un micro progetto alla volta.

### 6.1 Scopo

| N. | Parola chiave | Descrizione |
|---|---|---|
| 6.1.1 | Un database SQLite per ogni macro | (decisione dell'utente, 2026-12-19, che supera "un database per micro" del 2026-12-13): un file per macro, con le tabelle di tutti i suoi micro, per esempio `05_COND.sqlite` per tutto il condominio. **Perché:** i micro di un macro si usano a vicenda; in un file solo SQLite controlla le chiavi esterne e le transazioni valgono su tutte le tabelle, senza `ATTACH`; un file solo da sincronizzare e da salvare (principio di semplicità). La proprietà resta **per tabella**: il nome (`<NN>_<MICRO>_TB<NN>_...`, regola 6.4) dice quale micro la possiede, e solo quel micro ci scrive (`CLAUDE.md`, Regole dei microprogetti, R1 e regola pratica 1). Il file si popola dai database Access dei micro, nelle loro cartelle `MDB` (regola 5.2), e Rust lo usa per sviluppare gli oggetti dei micro. Un macro non apre il database di un altro macro (R2). |

### 6.2 Proprietario e scrittore (decisioni dell'utente, 2026-12-13)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 6.2.1 | Access proprietario | **Access è il proprietario dei dati finché il micro Rust non è completo.** In questa fase la sincronizzazione Access → SQLite è attiva e **Rust legge soltanto** il database del micro. |
| 6.2.2 | Un solo scrittore | **Un solo scrittore alla volta per ogni micro progetto.** Mai Access e Rust insieme sugli stessi dati. |
| 6.2.3 | Passaggio di proprietario, micro per micro | quando il micro Rust è completo la sincronizzazione si spegne, il SQLite diventa il **proprietario unico** e Rust ci scrive. Il `.mdb` resta nella cartella `MDB` del micro come backup e come laboratorio per provare soluzioni da riportare in Rust (come idee e strutture, non come dati). |
| 6.2.4 | Tabelle usate da più micro | stanno nel database del macro con il nome del micro proprietario (tabella `TABELLE` del catalogo); gli altri micro dello stesso macro le leggono attraverso il servizio del proprietario, senza scriverci. |

### 6.3 Dove sta

| N. | Parola chiave | Descrizione |
|---|---|---|
| 6.3.1 | Livello 50 | Livello **50**, libero (10-95): cartella `50_SQLI`, crate `sqli`. Il nome ha 3 o 4 lettere come tutti i livelli 10-95 (regola 4.1); `50_MSQLITE` ne ha 7 e non sarebbe ammesso. Se si preferisce il nome lungo, il posto giusto è un crate di servizio (96-99, nome da 3 a 6 lettere: `SQLITE` ne ha 6). |
| 6.3.2 | I file dei dati | `50_SQLI\DATI\<NN>_<MACRO>.sqlite`, uno per macro (identità livello + codice del macro, per esempio `04_CASA.sqlite`, `05_COND.sqlite`). |
| 6.3.3 | Dati solo in repository privata | **I dati vanno su GitHub solo in una repository PRIVATA** (decisione dell'utente, 2026-12-13; rivista il 2026-12-19): la repository del livello, **`RUST_50_SQLI`, è privata** e contiene anche `50_SQLI\DATI` con i file `.sqlite` (la repository a parte `RUST_50_SQLI_DATI` non si fa: una repository in meno). **Attenzione:** se `RUST_50_SQLI` diventasse pubblica, i dati diventerebbero pubblici con lei. Tutto il resto del progetto resta pubblico. Le repository pubbliche non contengono mai dati (spese, condominio, presenze sono dati personali). |
| 6.3.4 | Limite di GitHub | un file oltre 100 MB viene rifiutato (avviso già oltre 50 MB). Se un database ci arriva, per quel macro si passa a un'esportazione `.sql` in testo. |
| 6.3.5 | Git pubblico | In git pubblico va lo **schema** (la `struct` della riga nel crate del micro, che crea la tabella all'avvio), così la struttura si ricostruisce anche senza i dati. |
| 6.3.6 | Livello nel catalogo | Registrare il livello in `CODICI.csv` (`NUOVO_MICRO.ps1`: oggi accetta solo 04-09 e 96, va esteso al 50). |

### 6.4 Nomi delle tabelle

| N. | Parola chiave | Descrizione |
|---|---|---|
| 6.4.1 | Nomi delle tabelle | Stessa regola degli oggetti Access (regola 4.2), senza il prefisso che non serve: `<NN>_<MICRO>_TB<NN>_<NOME>` (es. `04_ASSI_TB01_POLIZZE`). Così una tabella Access e la sua gemella SQLite hanno lo stesso nome, e l'importazione è 1 a 1. Massimo 64 caratteri, come in Access. |

### 6.5 Regole di dipendenza (importanti)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 6.5.1 | Niente macro su macro | Un macro non usa un altro macro (`CLAUDE.md`, Regole dei microprogetti, R2). Il crate del livello 50 **non contiene la logica dei micro**: contiene solo apertura, connessione, creazione dello schema e importazione. |
| 6.5.2 | Ogni micro scrive le sue tabelle | Ogni micro **scrive solo le proprie tabelle**, nel file del suo macro; le tabelle degli altri micro le legge attraverso il loro servizio. Come ci accede: regola 6.6 (dal 2026-12-17 SeaORM di `egui_custom`, non più il trait `base_db`). |
| 6.5.3 | Schema | ogni micro dichiara le sue tabelle nel suo crate (la `struct` della riga genera la tabella). |
| 6.5.4 | Niente `unwrap()`/`panic!` | errori con `base_err`, log con `base_log`. |

### 6.6 Accesso dai micro: SeaORM di `egui_custom` (decisione dell'utente, 2026-12-17, micro pilota `04_TARI`)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 6.6.1 | Navigare nei database (2026-12-18) | programma generale, scheda **Esplora SQLite**: si sceglie il database di `50_SQLI\DATI`, poi la tabella, e le righe si scorrono nella griglia comune (al massimo 100000 righe per tabella). **Sola lettura:** il file si apre con `mode=ro`, `+` e `-` danno un avviso (regola 6.2). Codice: `lib_egui::sqlite` (feature `sea_orm`), che contiene anche `esegui`, la funzione comune per i lavori asincroni di SeaORM (la usa anche `04_TARI`); scheda in `99_PROG\programma_generale\src\esplora.rs`. |
| 6.6.2 | Griglia comune (2026-12-18) | un micro mostra le sue tabelle nella griglia di tutti i progetti (`lib_egui::griglia`) implementando `DatiGriglia` con la stessa connessione SeaORM; esempio `04_CASA\04_TARI\src\griglia.rs` (`+` aggiunge, `-` manda nel cestino), mostrato dal programma generale nella scheda Rate TARI. |
| 6.6.3 | Micro con interfaccia | Un micro con interfaccia legge e scrive il suo database con il backend **SeaORM** di `egui_custom` (feature `sea_orm`, `96_LIB\EGUI_CUSTOM.md`): la `struct` della riga, con `#[backend_sea_orm(module = .., generate, table = "<NN>_<MICRO>_TB<NN>_<NOME>")]`, genera la tabella; tabella e form della finestra scrivono da soli. |
| 6.6.4 | Il micro trova il suo database | Il micro stesso trova il file del suo macro (`50_SQLI\DATI\<NN>_<MACRO>.sqlite`, risalendo dalla cartella del programma fino a quella che contiene `50_SQLI`), lo apre, allinea la tabella (`sync` di SeaORM: crea tabelle e colonne nuove, non cancella) e passa la connessione a `egui_custom`. Esempio: `04_CASA\04_TARI\src\database.rs`. |
| 6.6.5 | Righe eliminate | nel cestino della libreria (colonne `deleted_at`, `deleted_by`), recuperabili (regola d'oro 7). Senza database remoto: `no_sync`. |
| 6.6.6 | Cartella DATI | `50_SQLI\DATI` e i file `*.sqlite` entrano nella repository privata `RUST_50_SQLI`; restano fuori solo i temporanei `*.sqlite-journal`, `-wal`, `-shm` (`50_SQLI\.gitignore`). |
| 6.6.7 | Superato per i micro con interfaccia | il passaggio dal trait `base_db` e il crate del livello 50 con `rusqlite`; restano per gli strumenti senza interfaccia (per esempio la sincronizzazione Access → SQLite), da decidere quando si costruiscono. |

### 6.7 Sincronizzazione Access → SQLite (decisione dell'utente, 2026-12-13)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 6.7.1 | Dove si avvia | navigatore `K` 7 (chiede il codice del micro; vuoto = ricognizione) o `BAT\AGGIORNA_ACCESS_SQLITE.ps1 -Micro <COD>`; il programma generale, SERVIZI > **AGGIORNA ACCESS → SQLITE**, fa la ricognizione di tutti i micro. **Costruita il 2026-12-19, primo micro `05_ANAG`.** |
| 6.7.2 | Quali tabelle (2026-12-19) | il file `SQLITE_COPIA.csv` nella cartella del micro, colonne `TabellaSQLite;Origine;TabellaAccess` (origine = percorso del `.mdb`/`.accdb` relativo alla radice). Un micro senza il file non si copia (la ricognizione lo dice DA PREPARARE). Il nome SQLite segue la regola 6.4 e deve cominciare con `<NN>_<MICRO>_`: un micro scrive solo le sue tabelle. Esempio: `05_COND\05_ANAG\SQLITE_COPIA.csv`, che per ora legge da `05_REGI_DATI.accdb` (le tabelle di ANAG non sono ancora divise tra i proprietari, `05_COND\PROGETTO_COND.md`, 5.3). |
| 6.7.3 | Come (2026-12-19) | lo script `.ps1` legge con DAO in sola lettura e passa i dati a `BAT\AGGIORNA_ACCESS_SQLITE.py` (modulo `sqlite3` di Python), che scrive tutto in **una sola transazione**: crea la tabella con i campi e la chiave primaria di Access, aggiunge le colonne nuove (non ne toglie), aggiunge `ATTIVO` se Access non ce l'ha. I campi binari (OLE, allegati) non si copiano (avviso nel log); le date diventano testo ISO, i Sì/No 1 e 0. |
| 6.7.4 | Script .ps1 | Uno script `.ps1` dedicato, lanciato **per un micro** da una voce del navigatore, porta nel database del suo macro **solo i record nuovi e quelli modificati** delle tabelle del micro. |
| 6.7.5 | Lettura di Access | Legge i database Access nelle cartelle `MDB` del macro con DAO (mai l'originale sparso in `C:\CASA`); quali tabelle appartengono al micro lo dice il suo `SQLITE_COPIA.csv` (la tabella `TABELLE` del catalogo è ancora vuota). |
| 6.7.6 | Chiave univoca | **Ogni tabella Access ha una chiave univoca** (confermato dall'utente): un record si riconosce dalla chiave; nuovo → si inserisce, diverso → si aggiorna. |
| 6.7.7 | Record cancellati | **Un record cancellato in Access non si cancella in SQLite:** si segna `ATTIVO = 0` (regola 7: nulla si cancella); se ricompare in Access torna attivo. |
| 6.7.8 | Alla fine controlla | Alla fine controlla, tabella per tabella, che ogni record di Access sia in SQLite con gli stessi valori e che gli altri abbiano `ATTIVO = 0`; se qualcosa non torna annulla la transazione e non salva niente. Log in `LOG\SQLITE\` e riga `ESITO`. **Prima** si chiudono il programma generale e le finestre Rust che usano il database. |
| 6.7.9 | Finché Access è proprietario | Funziona solo finché Access è il proprietario: dopo il passaggio di proprietario la voce rifiuta di sincronizzare quel micro (**non ancora costruito**: manca il segno del passaggio, regola 6.8). |

### 6.8 Da decidere

| N. | Parola chiave | Descrizione |
|---|---|---|
| 6.8.1 | Libreria per strumenti | Libreria Rust per gli strumenti senza interfaccia (i micro usano SeaORM, regola 6.6); dove si segna il passaggio di proprietario di un micro (proposta: colonna `Stato` del catalogo o campo apposito); nome finale del livello 50. |

## 7 LIB: librerie di servizio (`96_LIB`)

Stato: **spiegazione provvisoria** (2026-12-12), da confermare.

### 7.1 A cosa serve

| N. | Parola chiave | Descrizione |
|---|---|---|
| 7.1.1 | Cosa contiene 96_LIB | `96_LIB` contiene i **crate di libreria di servizio**: quelli che avvolgono (wrapper) una **libreria esterna o una DLL** e la rendono usabile dal resto del progetto con un'interfaccia Rust semplice, con errori `base_err` e log `base_log`. Origine: la cartella `07_DLL` e la definizione `DF14` del vecchio progetto Access (15 librerie DLL, con catalogo e help). |

### 7.2 Come si usa

| N. | Parola chiave | Descrizione |
|---|---|---|
| 7.2.1 | Quando | quando una libreria esterna serve a più progetti. Se serve a uno solo, il wrapper sta dentro quel progetto. `02_BASE` resta per il **nostro** codice comune; `96_LIB` per il codice che **parla con librerie di terzi**. |
| 7.2.2 | Un crate per libreria | micro `96_XXXX` (3 o 4 caratteri, nel catalogo), crate `lib_xxxx`, per esempio `96_LIB\96_SQLI` -> `lib_sqli`. Si crea con `BAT\NUOVO_MICRO.ps1 -Codice SQLI -Livello 96 -Padre LIB -Nome "..."`. |
| 7.2.3 | Dipendenze | un crate `lib_*` dipende solo dalla libreria esterna e da `02_BASE` (`base_err`, `base_log`). **Non dipende mai da un progetto** (04-09). I progetti e `02_BASE` lo usano come dipendenza del workspace; si aggiunge al programma generale (`99_PROG`) solo se il progetto scelto dal cliente lo richiede. |
| 7.2.4 | Cosa contiene un crate | il wrapper, i test che lo provano, e nel `README_<COD>.MD` del micro: nome e versione della libreria esterna, dove si trova la DLL, licenza. |
| 7.2.5 | Niente copie di codice di terzi | si usa la dipendenza (Cargo) o si indica dove sta la DLL; non si incolla il codice altrui. |

### 7.3 Perché 96

| N. | Parola chiave | Descrizione |
|---|---|---|
| 7.3.1 | Crate di servizio 96-99 | I livelli **96-99 sono crate di servizio**, con una loro logica, e stanno in fondo: `96_LIB` librerie, `97_REGOLE` regole, `98_TARGET` build, `99_PROG` consegna. I livelli 10-95 restano liberi per altri progetti. |

### 7.4 Librerie esterne in sola lettura: `egui_custom` (regola dell'utente, 2026-12-13; riscritta il 2026-12-19)

| N. | Parola chiave | Descrizione |
|---|---|---|
| 7.4.1 | Cartella | `C:\CASA\RUST_GIACOMO\egui_custom\`. Tre punti, decisi dall'utente il 2026-12-19 (`CLAUDE.md`, regola d'oro 14): |
| 7.4.2 | Si possono prendere esempi dalla libreria | Si leggono il suo codice, gli esempi (`examples\`) e la documentazione (`docs\`) per capire come usare un componente; il codice dell'app si scrive nei crate di `RUST_PROJECT` (`lib_egui`, i micro, il programma generale), che usano la libreria come dipendenza Cargo (`path`). Niente copie di file della libreria dentro l'albero del progetto (regola d'oro 4). |
| 7.4.3 | Vietato modificare | **Non si possono fare modifiche. È VIETATO MODIFICARE E FARE PUSH.** Vietato qualsiasi comando che scrive nella libreria: modifiche a mano o con script, `cargo fmt --all` (con `--all` cargo riformatta anche le dipendenze per percorso: il 2026-12-13 ha riformattato 470 file della libreria, riportati com'erano il 2026-12-19, patch in `SALVATAGGI\EGUI_CUSTOM_Backup`), `cargo fix`, `clippy --fix`, commit, push, branch, issue. Il collaudo usa `cargo fmt --check`, **senza `--all`**. Le regole del `CLAUDE.md` della libreria (issue, branch, `close-branch.sh`) valgono per chi la sviluppa, non per il lavoro in `RUST_PROJECT`. |
| 7.4.4 | Gli aggiornamenti si prendono solo con il pull | (`git pull --ff-only`). Lo fa il navigatore da solo, al primo avvio di ogni giorno e in ogni luogo: giorno dell'ultimo pull riuscito in `LOG\EGUI_CUSTOM_PULL.txt`, esito nel log del navigatore (`PULL_EGUI_CUSTOM`). Se la libreria ha file modificati il pull non parte e compare l'avviso in rosso: si riportano com'erano, non si salvano. |
| 7.4.5 | Dopo un pull | si confronta l'ultimo commit letto (scritto in `96_LIB\EGUI_CUSTOM.md`) con quello nuovo (`git -C <cartella> log --oneline <vecchio>..HEAD` e le pagine `docs\` cambiate), si aggiorna la scheda `EGUI_CUSTOM.md` (commit letto, componenti nuovi o cambiati), si fa il collaudo e si rigenera la mappa. |
| 7.4.6 | App che non compila | **Se dopo il pull l'app non compila, si corregge l'app, mai la libreria**: per esempio il 2026-12-19 `eframe` è passato da 0.37 a 0.38 nei `Cargo.toml` di `04_TARI` e `96_LIB\96_EGUI`, come la nuova `egui_custom`. Se serve davvero un cambiamento nella libreria lo si chiede all'utente, che la sviluppa a parte. |
| 7.4.7 | Fuori dalle repository | Non entra in nessuna repository `RUST_...`. |
