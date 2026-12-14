# PROGETTO RUST

Si trova in: `C:\CASA\RUST_PROJECT\`

Piano completo e decisioni: [`PIANO_PROGETTO_RUST.md`](PIANO_PROGETTO_RUST.md). Regole per Claude: `CLAUDE.md`. Da dove ripartire: `TODO.md`. Cosa è stato fatto: `DONE.md`.

## MODELLI CLAUDE
IN ORDINE FORZA
1.  Fable 5.2              For your toughest challenges        = NON USABILE COSTA DI PIU
2.  Opus 5.5               For complex work and everyday tasks = 
3.  Sonnet 5.5 √           Most efficient for simpler tasks
4.  Haiku 5.5              Fastest for quick answers
5.  Default (recommended)  Opus 5.5 · For complex work and everyday tasks


## FINALITA

Il progetto Rust gestisce più progetti e microprogetti ed è impostato con la regola **TOP DOWN**: livelli identificati da cartelle numerate, ognuna contiene il **crate generale** del progetto.

- Ogni cartella di livello è un progetto Rust con un codice a 2 cifre (`04_CASA`, `05_COND`, ...): è il **crate madre**.
- Sotto il crate madre ci sono i **microprogetti** (crate secondari), identificati da **4 caratteri** (`AUTO`, `ASSI`, ...). Possono essere annidati: `04_CASA\04_AUTO\04_ASSI`.
- Il livello (`04`) e il codice del micro (`AUTO`) entrano nel nome di **tutte le tabelle e gli oggetti di servizio Access** (`P04_AUTO_TB01_ARCHIVIO`): in Access possono esserci più link e oggetti di servizio, e il nome deve dire sempre a quale progetto e micro appartengono, così si estraggono con un filtro.
- Il codice è unico **dentro il progetto**: `DF01` esiste in `05_COND` e in `08_LOTT` senza conflitto, perché cambia il livello (`P05_DF01_...`, `P08_DF01_...`).

### I tre file di ogni livello (a favore di Claude)

| File | A cosa serve |
|---|---|
| `CLAUDE.md` | le regole: nel livello più alto quelle generali, negli altri solo ciò che cambia |
| `TODO.md` | le attività in sospeso: dove Claude deve ripartire, sempre aggiornato |
| `DONE.md` | le attività portate a termine |

In ogni micro, oltre ai tre file, ci sono `README_<COD>.MD` (per esempio `README_AUTO.MD`) e `Project_<COD>.sublime-project`. Esempio:

```
C:\CASA\RUST_PROJECT\04_CASA\04_AUTO\
    CLAUDE.md  TODO.md  DONE.md  README_AUTO.MD  Project_AUTO.sublime-project
