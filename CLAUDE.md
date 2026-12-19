# RUST_PROJECT - regole per Claude (CLAUDE.md)

Progetto Rust a livelli, top-down, con microprogetti annidati e database Access di servizio. Le regole di programmazione sono in **un solo file, `97_REGOLE\REGOLE.md`**: in testa la tabella con il numero unico di ogni regola (`k.m`, per esempio 2.1); si legge **solo la regola che riguarda la modifica** da fare. Motivazioni e storia: `PIANO_PROGETTO_RUST.md`. Descrizione del progetto: `README_RUST_PROJECT.MD`. Le regole Access/MSYS originali sono archiviate in `AA_ARCHIVIO_ACCESS\MSYS_ACCESS_2026-12-12\`.

## Principi (dichiarati dall'utente, 2026-12-13; aggiornati il 2026-12-18)
I principi da applicare sono **efficienza, efficacia e semplicità** (utente, 2026-12-18). Ogni proposta e ogni modifica si misura su questi cinque punti; se una richiesta va contro uno di essi, si dice.
1. **Efficienza, efficacia, semplicità:** ottenere il risultato (efficace) con il minimo di passi, file e tempo (efficiente), con strutture e procedure semplici: niente strutture, passi o file in più del necessario.
2. **Codice di sviluppo condiviso:** si usa come dipendenza del workspace (`02_BASE`), mai copiato (regole d'oro 2 e 4).
3. **Navigatore al centro** del controllo e dell'avvio di tutti i progetti: ogni attività ha una sua voce, in un solo posto (`97_REGOLE\REGOLE.md`, capitolo 1 NAVIGATORE).
4. **Regole di programmazione in un solo file** (utente, 2026-12-18): `97_REGOLE\REGOLE.md`, sintetizzate in una tabella con **indice numerico** (regola `k.m`, unica e facile da trovare), riportata nella mappa generale (SERVIZI > REGOLE, doppio clic = dettaglio). Qui solo l'indice, le regole d'oro e, per decisione dell'utente (2026-12-18), le **Regole dei microprogetti**; altrove solo un rimando con il numero della regola (regola d'oro 6). I file generati non contano come doppioni.
5. **TODO e DONE** come unica traccia, cosa resta da fare e cronistoria di cosa è fatto: i **master** `TODO.md` e `DONE.md` della radice e, per ogni sottoprogetto, `TODO_<NN>_<COD>.md` e `DONE_<NN>_<COD>.md` (utente, 2026-12-18; sezione Un solo CLAUDE, TODO e DONE).

## Prima di tutto
1. **Leggi `TODO.md`** e riparti da lì. A ogni attività completata aggiorna `TODO.md` e `DONE.md` (con il commit, se c'è).
2. Rispondi in italiano.
3. **Questo è l'unico `CLAUDE.md`** del progetto, per Rust e per Access (decisione dell'utente, 2026-12-15): nei livelli non ce ne sono altri. Ciò che vale per un solo livello sta nel suo `README_<COD>.MD`.
4. **Finestra ATTIVITA CLAUDE (orologio) sempre attiva** (decisione dell'utente, 2026-12-17): a ogni sessione Claude controlla che sia aperta, **come shell a parte, in una finestra di Windows Terminal tutta sua** (`wt -w ATTIVITA`): mai un pannello diviso dentro la finestra di Claude, e Claude non ne apre (un pannello fermato resta a video come "processo terminato" e si chiude solo a mano, con Ctrl+D), e che mostri le attività in corso, dalla più recente alla precedente; se manca la apre (menu `G`, voce 5, o `BAT\ATTIVITA_CLAUDE.ps1 -Apri`), se è vuota ripristina gli hook (`97_REGOLE\REGOLE.md`, capitolo 2 PROCESSO, Finestra ATTIVITA CLAUDE).
5. **Ordine di lettura per sapere com'è o cosa è stato fatto** (deciso il 2026-12-14), per esempio "hai fatto la modifica X?": questo file (tabella **Indice per argomento**) → la regola dell'argomento in `97_REGOLE\REGOLE.md` (dal numero della tabella) → `DONE.md` alla sezione dell'argomento → `TODO.md` alla sezione dell'argomento → solo alla fine il codice, con una ricerca mirata e non leggendolo tutto. Prima di confermare "è fatto", una ricerca mirata nel codice controlla che la documentazione corrisponda.

## Nomi certi: MAPPA (`.html`) e PROGRAMMA (`.exe`)
**MAPPA** = file **`.html`** (`MAPPA_GENERALE.html`, `MAPPA_<NN_COD>.html`); **PROGRAMMA** = file Rust **`.exe`** (`programma_generale.exe`, `programma_<nn>_<cod>.exe`). "Master" non si usa più: cartelle `01_MAPPE` e `99_PROG`, micro di regia `<NN>_REGI` (es. `05_REGI`). Regola completa: `97_REGOLE\REGOLE.md`, regola 4.6. Elenchi, chiavi di ricerca fisse (sinonimi: ognuna apre la stessa tabella): **`apri elenco .html`**, `apri file .html`, `apri elenco file .html` = le mappe; **`apri elenco rust.exe`**, `apri file rust.exe`, `apri elenco file rust.exe` = i programmi (tutte in `ELENCO_MAPPE_E_PROGRAMMI.md`); **`apri elenco repository`**, `apri file .git`, `apri elenco file .git` = `REPOSITORY_GITHUB.md`. **`apri regole`**, `apri tabella regole`, `apri elenco regole` (o `apri regola` senza numero) = Claude mostra la tabella numerata in testa a `97_REGOLE\REGOLE.md` (tutte le regole, una riga ciascuna); **`apri regola <numero>`** (es. `apri regola 4.6`, o un punto: `apri regola 4.6.8`) = Claude mostra quella regola (ogni regola è una tabella N. \| Parola chiave \| Descrizione) di `97_REGOLE\REGOLE.md` (la riga della tabella e la sezione intera); **`apri regola nomi`** = regola 4.6; **`apri nomi certi`** = la pagina NOMI CERTI (i tre elenchi `.html`, `.exe`, `.git`; nella mappa generale SERVIZI > NOMI CERTI, con in fondo la griglia di tutti i sinonimi: chiave `sinonimi`).

## Struttura (livelli)
| Livello | Contenuto |
|---|---|
| `01_MAPPE`, `02_BASE`, `03_CODICI` | mappa generata, librerie comuni, catalogo dei codici |
| `04_CASA` ... `09_ALTR` | progetti (crate madre), con i micro annidati `NN_XXXX` |
| `10`-`95` | liberi per altri progetti |
| `96_LIB` | librerie di servizio: wrapper di librerie esterne e DLL (spiegazione in `97_REGOLE\REGOLE.md`, capitolo 7 LIB) |
| `97_REGOLE` | `REGOLE.md`, il solo file delle regole, con la tabella numerata (si legge solo la regola che serve) |
| `98_TARGET` | build di Cargo (solo sul PC, fuori da git; `.cargo\config.toml`) |
| `99_PROG` | PROGRAMMA GENERALE e consegna al cliente |

## Crate di servizio (livelli 96-99)
Gli ultimi livelli non sono progetti di casa: sono **crate di servizio** con una loro logica, in fondo alla catena.
| Livello | Crate di servizio | Logica |
|---|---|---|
| `96_LIB` | librerie | wrapper di librerie esterne e DLL: un crate `lib_<nome>` per libreria; dipende solo dalla libreria e da `02_BASE`, mai da un progetto (vedi `97_REGOLE\REGOLE.md`, capitolo 7 LIB) |
| `97_REGOLE` | regole | `REGOLE.md`: le regole di programmazione, numerate, in un solo file; non contiene codice Rust |
| `98_TARGET` | build | risultato della compilazione di Cargo; fuori da git, si rigenera con `cargo build` |
| `99_PROG` | consegna | l'ultimo risultato: il crate `programma_generale` che attiva i progetti scelti dal cliente |

Per i livelli 96-99 il nome può avere da 3 a 6 lettere. I livelli `10`-`95` restano liberi per altri progetti, con le regole di nome dei progetti `04`-`09`.

**Cartelle libere** (senza numero: servizi del progetto principale, non livelli):
| Cartella | Scopo |
|---|---|
| `SALVATAGGI` | salvataggio delle cartelle (crate) con data progressiva: `SALVATAGGI\<NOME>_Backup\<NOME>_Backup_<AAAA_MM_GG>\` (**mai su GitHub**, nemmeno vuota: 2026-12-18) |
| `BAT` | i bat e gli script di servizio al progetto principale |
| `LOG` | i log dei bat del progetto principale (su git solo vuota) |
| `ACCESS` | **tolta** (nel cestino il 2026-12-16): i progetti Access stanno nei livelli, nella cartella `MDB` del loro micro (`97_REGOLE\REGOLE.md`, capitolo 5 ACCESS) |

## Regole d'oro
1. **Identità = (livello, codice).** Codici di 3 o 4 caratteri, unici dentro il macro. I nomi di tabelle e oggetti Access sono `P<NN>_<MICRO>_TB<NN>_...` (`97_REGOLE\REGOLE.md`, capitolo 4 NOMI).
2. **Dipendenze dall'alto verso il basso**: macro → micro → sotto-micro → `02_BASE`. Un macro non usa un altro macro; ciò che serve a due sale in `02_BASE` (Regole dei microprogetti, R2).
3. **Un proprietario per oggetto.** Le copie non si modificano: si corregge nel proprietario.
4. **Il codice non si copia**: si usa come dipendenza del workspace. Il cliente riceve un master con le feature scelte (`97_REGOLE\REGOLE.md`, regola 2.6).
5. **Niente `unwrap()` / `panic!` nel codice di produzione**: `Result` con punto di chiamata (`base_err`), log da `base_log`.
6. **Una spiegazione in un solo posto**; altrove un link con una riga. Una regola si cita con il suo **numero** della tabella di `97_REGOLE\REGOLE.md` ("regola 2.1"), unico e facile da trovare (2026-12-18).
7. **Non si cancella mai** un archivio, un log o un salvataggio: si aggiunge. Il vecchio si manda nel cestino solo a mano.
8. **Casa = sviluppo, ufficio = uso**: in ufficio niente commit.
9. **Commit solo su richiesta, push solo con `SI`, mai `--force`**; prima del pull il push. Prima di modificare si legge `git status`. Vale per ogni repository (una per macro, con dentro i suoi micro): commit e push possono essere collettivi, di un macro o dei soli file di un micro (`BAT\GIT_REPOSITORY.ps1`, `97_REGOLE\REGOLE.md`, capitolo 2 PROCESSO); si compila solo l'albero completo.
10. I file generati (mappa HTML) non si modificano a mano.
11. **Commenti chiari in ogni file Rust**: `//!` in cima al modulo, `///` su ogni elemento anche privato (cosa fa e perché), `//` dentro le funzioni. Da loro nasce la DOCUMENTAZIONE CODICE RUST nella mappa (SERVIZI); clippy li controlla (`97_REGOLE\REGOLE.md`, regola 3.4 Commenti).
12. **Ogni voce del navigatore ha il suo aiuto** (2026-12-17): al massimo 30 righe, solo quando servono (dal 2026-12-17, prima 10) dentro `BAT\NAVIGATORE.ps1`, accanto alla voce, con il rimando alla regola; una voce nuova o cambiata non è finita senza (`97_REGOLE\REGOLE.md`, regola 1.1, punto 8).
13. **Mappa e finestre Rust: treeview a scomparsa + schede** (2026-12-18): menu ad albero a sinistra che si nasconde e ricompare (freccia rossa ⏴ / gialla ⏵) e, al centro, un **tab control con più pagine** da usare (schede); una mappa o una finestra nuova si progetta così (`97_REGOLE\REGOLE.md`, regola 3.8 Interfaccia). Il **mappa generale contiene i menu di tutti i livelli**, navigabili: scegliendo un livello (per esempio `05_COND`, il suo menu principale) si aprono da soli i suoi sottomenu, gli stessi del mappa del livello (2026-12-18; regola 2.8).
14. **`egui_custom` (`C:\CASA\RUST_GIACOMO\egui_custom`): ASSOLUTAMENTE VIETATO MODIFICARLO** (decisione dell'utente, 2026-12-19). Si possono **prendere esempi** dalla libreria (codice, `examples`, `docs`), ma **non si possono fare modifiche**: **vietato modificare e fare push**; gli **aggiornamenti solo con il pull** (ogni giorno, lo fa il navigatore all'avvio; `97_REGOLE\REGOLE.md`, regola 7.4). Nessuna modifica ai suoi file, nessun commit, nessun comando che li riscriva: mai `cargo fmt --all` dal workspace (con `--all` cargo riformatta anche le dipendenze per percorso, ed è così che `egui_custom` è stato riformattato il 2026-12-13), mai `cargo fix`/`clippy --fix` su di lui. Un problema della libreria si aggira nell'app (`lib_egui`, i micro, il programma generale); se serve davvero un cambiamento lì, si propone all'utente senza farlo.

