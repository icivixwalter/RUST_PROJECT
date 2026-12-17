# RUST_PROJECT - regole per Claude (CLAUDE.md)

Progetto Rust a livelli, top-down, con microprogetti annidati e database Access di servizio. Le regole in dettaglio sono in `97_REGOLE\`: si leggono **solo quelle che riguardano la modifica** da fare. Motivazioni e storia: `PIANO_PROGETTO_RUST.md`. Descrizione del progetto: `README_RUST_PROJECT.MD`. Le regole Access/MSYS originali sono archiviate in `AA_ARCHIVIO_ACCESS\MSYS_ACCESS_2026-12-12\`.

## Principi (dichiarati dall'utente, 2026-12-13)
Ogni proposta e ogni modifica si misura su questi cinque punti; se una richiesta va contro uno di essi, si dice.
1. **Semplificare** strutture e procedure: niente strutture, passi o file in più del necessario.
2. **Codice di sviluppo condiviso:** si usa come dipendenza del workspace (`02_BASE`), mai copiato (regole d'oro 2 e 4).
3. **Navigatore al centro** del controllo e dell'avvio di tutti i progetti: ogni attività ha una sua voce, in un solo posto (`97_REGOLE\NAVIGATORE.md`).
4. **Regole e disposizioni in un solo posto:** `97_REGOLE`, con l'indice in questo file; altrove solo un rimando (regola d'oro 6). I file generati non contano come doppioni.
5. **TODO e DONE** (`TODO.md`, `DONE.md`) come unica traccia: cosa resta da fare e cronistoria di cosa è fatto.

## Prima di tutto
1. **Leggi `TODO.md`** e riparti da lì. A ogni attività completata aggiorna `TODO.md` e `DONE.md` (con il commit, se c'è).
2. Rispondi in italiano.
3. **Questo è l'unico `CLAUDE.md`** del progetto, per Rust e per Access (decisione dell'utente, 2026-12-15): nei livelli non ce ne sono altri. Ciò che vale per un solo livello sta nel suo `README_<COD>.MD`.
4. **Finestra ATTIVITA CLAUDE (orologio) sempre attiva** (decisione dell'utente, 2026-12-17): a ogni sessione Claude controlla che sia aperta, **come shell a parte, in una finestra di Windows Terminal tutta sua** (`wt -w ATTIVITA`): mai un pannello diviso dentro la finestra di Claude, e Claude non ne apre (un pannello fermato resta a video come "processo terminato" e si chiude solo a mano, con Ctrl+D), e che mostri le attività in corso, dalla più recente alla precedente; se manca la apre (menu `G`, voce 5, o `BAT\ATTIVITA_CLAUDE.ps1 -Apri`), se è vuota ripristina gli hook (`97_REGOLE\PROCESSO.md`, Finestra ATTIVITA CLAUDE).
5. **Ordine di lettura per sapere com'è o cosa è stato fatto** (deciso il 2026-12-14), per esempio "hai fatto la modifica X?": questo file (tabella **Indice per argomento**) → la regola dell'argomento in `97_REGOLE` → `DONE.md` alla sezione dell'argomento → `TODO.md` alla sezione dell'argomento → solo alla fine il codice, con una ricerca mirata e non leggendolo tutto. Prima di confermare "è fatto", una ricerca mirata nel codice controlla che la documentazione corrisponda.

## Struttura (livelli)
| Livello | Contenuto |
|---|---|
| `01_MASTER_PLAN`, `02_BASE`, `03_CODICI` | master plan generato, librerie comuni, catalogo dei codici |
| `04_CASA` ... `09_ALTR` | progetti (crate madre), con i micro annidati `NN_XXXX` |
| `10`-`95` | liberi per altri progetti |
| `96_LIB` | librerie di servizio: wrapper di librerie esterne e DLL (spiegazione in `97_REGOLE\LIB.md`) |
| `97_REGOLE` | regole in dettaglio (si leggono solo quelle che servono) |
| `98_TARGET` | build di Cargo (solo sul PC, fuori da git; `.cargo\config.toml`) |
| `99_MASTER` | master finale di consegna |

## Crate di servizio (livelli 96-99)
Gli ultimi livelli non sono progetti di casa: sono **crate di servizio** con una loro logica, in fondo alla catena.
| Livello | Crate di servizio | Logica |
|---|---|---|
| `96_LIB` | librerie | wrapper di librerie esterne e DLL: un crate `lib_<nome>` per libreria; dipende solo dalla libreria e da `02_BASE`, mai da un progetto (vedi `97_REGOLE\LIB.md`) |
| `97_REGOLE` | regole | le regole di programmazione in dettaglio; non contiene codice Rust |
| `98_TARGET` | build | risultato della compilazione di Cargo; fuori da git, si rigenera con `cargo build` |
| `99_MASTER` | consegna | l'ultimo risultato: il crate `master` che attiva i progetti scelti dal cliente |

Per i livelli 96-99 il nome può avere da 3 a 6 lettere. I livelli `10`-`95` restano liberi per altri progetti, con le regole di nome dei progetti `04`-`09`.

**Cartelle libere** (senza numero: servizi del progetto principale, non livelli):
| Cartella | Scopo |
|---|---|
| `SALVATAGGI` | salvataggio delle cartelle (crate) con data progressiva: `SALVATAGGI\<NOME>_Backup\<NOME>_Backup_<AAAA_MM_GG>\` (su git solo vuota) |
| `BAT` | i bat e gli script di servizio al progetto principale |
| `LOG` | i log dei bat del progetto principale (su git solo vuota) |
| `ACCESS` | **tolta** (nel cestino il 2026-12-16): i progetti Access stanno nei livelli, nella cartella `MDB` del loro micro (`97_REGOLE\ACCESS.md`) |

## Regole d'oro
1. **Identità = (livello, codice).** Codici di 3 o 4 caratteri, unici dentro il macro. I nomi di tabelle e oggetti Access sono `P<NN>_<MICRO>_TB<NN>_...` (`97_REGOLE\NOMI.md`).
2. **Dipendenze dall'alto verso il basso**: macro → micro → sotto-micro → `02_BASE`. Un macro non usa un altro macro; ciò che serve a due sale in `02_BASE` (`97_REGOLE\DIPENDENZE.md`, R2).
3. **Un proprietario per oggetto.** Le copie non si modificano: si corregge nel proprietario.
4. **Il codice non si copia**: si usa come dipendenza del workspace. Il cliente riceve un master con le feature scelte (`97_REGOLE\PROCESSO.md`).
5. **Niente `unwrap()` / `panic!` nel codice di produzione**: `Result` con punto di chiamata (`base_err`), log da `base_log`.
6. **Una spiegazione in un solo posto**; altrove un link con una riga.
7. **Non si cancella mai** un archivio, un log o un salvataggio: si aggiunge. Il vecchio si manda nel cestino solo a mano.
8. **Casa = sviluppo, ufficio = uso**: in ufficio niente commit.
9. **Commit solo su richiesta, push solo con `SI`, mai `--force`**; prima del pull il push. Prima di modificare si legge `git status`. Vale per ogni repository (una per macro, con dentro i suoi micro): commit e push possono essere collettivi, di un macro o dei soli file di un micro (`BAT\GIT_REPOSITORY.ps1`, `PROCESSO.md`); si compila solo l'albero completo.
10. I file generati (master plan HTML) non si modificano a mano.
11. **Commenti chiari in ogni file Rust**: `//!` in cima al modulo, `///` su ogni elemento anche privato (cosa fa e perché), `//` dentro le funzioni. Da loro nasce la DOCUMENTAZIONE CODICE RUST nel master plan (SERVIZI); clippy li controlla (`97_REGOLE\RUST.md`, sezione Commenti).
12. **Ogni voce del navigatore ha il suo aiuto** (2026-12-17): al massimo 30 righe, solo quando servono (dal 2026-12-17, prima 10) dentro `BAT\NAVIGATORE.ps1`, accanto alla voce, con il rimando alla regola; una voce nuova o cambiata non è finita senza (`97_REGOLE\NAVIGATORE.md`, regola 8).