```

Questi file servono per gestire le particolarità di ogni microprogetto e per migliorare il crate generale.

### Consegna al cliente: il MASTER

Il master finale sta a livello **99** (`99_MASTER`, ultimo risultato). Un solo crate `master` che attiva i progetti scelti:

- cliente che vuole tutto: compilo il master con tutti i crate (`04`, `05`, ...);
- cliente che vuole solo i lavori pubblici e le presenze: compilo un master con solo i crate `06` e `07` (lavori pubblici e presenze) e le loro librerie di sviluppo (`02_BASE`).

## LIVELLI (TOP DOWN)

| Cartella | Contenuto |
|---|---|
| `01_MASTER_PLAN` | master plan HTML navigabile (regole, TODO, DONE, menu, catalogo), generato dai `.md` e dal catalogo: la vista dall'alto |
| `02_BASE` | librerie comuni e definizioni condivise tra più progetti |
| `03_CODICI` | catalogo dei codici (progetti, micro, tabelle): `CODICI.csv` e schema |
| `04_CASA` ... `09_ALTR` | i progetti, un crate madre ciascuno |
| `10`-`95` | liberi per altri progetti |
| `96_LIB` | librerie di servizio: wrapper di librerie esterne e DLL (a cosa serve e come si usa: `96_LIB\CLAUDE.md`) |
| `97_REGOLE` | regole in dettaglio (nomi, dipendenze, Rust, Access, processo) |
| `98_TARGET` | build di Cargo (non va su git); serve solo se utile |
| `99_MASTER` | master finale di consegna |

Cartelle libere (senza numero: servizi del progetto principale, non livelli):

| Cartella | Contenuto |
|---|---|
| `SALVATAGGI` | salvataggio delle cartelle (crate) con data progressiva, non su git |
| `BAT` | bat e script di servizio al progetto principale (salvataggio locale, navigatore, profili, master plan) |
| `LOG` | log dei bat del progetto principale (non vanno su git) |
| `ACCESS` | superata: il database Access di ogni micro sta nella sua cartella `MDB` (non su git, salvataggi separati) |

Salvataggi per crate: `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` (senza parametri mostra un menu; anche dal navigatore) salva un crate o un micro alla volta in `SALVATAGGI\<crate>_Backup\<crate>_Backup_<AAAA_MM_GG>\` (esempio `SALVATAGGI\02_BASE_Backup\02_BASE_Backup_2026_12_12\`). Scelte speciali: `RADICE` (file liberi della cartella madre, `.git`, `.cargo`, `BAT`), `TUTTO` (un solo archivio), `A` (tutti i crate uno per uno più la radice). `98_TARGET`, `SALVATAGGI` e `LOG` non si salvano. Dove vanno i file liberi (salvataggio e GitHub): `97_REGOLE\PROCESSO.md`, sezione Salvataggi locali.

Flusso: dai livelli 01-03 (master plan, base, codici: documentazione e fondamenta) ai progetti 04-09, fino al 99 (consegna). Le dipendenze vanno sempre **dall'alto verso il basso**: un progetto usa `02_BASE`, mai un altro progetto. Se qualcosa serve a due progetti, sale in `02_BASE`.

## MASTER PLAN (`01_MASTER_PLAN`)

Il master plan è la vista dall'alto di tutto il progetto. Si genera con `python 01_MASTER_PLAN\genera_master_plan.py` (o voce `T` del navigatore), **non si scrive a mano e non va su git**.

- **Master plan generale:** `01_MASTER_PLAN\MASTER_PLAN.html`, **un solo file HTML** autonomo (senza server) che racchiude i master plan di tutti i progetti.
- **Micro master plan:** uno per ogni progetto di primo livello, dentro la sua cartella: `04_CASA\MASTER_PLAN_04_CASA.html`, `06_LLPP\MASTER_PLAN_06_LLPP.html`, ... Contiene solo i menu di quel progetto e dei suoi micro.
- **Menu a sinistra (albero collassabile):** `01_MASTER_PLAN`, `02_BASE`, `03_CODICI`, `04_CASA` ... `09_ALTR`, `96_LIB`, `97_REGOLE`, `99_MASTER` e, **come ultima voce, SERVIZI**. Non sono navigabili e non compaiono: `BAT`, `LOG`, `SALVATAGGI`, `AA_ARCHIVIO_ACCESS`, `98_TARGET`.
- **SERVIZI:** `TODO` (attività e idee da finire), `DONE`, `CLAUDE` (regole di programmazione + **tabella dei menu** navigabile), `README_RUST_PROJECT` (il README generale), `PIANO`, `INDICE TODO`, `INDICE DONE`, `CATALOGO CODICI`, `RIFERIMENTI`. Il **README personale non entra mai** nel master plan.
- **Casella combinata in alto a sinistra:** si scrive una parte di parola (`01`, `regole`, `assic`, `auto assic`) e si sceglie dall'elenco (frecce e Invio, oppure clic; il pulsante ▾ mostra i menu generali). L'albero si apre sul menu scelto e lo lascia selezionato e visibile.
- **Tabella di riferimento (`SERVIZI > RIFERIMENTI`):** ogni menu, sottomenu e scheda con le sue parole chiave, ricavate dal disco; le parole scelte a mano (sinonimi: `regole`, `salvataggio`, `navigatore`...) sono in `01_MASTER_PLAN\parole_chiave.csv`. La parola `claude` porta per prima a `SERVIZI > CLAUDE`, poi alle schede `CLAUDE` dei singoli progetti.
- **Ogni crate ha la sua pagina:** link diretto `MASTER_PLAN.html#04_CASA/04_AUTO` (scheda), `...@TODO`, `...@DONE`, `...@CLAUDE`, `...@CODICI`. Il link sta nel raccordo `CODICI_<COD>.MD` e nel `CLAUDE.md` di ogni micro; nel navigatore la voce `M` apre la pagina della cartella in cui ci si trova.
- **Pagine di ogni livello e micro (schede):** catalogo, `CLAUDE`, `TODO`, `DONE`, `README` (se c'è), `CODICI`; `97_REGOLE`: una scheda per regola. Pulsante Stampa; stessi colori delle schede di Windows Terminal.
- Il modello della pagina è `01_MASTER_PLAN\master_plan_modello.html` (in git); i file generati no.

## ALBERO DELLE CARTELLE

`[file standard]` = la cartella ha `Cargo.toml`, `src\`, `CLAUDE.md`, `TODO.md`, `DONE.md`, `Project_<COD>.sublime-project` e il raccordo `CODICI_<COD>.MD` (dal modello `02_BASE\TEMPLATE_MICRO`). Stato reale del disco (fuori elenco: `target`, `.git` e il contenuto dei log e degli archivi). Per le cartelle già previste ma non ancora create, vedi il catalogo qui sotto.

```
RUST_PROJECT\
├─ 01_MASTER_PLAN\                            master plan HTML generato
│  ├─ genera_master_plan.py                   generatore del master plan (Python)
│  ├─ MASTER_PLAN.html                        master plan generato (fuori da git)
│  ├─ master_plan_modello.html                modello della pagina (in git)
│  └─ parole_chiave.csv                       parole chiave scelte a mano per la ricerca
├─ 02_BASE\                                   librerie comuni
│  ├─ base_err\                               errore comune (fatto)
│  │  ├─ src\                                 codice e test
│  │  └─ Cargo.toml                           workspace
│  ├─ TEMPLATE_MICRO\                         modello dei micro (usato da BAT\NUOVO_MICRO.ps1)
│  └─ CODICI_BASE.MD                          raccordo generato dal catalogo
├─ 03_CODICI\                                 catalogo dei codici
│  ├─ 03_CODICI.mdb                           catalogo di lavoro (fuori da git)
│  ├─ CODICI.csv                              catalogo (fonte in git)
│  └─ CODICI_SCHEMA.md                        schema del catalogo
├─ 04_CASA\                                   spese di casa [file standard]
│  ├─ 04_AUTO\                                spese automobili [file standard]
│  │  ├─ 04_ASSI\                             assicurazioni auto [file standard]
│  │  ├─ 04_BOLL\                             bolli auto [file standard]
│  │  └─ 04_LIBR\                             libretti auto [file standard]
│  ├─ 04_IMU\                                 IMU (codice deciso il 2026-12-13) [file standard]
│  ├─ 04_SPES\                                spese generali (codice da confermare) [file standard]
│  └─ 04_TARI\                                TARI [file standard]
├─ 05_COND\                                   condominio multigestione [file standard]
├─ 06_LLPP\                                   lavori pubblici [file standard]
│  ├─ 06_MANU\                                manutenzione (da costruire) [file standard]
│  └─ 06_PATR\                                patrimonio (da costruire) [file standard]
├─ 07_PRES\                                   presenze in ufficio [file standard]
├─ 08_LOTT\                                   lotto [file standard]
├─ 09_ALTR\                                   altri progetti [file standard]
├─ 20_UTIL\                     (ex 20_LOG, contenuto da definire)
├─ 96_LIB\                                    librerie di servizio
│  ├─ src\                                    codice e test
│  ├─ Cargo.toml                              workspace
│  ├─ CLAUDE.md                               regole per Claude (indice)
│  ├─ DONE.md                                 cosa è fatto
│  └─ TODO.md                                 da dove ripartire
├─ 97_REGOLE\                                 regole in dettaglio
│  ├─ ACCESS.md                               oggetti Access
│  ├─ DIPENDENZE.md                           dipendenze (R1-R9)
│  ├─ NOMI.md                                 nomi e codici
│  ├─ PROCESSO.md                             git, salvataggi, log, navigatore, consegna
│  └─ RUST.md                                 codice Rust
├─ 98_TARGET\                                 build di Cargo (fuori da git)
├─ 99_MASTER\                                 master finale di consegna
├─ AA_ARCHIVIO_ACCESS\
│  ├─ 08_BAT_ACCESS\
│  └─ MSYS_ACCESS_2026-12-12\
├─ ACCESS\                                    superata: i database stanno in <micro>\MDB\
├─ BAT\                                       bat e script di servizio (fuori livello)
│  ├─ AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1    crea i profili di Windows Terminal dal disco
│  ├─ CREA_CATALOGO_MDB.ps1                   crea 03_CODICI.mdb dal csv e lo verifica
│  ├─ GENERA_RACCORDI.ps1                     controlla il catalogo e genera i CODICI_<COD>.MD
│  ├─ NAVIGATORE.ps1                          motore del navigatore a frecce (titolo, percorso, ESC su, 0 generale)
│  ├─ RIORDINA_APPUNTI.ps1                    rinumera le IDEE di README_APPUNTI_PERSONALI.md (navigatore, menu T)
│  ├─ NUOVO_MICRO.ps1                         crea o completa un micro dal modello e lo registra nel catalogo
│  └─ SALVATAGGIO_LOCALE_7ZIP.BAT             salvataggio locale incrementale
├─ LOG\                                       log (fuori livello, fuori da git)
├─ SALVATAGGI\                                salvataggi per crate (fuori livello, fuori da git)
├─ README_RUST_PROJECT.MD                     questo file
├─ README_APPUNTI_PERSONALI.md                quaderno personale (non è fonte)
├─ CLAUDE.md                                  regole per Claude (indice)
├─ TODO.md                                    da dove ripartire
├─ DONE.md                                    cosa è fatto
├─ PIANO_PROGETTO_RUST.md                     piano e decisioni
├─ NAVIGATORE_RUST.bat                        avvia il navigatore (unico ingresso)
├─ AVVIA_CLAUDE_RUST_PROJECT.bat              apre la scheda Claude col profilo del livello
├─ Cargo.toml                                 workspace
└─ Cargo.lock                                 versioni bloccate
```

Nella radice ci sono anche i file del vecchio progetto Access (`MSYS_COMANDI.txt`, `A___A.txt`, `Z___Z.txt`, il progetto Sublime): non funzionano qui e non sono nell'albero. In `BAT` restano anche i modelli Access da cui deriva il salvataggio locale (`ZIP_7ZIP_...`, `Zip_N70_*`).

## PROGETTI E MICROPROGETTI (catalogo)

```
02_BASE        librerie e definizioni comuni

04_CASA        LA GESTIONE DELLE SPESE DI CASA
├─ 04_AUTO       gestione spese automobili
│  ├─ 04_ASSI      assicurazioni auto
│  ├─ 04_BOLL      bolli auto
│  └─ 04_LIBR      libretti auto
├─ 04_IMU        gestione spese IMU                       (codice deciso il 2026-12-13)
├─ 04_SPES       spese generali: enel, gas, acqua, condominio   (codice da confermare)
└─ 04_TARI       gestione spese TARI

05_COND        CONDOMINIO MULTIGESTIONE                   (era CDM, da confermare)
├─ 05_ANAG       anagrafica
├─ 05_BILA       bilancio                                 (codice da confermare)
├─ 05_MILL       millesimi
└─ 05_DF01       definizione: codici dei condomini gestiti

06_LLPP        LAVORI PUBBLICI, GESTIONE INTEGRATA (oggi solo il servizio LLPP)
├─ 06_MANU       servizio manutenzione (da costruire)
└─ 06_PATR       servizio patrimonio (da costruire)

07_PRES        LE PRESENZE IN UFFICIO

08_LOTT        LOTTO, programma di gioco al lotto         (era LTT, da confermare)

09_ALTR        ALTRI PROGETTI
```

La fonte di questo elenco è `03_CODICI\CODICI.csv`: se cambia, si cambia prima lì.

## REGOLA DEI NOMI (in breve)

| Oggetto | Schema | Esempio |
|---|---|---|
| Cartella | `NN_CODICE` (il `NN` del progetto si ripete in ogni micro) | `04_CASA\04_AUTO\04_ASSI` |
| Crate | `progetto_micro[_sotto]` | `casa_auto_assi` |
| Tabella Access | `P<NN>_<MICRO>_TB<NN>_<NOME>` | `P04_AUTO_TB01_ARCHIVIO` |
| Query di servizio | `P<NN>_<MICRO>_TB<NN>_<TIPO>_<NN>_<NOME>` | `P04_AUTO_TB01_QrySlc_01_ELENCO` |

Filtri: `P04_*` tutto CASA, `P04_AUTO_*` solo AUTO, `P04_ASSI_*` solo le assicurazioni, `*_TB01_*` tutto ciò che deriva da una tabella 1. Massimo 64 caratteri (limite Access). Dettagli e tipi ammessi: piano, sezione 4.

## FLUSSO DI LAVORO

1. Si legge `TODO.md` e si riparte da lì.
2. Si lavora a **casa** (sviluppo); in **ufficio** solo uso e pull.
3. Salvataggio locale: `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` (in `SALVATAGGI`, log in `LOG`). Si lancia anche dal navigatore: `NAVIGATORE_RUST.bat`.
4. Commit e push su git solo su richiesta e con conferma.
5. Si aggiornano `TODO.md` e `DONE.md` a ogni passo completato.