## Indice per argomento
Tabella unica (decisa il 2026-12-14): per ogni argomento la regola che descrive il funzionamento di adesso e il codice principale. `DONE.md` (cosa è fatto) e `TODO.md` (cosa resta da fare) della radice hanno **una sezione per ogni argomento, con lo stesso nome**. La mappa la mostra in SERVIZI > INDICE PER ARGOMENTO, con i collegamenti alle sezioni di DONE e TODO.

| Argomento | Se devi... | Regola | Codice principale |
|---|---|---|---|
| NAVIGATORE | avviare un'attività, aggiungere uno script o una voce, sapere quali voci esistono (ingresso unico) | `97_REGOLE\REGOLE.md`, capitolo 1 NAVIGATORE, voci in `97_REGOLE\NAVIGATORE_VOCI.md` (generato) | `BAT\NAVIGATORE.ps1`, `NAVIGATORE_RUST.bat`, `BAT\LUOGO_LOG.ps1` |
| SALVATAGGI E LOG | salvare le cartelle, leggere esiti e log | `97_REGOLE\REGOLE.md`, regole 2.3 e 2.4 | `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` |
| GIT E GITHUB | commit, push, repository, ricostruzione su un altro PC (`Z`), file hash | `97_REGOLE\REGOLE.md`, regole 2.1 (Git e Ricostruzione) e 2.2 (File hash) | `BAT\GIT_REPOSITORY.ps1`, `BAT\GENERA_BAT_GIT.ps1`, `BAT\RICOSTRUISCI_DA_GITHUB.ps1`, `95_HASH\HASH_RUST.ps1` |
| MAPPA | rigenerare o cambiare la mappa HTML | `97_REGOLE\REGOLE.md`, regola 2.8 | `01_MAPPE\genera_mappe.py` |
| CODICE RUST E PROGRAMMI | scrivere o controllare codice Rust (lint, test, errori, log, commenti), il master di consegna | `97_REGOLE\REGOLE.md`, capitolo 3 RUST e regola 2.6 | `02_BASE`, `99_PROG\programma_generale` |
| LIVELLI, CODICI E DIPENDENZE | dare un nome, creare un codice, un micro, un `DFnn`; aggiungere una dipendenza o una classe base | `97_REGOLE\REGOLE.md`, capitolo 4 NOMI, `CLAUDE.md` (Regole dei microprogetti) | `03_CODICI\CODICI.csv`, `BAT\NUOVO_MICRO.ps1`, `BAT\GENERA_RACCORDI.ps1`, `BAT\CONTROLLA_LIVELLI.ps1` |
| ACCESS E SQLITE | toccare un `.mdb`, leggerne la struttura, il database SQLite dei micro | `97_REGOLE\REGOLE.md`, capitoli 5 ACCESS e 6 SQLITE | `BAT\SCANNER_MDB.ps1`, `BAT\RICOLLEGA_MDB.ps1`, `BAT\CREA_CATALOGO_MDB.ps1`, `50_SQLI` |
| INTERFACCIA | la libreria grafica `egui_custom`, i wrapper delle librerie esterne; griglia, schede e barra comuni a tutte le finestre | `97_REGOLE\REGOLE.md`, capitolo 7 LIB, `96_LIB\EGUI_CUSTOM.md`, `96_LIB\96_EGUI\README_EGUI.MD` | `96_LIB`, `96_LIB\96_EGUI` (`lib_egui`) |
| STRUMENTI DI LAVORO | Claude, Windows Terminal, Sublime, finestra ATTIVITA CLAUDE | `97_REGOLE\REGOLE.md`, regola 2.5 | `BAT\AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1`, `BAT\ATTIVITA_CLAUDE.ps1`, `AVVIA_CLAUDE_RUST_PROJECT.bat` |
| REGOLE, PIANO E DECISIONI | capire il perché di una scelta, il piano a fasi, le decisioni aperte; trovare una regola dal numero | questo file, `97_REGOLE\REGOLE.md` (tabella numerata), `PIANO_PROGETTO_RUST.md` | - |