## Indice per argomento
Tabella unica (decisa il 2026-12-14): per ogni argomento la regola che descrive il funzionamento di adesso e il codice principale. `DONE.md` (cosa è fatto) e `TODO.md` (cosa resta da fare) della radice hanno **una sezione per ogni argomento, con lo stesso nome**. Il master plan la mostra in SERVIZI > INDICE PER ARGOMENTO, con i collegamenti alle sezioni di DONE e TODO.

| Argomento | Se devi... | Regola | Codice principale |
|---|---|---|---|
| NAVIGATORE | avviare un'attività, aggiungere uno script o una voce, sapere quali voci esistono (ingresso unico) | `97_REGOLE\NAVIGATORE.md`, voci in `97_REGOLE\NAVIGATORE_VOCI.md` (generato) | `BAT\NAVIGATORE.ps1`, `NAVIGATORE_RUST.bat`, `BAT\LUOGO_LOG.ps1` |
| SALVATAGGI E LOG | salvare le cartelle, leggere esiti e log | `97_REGOLE\PROCESSO.md` (Salvataggi locali, Log) | `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` |
| GIT E GITHUB | commit, push, repository, ricostruzione su un altro PC (`Z`), file hash | `97_REGOLE\PROCESSO.md` (Git, Ricostruzione, File hash) | `BAT\GIT_REPOSITORY.ps1`, `BAT\GENERA_BAT_GIT.ps1`, `BAT\RICOSTRUISCI_DA_GITHUB.ps1`, `95_HASH\HASH_RUST.ps1` |
| MASTER PLAN | rigenerare o cambiare il master plan HTML | `97_REGOLE\PROCESSO.md` (Master plan) | `01_MASTER_PLAN\genera_master_plan.py` |
| CODICE RUST E MASTER | scrivere o controllare codice Rust (lint, test, errori, log, commenti), il master di consegna | `97_REGOLE\RUST.md`, `PROCESSO.md` (Consegna) | `02_BASE`, `99_MASTER\master` |
| LIVELLI, CODICI E DIPENDENZE | dare un nome, creare un codice, un micro, un `DFnn`; aggiungere una dipendenza o una classe base | `97_REGOLE\NOMI.md`, `97_REGOLE\DIPENDENZE.md` | `03_CODICI\CODICI.csv`, `BAT\NUOVO_MICRO.ps1`, `BAT\GENERA_RACCORDI.ps1`, `BAT\CONTROLLA_LIVELLI.ps1` |
| ACCESS E SQLITE | toccare un `.mdb`, leggerne la struttura, il database SQLite dei micro | `97_REGOLE\ACCESS.md`, `97_REGOLE\SQLITE.md` | `BAT\SCANNER_MDB.ps1`, `BAT\RICOLLEGA_MDB.ps1`, `BAT\CREA_CATALOGO_MDB.ps1`, `50_SQLI` |
| INTERFACCIA | la libreria grafica `egui_custom`, i wrapper delle librerie esterne | `97_REGOLE\LIB.md`, `96_LIB\EGUI_CUSTOM.md` | `96_LIB` |
| STRUMENTI DI LAVORO | Claude, Windows Terminal, Sublime, finestra ATTIVITA CLAUDE | `97_REGOLE\PROCESSO.md` (Schede di Windows Terminal e Claude) | `BAT\AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1`, `BAT\ATTIVITA_CLAUDE.ps1`, `AVVIA_CLAUDE_RUST_PROJECT.bat` |
| REGOLE, PIANO E DECISIONI | capire il perché di una scelta, il piano a fasi, le decisioni aperte | questo file, `PIANO_PROGETTO_RUST.md` | - |