Un argomento nuovo si aggiunge qui e, con lo stesso nome, in `DONE.md` e `TODO.md`.

## Regole dei microprogetti
Decisione dell'utente (2026-12-18): **le regole dei microprogetti stanno qui**, nel `CLAUDE.md` della cartella madre, e valgono per tutti i micro di tutti i macro. Ci sono arrivate da due posti: le regole pratiche dalla guida del condominio (`05_COND\PROGETTO_COND.md`, sezione 4.2, che ora tiene solo gli esempi) e le regole R1-R9 con la lista di controllo da `97_REGOLE\DIPENDENZE.md` (ora solo un rimando). Motivazioni e confronto con le regole Access: `PIANO_PROGETTO_RUST.md`, sezione 2.

### R1 Una responsabilità, un proprietario
- Ogni crate ha **una sola responsabilità**. Ogni oggetto ha **un solo proprietario**: si crea e si corregge solo nel crate che lo possiede.
- Le copie non si modificano mai a mano: si corregge nel proprietario. In Rust le copie non servono: si usa una dipendenza (R3).
- Si crea un nuovo micro quando un pezzo ha una vita propria o serve a più clienti.

### R2 Dipendenze in una sola direzione
- Ordine: `macro` → `micro` → `sotto-micro` → `02_BASE`. Mai il contrario.
- Un macro **non** dipende da un altro macro. Se serve a due macro, sale in `02_BASE`.
- Un micro non dipende da un micro di un altro macro.
- Nessun giro circolare: Cargo lo rifiuta; `BAT\CONTROLLA_LIVELLI.ps1` controlla anche la regola dei livelli leggendo `cargo metadata` e il catalogo.

### R3 Dati collegati, codice usato come dipendenza
- I **dati** Access si collegano (tabelle collegate, catalogo in `03_CODICI`).
- Il **codice** non si trasferisce né si copia: si usa come dipendenza del workspace. Il trasferimento oggetti di TB30 non esiste più.
- Per il cliente si compila il master con le feature scelte (`97_REGOLE\REGOLE.md`, regola 2.6 Consegna).

### R4 Crate di base (`02_BASE`) e di libreria (`96_LIB`)
- `96_LIB` contiene i wrapper di librerie esterne e DLL (`lib_<nome>`): dipendono solo dalla libreria esterna e da `02_BASE`, mai da un progetto. Spiegazione in `97_REGOLE\REGOLE.md`, capitolo 7 LIB.

- `base_err` non dipende da niente; `base_log` dipende solo da `base_err`; gli altri `base_*` solo da `base_err` e `base_log`.
- Tutti i log passano da `base_log` e finiscono in `<cartella del programma>\Logs\`.
- Le funzioni non bloccano il programma: restituiscono `Result<_, Errore>` con motivo e **punto di chiamata** (per esempio `"casa_auto::bolli::calcola #03.02#"`), che va nel log. Niente `panic!` né `unwrap()` fuori dai test (lint `clippy::unwrap_used`).
- I messaggi a video passano da un'opzione esplicita (`MostraAvvisi`), mai da un `println!` nascosto in una libreria.
- Solo percorsi **relativi** alla cartella del programma, mai percorsi di altri progetti scritti nel codice.
- Ogni crate ha la versione nel suo `Cargo.toml`; i crate che dipendono da `base_*` la leggono da `cargo metadata`.

Crate di `02_BASE` (librerie comuni `base_<nome>`; nessun `base_*` dipende da un macro o da un micro):

| Crate | Cosa fa |
|---|---|
| `base_err` | `Errore` (motivo + punto di chiamata) e `Risultato<T>` |
| `base_log` | log su file per tipo e per giorno (da `Cls01_LOG`); i file vecchi si elencano, non si cancellano |
| `base_config` | configurazione `chiave = valore` con sezioni |
| `base_db` | trait `Database`, `con_transazione`, `ricollega_tutti`; nessun motore dentro (decisione D2) |
| `base_catalogo` | lettura e controllo di `03_CODICI\CODICI.csv` |

`02_BASE\TEMPLATE_MICRO` è il modello dei micro (non è un crate del workspace; si usa con `BAT\NUOVO_MICRO.ps1`).

### R5 Controllo prima dell'uso
Prima di usare ciò che può mancare (database di un altro micro, tabella collegata, file) il codice lo controlla. Se manca o non è pronto: avviso, operazione annullata, il log registra il punto di chiamata. Nessun errore tecnico davanti all'utente.

### R6 Documentazione
- **Un solo `CLAUDE.md`, un solo `TODO.md`, un solo `DONE.md`: quelli della radice** (decisione dell'utente, 2026-12-15: un `CLAUDE.md` in un livello Claude lo caricherebbe insieme a quello della radice). Ogni livello ha `TODO_<NN>_<COD>.md` e `DONE_<NN>_<COD>.md`, con il nome della sua cartella (`04_CASA\04_SPES\TODO_04_SPES.md`, `DONE_04_SPES.md`); ogni micro anche `README_<COD>.MD` e `CODICI_<COD>.MD`. Ciò che vale per un solo livello (scopo, librerie usate, eccezioni) sta nel suo `README_<COD>.MD`; una regola sta solo in `97_REGOLE` o, per i micro, in questa sezione. `BAT\CONTROLLA_LIVELLI.ps1` segnala un `CLAUDE.md` fuori dalla radice.
- **Una spiegazione in un solo posto**; altrove un link con una riga. Se serve a più micro sale al livello sopra; se serve a uno solo scende nel suo.
- La mappa (`01_MAPPE`) è **generata** dai sorgenti e non si modifica a mano.

### R7 Casa = sviluppo, ufficio = uso
- Modifiche a codice, oggetti e documenti: **solo a casa**. In ufficio: uso, pull, nessun commit.
- Un programma si lavora in **un solo file** portato tra casa e ufficio con git: niente copie parallele (`_UFFICIO`).
- I programmi restano leggeri: l'ufficio ha 4 GB di memoria, 2 occupati da Windows.

### R8 Servizi tra micro
- Un micro che usa il servizio di un altro **non lo copia**: lo importa come libreria dal proprietario.
- Solo se serve un processo separato (per esempio un secondo Access) si apre l'altro programma passando **un parametro solo** (il percorso del database del cliente), con **percorso relativo**, in **sola lettura**.
- Ogni servizio offerto è nel catalogo e descritto nel `README_<COD>.MD` del proprietario.

### R9 Operazioni collettive
- Le operazioni su più livelli insieme (pull, push, salvataggi, rigenerazione della mappa, collaudo) stanno in **un solo navigatore** (`97_REGOLE\REGOLE.md`, capitolo 1 NAVIGATORE).
- Nessuna operazione collettiva forza git, sovrascrive o cancella archivi: pull solo `--ff-only`, push solo con `SI`, salvataggi solo aggiuntivi.
- Un nuovo bat collettivo si aggiunge alla descrizione del navigatore **nello stesso momento**: senza descrizione non si usa.

### Regole pratiche tra i micro
1. **Scrittura solo dal proprietario:** un micro non scrive nelle tabelle di un altro micro; chiama il servizio del proprietario (per esempio `prev::riparto::calcola(..)` invece di inserire righe di riparto).
2. **Lettura attraverso il servizio del proprietario,** che legge le sue tabelle nel database del macro. Niente SQL scritto a mano sulle tabelle altrui.
3. **Chiavi tra micro:** dentro il database del macro SQLite controlla le chiavi esterne (`PRAGMA foreign_keys = ON`). Un id che viene da fuori del macro o da Access si controlla prima di usarlo (R5); se manca: avviso, operazione annullata, log.
4. **Operazioni su più micro:** le guida il micro di regia del macro (`<NN>_REGI`, per esempio `05_REGI`), chiamando in ordine i servizi dei micro proprietari dentro **una sola transazione** sul database del macro: se un passo fallisce, non resta scritto niente.
5. **Ogni micro si collauda da solo** (`cargo test -p <crate>`), con dati finti dei micro da cui dipende.
6. **Access, finché resta in uso:** stessa divisione; in ogni micro un file di dati e uno di gestione nella cartella `MDB` (`97_REGOLE\REGOLE.md`, capitolo 5 ACCESS).
7. **Servizi nel catalogo** e nel `README_<COD>.MD` del proprietario (R8).
8. **Dati e interfaccia:** un database SQLite per macro (dal 2026-12-19), `50_SQLI\DATI\<NN>_<MACRO>.sqlite`, con le tabelle di tutti i suoi micro (`97_REGOLE\REGOLE.md`, capitolo 6 SQLITE); finestre da `lib_egui` (`96_LIB\96_EGUI`), tabelle nella griglia comune implementando `DatiGriglia` (esempio `04_TARI\src\griglia.rs`); treeview a scomparsa e schede (regola d'oro 13).
9. **Guida alla costruzione** di un macro: `PROGETTO_<COD>.md` nella sua cartella, prima scheda della mappa (`97_REGOLE\REGOLE.md`, regola 2.8 Mappa).

### Lista di controllo prima di modificare un micro
1. La modifica rispetta R1-R9? Altrimenti prima si decide l'eccezione e si scrive qui.
2. Chi usa ciò che cambio? (catalogo, `cargo tree -i <crate>`)
3. Salvataggio locale recente (`BAT\SALVATAGGIO_LOCALE_7ZIP.BAT`) e `git status` letto.
4. Modifica, poi `cargo fmt`, `cargo clippy -- -D warnings`, `cargo test`.
5. Aggiorno `TODO_<NN>_<COD>.md`/`DONE_<NN>_<COD>.md` del micro, il catalogo se cambia un codice o una tabella, e il suo `README_<COD>.MD`.

## Un solo CLAUDE, TODO e DONE; nei livelli TODO_ e DONE_
Nella radice `CLAUDE.md`, `TODO.md` e `DONE.md`, uno solo ciascuno (decisione dell'utente, 2026-12-15). In ogni livello `TODO_<NN>_<COD>.md` (dove ripartire, sempre aggiornato, max 3 attività ATTIVE) e `DONE_<NN>_<COD>.md` (cosa è fatto, voci nuove in cima), con il nome della cartella: `04_CASA\04_SPES\TODO_04_SPES.md` e `DONE_04_SPES.md`; regola nella sezione Regole dei microprogetti (R6). Alla radice `TODO.md` e `DONE.md` sono **raggruppati per argomento** (tabella Indice per argomento): in DONE una sezione `## ARGOMENTO` con le voci `### titolo (data)`, le più nuove in cima; in TODO le ATTIVE con l'argomento tra parentesi quadre, poi una sezione `### ARGOMENTO` per argomento. Ogni micro ha anche `CODICI_<COD>.MD` (generato) e, quando il micro è in sviluppo, `README_<COD>.MD` (si crea con `NUOVO_MICRO.ps1 -ConReadme`). Alla radice i README sono due: `README_RUST_PROJECT.MD` (ufficiale) e `README_APPUNTI_PERSONALI.md` (personale, non è fonte). Il `TODO.md` e il `DONE.md` della radice contengono solo le attività trasversali: l'indice di tutti i livelli lo genera la mappa.