Un argomento nuovo si aggiunge qui e, con lo stesso nome, in `DONE.md` e `TODO.md`.

## Un solo CLAUDE, TODO e DONE; nei livelli TODO_ e DONE_
Nella radice `CLAUDE.md`, `TODO.md` e `DONE.md`, uno solo ciascuno (decisione dell'utente, 2026-12-15). In ogni livello `TODO_<NN>_<COD>.md` (dove ripartire, sempre aggiornato, max 3 attività ATTIVE) e `DONE_<NN>_<COD>.md` (cosa è fatto, voci nuove in cima), con il nome della cartella: `04_CASA\04_SPES\TODO_04_SPES.md` e `DONE_04_SPES.md`; regola in `97_REGOLE\DIPENDENZE.md` (R6). Alla radice `TODO.md` e `DONE.md` sono **raggruppati per argomento** (tabella Indice per argomento): in DONE una sezione `## ARGOMENTO` con le voci `### titolo (data)`, le più nuove in cima; in TODO le ATTIVE con l'argomento tra parentesi quadre, poi una sezione `### ARGOMENTO` per argomento. Ogni micro ha anche `CODICI_<COD>.MD` (generato) e, quando il micro è in sviluppo, `README_<COD>.MD` (si crea con `NUOVO_MICRO.ps1 -ConReadme`). Alla radice i README sono due: `README_RUST_PROJECT.MD` (ufficiale) e `README_APPUNTI_PERSONALI.md` (personale, non è fonte). Il `TODO.md` e il `DONE.md` della radice contengono solo le attività trasversali: l'indice di tutti i livelli lo genera il master plan.

## Collaudo (prima di dichiarare finito un lavoro)
```
cargo fmt --all --check
cargo clippy --workspace -- -D warnings
cargo test --workspace
```
Se un controllo non è stato eseguito, si dice. Se un test fallisce, si riporta l'output.

## Stato di attuazione (da dichiarare all'utente se tocca queste parti)
Costruiti: workspace e `base_err` (F1), regole (F2), catalogo `.mdb` con controlli e raccordi (F3: `BAT\CREA_CATALOGO_MDB.ps1`, `GENERA_RACCORDI.ps1`), modello dei micro e `BAT\NUOVO_MICRO.ps1` (F4), salvataggio locale per crate (`BAT\SALVATAGGIO_LOCALE_7ZIP.BAT`), master plan (`01_MASTER_PLAN\genera_master_plan.py` -> `MASTER_PLAN.html` generale + `MASTER_PLAN_<NN_PROGETTO>.html` per progetto, fuori da git; F4b), navigatore a frecce (`BAT\NAVIGATORE.ps1`), profili di Windows Terminal (`BAT\AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1`).
Costruiti anche: crate `base_log`, `base_config`, `base_db` (trait, senza motore), `base_catalogo` (F5); scanner Access e controllo nomi `BAT\SCANNER_MDB.ps1` (F6, non provato su un `.mdb` creato da Access).
**Avviato:** il crate `99_MASTER\master` (MASTER RUST GENERALE, primo scheletro con egui, 2026-12-13; difetti in `99_MASTER\TODO_99_MASTER.md`).
**Riordinato il 2026-12-17:** il livello `05_COND` in Access (database nei micro, collegamenti interni con `BAT\RICOLLEGA_MDB.ps1`, MASTER `05_MAST` con i nomi `P05_MAST_`; `05_COND\DONE_05_COND.md`).
**Costruito il 2026-12-17:** il micro pilota F7 `04_CASA\04_TARI` (rate TARI, `egui_custom` con SQLite in `50_SQLI\DATI\04_TARI.sqlite`; prova a video da fare).
**Non ancora costruiti:** feature del master di consegna (F8), navigatore completo (F9). **Fatto il 2026-12-16 il push dei micro dentro i macro** (decisione D3 rivista dall'utente il 2026-12-16: **una repository per ogni macro, con dentro i suoi micro**, `RUST_<NN>_<COD>`, piu' la radice `RUST_PROJECT` e i servizi `RUST_01_MASTER_PLAN`, `RUST_03_CODICI`, `RUST_99_MASTER`, `RUST_95_HASH`; i `.git` dei 9 micro sono in `SALVATAGGI\GIT_MICRO_Backup`; `97_REGOLE\PROCESSO.md`, sezione Git; push solo con `SI`; strumento `BAT\GIT_REPOSITORY.ps1`). `MSYS_COMANDI.txt` nella radice e' del vecchio progetto Access e **non funziona** qui; il navigatore si avvia con `NAVIGATORE_RUST.bat`.

## Decisioni ancora aperte (piano, sezione 11)
D2 motore dati **decisa** il 2026-12-13: SQLite, un database per micro (`97_REGOLE\SQLITE.md`). D6 interfaccia **decisa** il 2026-12-17: `egui_custom`, dipendenza diretta (`96_LIB\EGUI_CUSTOM.md`); i micro salvano con il suo backend SQLite (`97_REGOLE\SQLITE.md`). Restano: D5 consegna eseguibile o sorgente, D7 prefisso `P`, D8 HTML versionato o no; codici da confermare: `COND`, `LOTT`, `BILA`, `SPES` (`IMU` deciso il 2026-12-13). Finché non sono decise, si segue la raccomandazione del piano e si dice che è provvisoria.