## Collaudo (prima di dichiarare finito un lavoro)
```
cargo fmt --check
cargo clippy --workspace -- -D warnings
cargo test --workspace
```
Se un controllo non è stato eseguito, si dice. Se un test fallisce, si riporta l'output.

## Stato di attuazione (da dichiarare all'utente se tocca queste parti)
Costruiti: workspace e `base_err` (F1), regole (F2), catalogo `.mdb` con controlli e raccordi (F3: `BAT\CREA_CATALOGO_MDB.ps1`, `GENERA_RACCORDI.ps1`), modello dei micro e `BAT\NUOVO_MICRO.ps1` (F4), salvataggio locale per crate (`BAT\SALVATAGGIO_LOCALE_7ZIP.BAT`), mappa (`01_MAPPE\genera_mappe.py` -> `MAPPA_GENERALE.html` generale + `MAPPA_<NN_PROGETTO>.html` per progetto, fuori da git; F4b), navigatore a frecce (`BAT\NAVIGATORE.ps1`), profili di Windows Terminal (`BAT\AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1`).
Costruiti anche: crate `base_log`, `base_config`, `base_db` (trait, senza motore), `base_catalogo` (F5); scanner Access e controllo nomi `BAT\SCANNER_MDB.ps1` (F6, non provato su un `.mdb` creato da Access).
**Avviato:** il crate `99_PROG\programma_generale` (PROGRAMMA GENERALE, primo scheletro con egui, 2026-12-13; difetti in `99_PROG\TODO_99_PROG.md`).
**Riordinato il 2026-12-17:** il livello `05_COND` in Access (database nei micro, collegamenti interni con `BAT\RICOLLEGA_MDB.ps1`, micro di regia `05_REGI` con i nomi `P05_REGI_`; `05_COND\DONE_05_COND.md`).
**Costruito il 2026-12-17:** il micro pilota F7 `04_CASA\04_TARI` (rate TARI, `egui_custom` con SQLite in `50_SQLI\DATI\04_CASA.sqlite`, il database del macro; prova a video da fare).
**Non ancora costruiti:** feature del master di consegna (F8), navigatore completo (F9). **Fatto il 2026-12-16 il push dei micro dentro i macro** (decisione D3 rivista dall'utente il 2026-12-16: **una repository per ogni macro, con dentro i suoi micro**, `RUST_<NN>_<COD>`, piu' la radice `RUST_PROJECT` e i servizi `RUST_01_MAPPE`, `RUST_03_CODICI`, `RUST_99_PROG`, `RUST_95_HASH`; i `.git` dei 9 micro sono in `SALVATAGGI\GIT_MICRO_Backup`; `97_REGOLE\REGOLE.md`, regola 2.1 Git; push solo con `SI`; strumento `BAT\GIT_REPOSITORY.ps1`). `MSYS_COMANDI.txt` nella radice e' del vecchio progetto Access e **non funziona** qui; il navigatore si avvia con `NAVIGATORE_RUST.bat`.

## Decisioni ancora aperte (piano, sezione 11)
D2 motore dati **decisa** il 2026-12-13: SQLite; **dal 2026-12-19 un database per macro** (prima uno per micro; `97_REGOLE\REGOLE.md`, capitolo 6 SQLITE). D6 interfaccia **decisa** il 2026-12-17: `egui_custom`, dipendenza diretta (`96_LIB\EGUI_CUSTOM.md`); i micro salvano con il suo backend SQLite (`97_REGOLE\REGOLE.md`, capitolo 6 SQLITE). Restano: D5 consegna eseguibile o sorgente, D7 prefisso `P`, D8 HTML versionato o no; codici da confermare: `LOTT`, `BILA`, `SPES` (`IMU` deciso il 2026-12-13, `COND` il 2026-12-17). Finché non sono decise, si segue la raccomandazione del piano e si dice che è provvisoria.
