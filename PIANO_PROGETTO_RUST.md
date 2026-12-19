# PIANO DI PROGETTO RUST (proposta, da approvare)

Data: 2026-12-12 (aggiornato con la regola dei nomi annidati, il catalogo codici e le idee da TB12/TB99). Stato: **proposta**. Non modifica nessun file esistente: quando approvata, sostituisce `CLAUDE.md` (oggi ancora tutto Access/MSYS) e guida `TODO.md` / `DONE.md`.

## 1. Valutazione dello stato attuale

**Cosa c'è già (da tenere)**
- Lo scheletro top-down: `04_CASA`, `02_CDM`, `06_LLPP`, `07_PRES`, `05_LTT`, `09_ALTR`, più `BAT` e `LOG`.
- L'idea giusta: ogni livello numerato è un progetto, sotto ci sono i microprogetti, ognuno con i propri `CLAUDE/TODO/DONE`.
- Le regole di processo di MSYS che funzionano a prescindere dal linguaggio: R1 (un solo proprietario), R2 (dipendenze in una sola direzione), R7 (casa = sviluppo, ufficio = uso), R9 (operazioni collettive in un solo navigatore), log in `LOG`, "non si cancella mai", push solo con `SI`, lista ATTIVE/TODO/DONE.

**Problemi trovati**
1. `CLAUDE.md` è la copia di MSYS: 893 righe, ~75 KB. Parla di `.mdb`, `PtrSafe`, `TB30`, hash, `MSYS_NUOVA`. Viene caricato a ogni sessione: è troppo pesante e per l'80% non vale per Rust.
2. `MSYS_COMANDI.txt` e il navigatore puntano a `00_PROGETTO_MASTER_PLAN\...\AGGIORNA_TUTTO.ps1`, che qui **non esiste**: il navigatore non può funzionare così com'è.
3. `.gitignore` della radice elenca file che non ci sono più (`MSYS_SELETTORE.ps1`, `NAVIGATORE_N01_PRINCIPALE.ps1`, `MSYS_RICOSTRUISCI_DA_ZERO.bat`).
4. `README_RUST_PROJECT.MD` (typo nel nome) indica ancora il percorso `c:\CASA\LINGUAGGI\PROGETTI_RUST\`, mentre il progetto è in `C:\CASA\RUST_PROJECT`.
5. `BAT` contiene bat Access (`AVVIA_CLAUDE_MSYS_ACCESS`, `git_*`, `DOS_*`) e ha un `.git` proprio; la radice `RUST_PROJECT` non è un repository.
6. Codici incoerenti con "4 lettere": `CDM` e `LTT` hanno 3 lettere, e così `IMU`, `ASS`; `SPESE` ne ha 5.
7. Lo stesso elenco ATTIVE/TODO/DONE era tenuto in **tre posti** da allineare a mano (CLAUDE.md, TODO.md, master plan). È la parte più fragile: nel nuovo schema ogni stato ha una sola fonte.

## 2. Cosa si porta da Access a Rust, cosa si butta, cosa migliora

| Regola Access | In Rust |
|---|---|
| Sez. 1 "solo 64 bit", `PtrSafe`, `LongPtr` | **Cade.** Target unico `x86_64-pc-windows-msvc`, il compilatore lo garantisce |
| Sez. 3 codice in testo, `OBJECT\`, hash manifest | **Cade.** Tutto è già testo; l'integrità la dà git + `Cargo.lock`. `05_HASH` non serve |
| Description obbligatoria su ogni oggetto | Diventa **doc comment** `///` e `description` in `Cargo.toml`; `#![warn(missing_docs)]` lo controlla |
| R1 un solo proprietario | **Resta.** Un'unica definizione in un crate; gli altri lo usano come dipendenza, mai copie |
| R2 dipendenze in una sola direzione | **Resta ed è automatica**: Cargo rifiuta i cicli. Si aggiunge la regola dei livelli (sez. 4) |
| R3 dati collegati, codice trasferito (TB30) | Il "trasferimento" sparisce: il codice si **usa come dipendenza** del workspace. Cade TB30 |
| R4 classi di base TB12 + `Cls01_LOG` | Diventano i crate di `02_BASE` (log, config, errori, db) |
| R5 controllo prima dell'uso | `Result<T, E>` obbligatorio, niente `unwrap()` fuori dai test (lint `clippy::unwrap_used`) |
| R6 documentazione | `README_<COD>.MD` per micro + `cargo doc`; niente master plan HTML generato all'inizio |
| R8 servizi tra microprogetti | Un servizio è un crate libreria nel proprietario; solo se serve un processo separato diventa un binario |
| Collaudo `M` `C` | `cargo fmt --check`, `cargo clippy -D warnings`, `cargo test`, per crate e per workspace |
| Salvataggi 7z, `SALVATAGGI`, `BACKUP_*` | Restano come archivio locale, ma sono esclusi da git; il vero recupero è git |
| Ricostruzione `Z` da GitHub | Diventa `git clone` + `cargo build`. Il bat `Z` si riduce a poche righe |

**Miglioramento principale:** a ogni cliente non si "trasferiscono" copie: si compila lo stesso codice con un sottoinsieme di crate scelto da una **feature di Cargo** (sez. 5).

## 3. Struttura delle cartelle

Il numero del macroprogetto si **ripete davanti a ogni cartella annidata**, così il percorso dice già a quale macroprogetto appartiene.

**Ordine dei livelli (top-down):** `01` master plan (la vista dall'alto), `02` base (le fondamenta di codice), `03` codici (il catalogo), `04`-`09` i progetti, `10` riservata, `23` bat e `24` log (servizi), `99` il master finale. Il livello `02` è anche il "progetto comune" nei nomi degli oggetti Access (`P02_DF01_...`): il livello `00` non si usa più.

```
C:\CASA\RUST_PROJECT\
├─ Cargo.toml                 workspace unico (members con glob)
├─ Cargo.lock                 un solo lock per tutti i crate
├─ CLAUDE.md                  regole GENERALI, brevi (< 200 righe)
├─ TODO.md  DONE.md           indice dei livelli (generato, vedi 6.3)
├─ 01_MASTER_PLAN\            master plan HTML navigabile, generato (sez. 9.2)
├─ 02_BASE\                   librerie comuni (equivalente di TB12/DFxx)
│   └─ base_log\  base_config\  base_err\  base_db\  base_catalogo\  base_ui\
├─ 03_CODICI\                 catalogo dei codici (sez. 4.2): CODICI.csv + 03_CODICI.mdb
├─ 04_CASA\                   MACRO (crate "casa" = facciata che riesporta i micro)
│   ├─ Cargo.toml  src\lib.rs
│   ├─ CLAUDE.md TODO.md DONE.md README_CASA.MD  CODICI_CASA.MD
│   ├─ 04_AUTO\               micro (crate casa_auto), con i suoi 5 file + CODICI_AUTO.MD
│   │   ├─ 04_ASSI\  04_BOLL\  04_LIBR\     sotto-micro annidati (crate casa_auto_assi, ...)
│   ├─ 04_IMU\    04_SPES\   04_TARI\
├─ 05_COND\   06_LLPP\   07_PRES\   08_LOTT\   09_ALTR\    stessa forma (06_MANU, 06_PATR, ...)
├─ 96_LIB\                    librerie di servizio (era 07_DLL e DF14): wrapper di librerie esterne e DLL
├─ BAT\                      (fuori livello) navigatore e script di servizio (solo Rust/PowerShell)
├─ LOG\                      (fuori livello) log del navigatore (fuori da git)
├─ 97_REGOLE\                 dettagli richiamati da CLAUDE.md (git, nomi, navigatore, ...)
├─ 98_TARGET\                 build di Cargo (fuori da git; target-dir in .cargo\config.toml)
└─ 99_MASTER\                 ultimo livello: binari di consegna (sez. 5)
```

**Micro**: `04_CASA\04_AUTO\` contiene `Cargo.toml`, `src\`, `tests\`, `CLAUDE.md`, `TODO.md`, `DONE.md`, `README_AUTO.MD`, `CODICI_AUTO.MD`, `Project_AUTO.sublime-project`. Un sotto-micro (`04_ASSI` dentro `04_AUTO`) è un **crate annidato** quando ha un suo progetto Access e una propria vita; se è solo una parte di codice resta un **modulo** (`src/assi.rs`). Profondità massima: macro → micro → sotto-micro → sotto-sotto-micro, cioè 4 livelli di cartelle.

**Regola delle dipendenze (R2 verificabile):**
`macro` → `micro` → `sotto-micro` → `02_BASE`, sempre dall'alto verso il basso. Un macro **non** dipende da un altro macro (`llpp` non usa `casa`): se serve qualcosa di comune sale in `02_BASE`. Un micro non dipende da un micro di un altro macro. Lo controlla `BAT\CONTROLLA_LIVELLI.ps1` leggendo `cargo metadata` e il catalogo, e fallisce se la regola è violata.

## 4. Nomi

### 4.1 Regola

Il nome dice sempre **macroprogetto, microprogetto e oggetto**. Il codice del macro è il **livello a 2 cifre**; quello di ogni micro, anche annidato, è di **4 lettere**.

| Cosa | Schema | Esempio |
|---|---|---|
| Cartella macro | `NN_MACR` | `04_CASA` |
| Cartella micro (anche annidata) | `NN_MICR` (il `NN` del macro si ripete) | `04_CASA\04_AUTO\04_ASSI` |
| Crate macro | `macr` minuscolo | `casa` |
| Crate micro | `macr_micr[_sotto]` | `casa_auto`, `casa_auto_assi` |
| Crate base | `base_<nome>` | `base_log` |
| Database Access del micro | `<NN>_<MICR>_<NOME>.mdb` | `04_ASSI_ASSICURAZIONE.mdb`, `05_DF01_CODICI.mdb` |
| Tabella | `P<NN>_<MICR>_TB<NN>_<NOME>` | `P04_AUTO_TB01_ARCHIVIO` |
| Oggetto di servizio | `P<NN>_<MICR>_TB<NN>_<TIPO>_<NN>_<NOME>` | `P04_AUTO_TB01_QrySlc_01_ELENCO` |
| File Rust | snake_case | `bolli.rs` |

- **Il prefisso dice il proprietario dell'oggetto, non dove si trova.** In `04_ASSI_ASSICURAZIONE.mdb` la tabella collegata resta `P04_AUTO_TB01_ARCHIVIO`, con lo stesso nome del database di origine: `P04_AUTO_*` estrae sempre le cose di AUTO, `P04_ASSI_*` solo quelle di ASSI. Equivale alla regola R1 (un solo proprietario) scritta nel nome.
- **Filtri:** `P04_*` tutto il macro 04; `P04_AUTO_*` un micro; `*_TB01_*` tutto ciò che deriva dalla tabella 1 di qualunque micro; `P04_ASSI_TB01_Qry*` le query di ASSI sulla tabella 1; `P04_ASSI_TB01_QrySlc_*` solo le select.
- **Perché `P` davanti al numero.** In Access i nomi che iniziano con una cifra sono permessi per tabelle, query, form e report, ma richiedono sempre le parentesi quadre; i moduli standard e le classi **non** possono iniziare con una cifra. Una sola regola per tutti gli oggetti (lettera `P` + livello) evita le eccezioni. Le cartelle restano `01_...`.
- **Nei crate il livello non entra nel nome**: Cargo non accetta nomi che iniziano con una cifra. Il livello sta nella cartella e in `[package.metadata.msys] livello = "04"`, controllato dallo script.
- **Il nome non dice chi è il padre** (`P04_ASSI_...` non mostra che ASSI sta sotto AUTO): la parentela sta nel catalogo (4.2). Per i crate si usa il percorso completo (`casa_auto_assi`), perché Cargo vuole nomi unici.
- **Il codice è unico dentro il macroprogetto: l'identità completa è (livello, codice).** `DF01` può esistere in `05_COND` e in `08_LOTT` senza conflitto, perché il livello del macro (`02`, `05`) è parte del nome (`P05_DF01_...` e `P08_DF01_...`), della cartella, del crate (`cond_df01`, `lott_df01`) e del file `.mdb`. Dentro lo stesso macro un codice compare **una sola volta**, a qualsiasi profondità: lo impone l'indice unico (`Livello`, `Codice`) del catalogo e lo controlla lo script.
- **Due famiglie di codici di 4 caratteri:** i micro descrittivi di 4 lettere (`AUTO`, `ASSI`, `ANAG`, `BILA`, `MILL`) e i micro **di tipo** con 2 lettere e 2 cifre: `DFnn` definizioni, `TBnn` archivi, `UTnn` utilità (sez. 4.4).
- Tipi di oggetto (elenco chiuso, uno nuovo si aggiunge qui prima di usarlo): `QrySlc`, `QryUpd`, `QryIns`, `QryDlt`, `Frm`, `Rpt`, `Mdl`, `Cls`, `Srv` (servizio Rust). Access non distingue le maiuscole: i codici devono differire per le lettere.
- **Lunghezza:** massimo 64 caratteri (limite Access). Parte fissa massima: `P04_`4 + `AUTO_`5 + `TB01_`5 + `QrySlc_`7 + `01_`3 = 24, restano 40 per il nome.
- **Vietati** nei nomi: spazi, accenti, `-`, `.`, `!`, `[`, `]`, e i **separatori decorativi** come `}-----@` o `{@@@}` che oggi sono in TB12 e TB99. Niente date né `_OLD` nel nome di un oggetto in uso: le versioni stanno in git.

**Codici proposti** (da confermare: l'asterisco indica un codice nuovo)

| Liv. | Macro | Significato | Micro (4 lettere) |
|---|---|---|---|
| 04 | `CASA` | spese di casa | `AUTO` (con `ASSI`, `BOLL`, `LIBR` annidati), `IMU`, `SPES`*, `TARI` |
| 02 | `BASE` | livello comune: librerie e definizioni condivise tra macro | `DF01` (es. province, tipi), `base_*` |
| 05 | `COND`* (era CDM) | condominio multigestione | `ANAG` anagrafica, `BILA`* bilancio, `MILL` millesimi, `DF01` codici dei condomini gestiti |
| 06 | `LLPP` | lavori pubblici | `MANU`, `PATR` (da costruire) |
| 07 | `PRES` | presenze in ufficio | da definire |
| 08 | `LOTT`* (era LTT) | lotto | da definire |
| 09 | `ALTR` | altro | da definire |

### 4.2 Catalogo dei codici (`03_CODICI`)

Un solo database `03_CODICI\03_CODICI.mdb` nella cartella madre contiene tutti i codici, con la parentela. **La fonte che sta in git è `03_CODICI\CODICI.csv`**, esportato dal `.mdb` a ogni modifica (i `.mdb` restano fuori da git, quindi il catalogo non deve vivere solo lì). Rust legge il csv e non dipende da Access né dal driver ODBC. Lo schema completo è in `03_CODICI\CODICI_SCHEMA.md`.

| Tabella | Chiave | Contenuto |
|---|---|---|
| `CODICI` | (`Livello`, `Codice`) (indice **unico**) | livello, codice, `IdPadre` (la tabella punta a se stessa: così si annidano macro, micro e sotto-micro), profondità, nome esteso, cartella, crate, database Access, stato |
| `TABELLE` | (`Livello`, `Codice`, `NumTab`) unica | la **tabella madre** di ogni micro: nome completo, proprietario |
| `COLLEGAMENTI` | (`Livello`, `CodiceUsa`, `Tabella`) unica | quale micro usa quale tabella di un altro, con il proprietario |
| `OGGETTI` | `NomeCompleto` unico | inventario di query, form, moduli e report: tipo, tabella di origine, micro proprietario |
| `MENU_VOCI` | (`Codice`, `Numero`) unica | voci del menu della form master di un macro, ispirata a `TB40`: nome della voce, form o servizio da aprire, visibile sì/no, ordine |

Convenzioni dei campi (le stesse di `TB12`, già collaudate): `ID` chiave primaria, indice unico sulla chiave di business, e per ogni tabella `ATTIVO`, `DATA_INS`, `DATA_MOD`, `NOTE`.

### 4.3 File di raccordo `CODICI_<COD>.MD`

Uno per ogni macro e micro: tabella leggibile con codice, livello, padre, cartella, crate, database Access, tabella madre, tabelle proprie, tabelle collegate (con proprietario), oggetti di servizio. **Si genera dal catalogo, non si scrive a mano**: quello del micro è l'estratto delle sue righe, quello del macro li aggrega. Lo script di collaudo confronta tre cose (catalogo, cartelle e crate esistenti, nomi degli oggetti Access) e segnala un nome fuori schema, un codice duplicato, un oggetto assente dal catalogo.

### 4.4 Definizioni (`DFnn`), archivi (`TBnn`), utilità (`UTnn`)

Le definizioni sono valori di servizio (dizionari, codici) usati dai campi dei micro. Come i micro descrittivi, **appartengono a un macroprogetto** e prendono il livello di quel macro: la tabella dei codici dei condomini è `P05_DF01_TB01_CODICI`, quella di un'altra `DF01` del macro 05 è `P08_DF01_TB01_...`. Non c'è conflitto perché l'identità è (livello, codice).

| Regola | Dettaglio |
|---|---|
| Dove stanno | in qualsiasi macro e anche in un micro annidato (es. `05_COND\05_ANAG\02_DF02`) |
| Numerazione | `DFnn` è unico **dentro il macro**, anche tra micro diversi: `ANAG` e `BILA` non possono avere entrambi un `DF01`; il catalogo assegna il numero libero successivo. Così il nome `P05_DF01_...` non dice il micro, ma resta senza ambiguità |
| Proprietario | il catalogo registra a quale micro appartiene (campo `IdPadre`) |
| Usate da un solo macro | restano nel macro (R1) |
| Usate da piu' macro | **salgono al livello 02** (`P02_DF01_TB01_PROVINCE`, crate `base_df01`): un macro non dipende da un altro macro (R2), tutti dipendono da `02_BASE` |
| Crate Rust | un `DFnn` e' un crate (`cond_df01`) solo se ha codice Rust (caricamento, controlli); se e' solo una tabella Access, e' una riga nel catalogo e un oggetto nel `.mdb`, senza crate |
| Estrazione | `P05_DF01_*` tutte le definizioni `DF01` del macro 05; `P*_DF01_*` tutte le `DF01` di tutti i macro; `P05_DF*_*` tutte le definizioni del macro 02 |

## 5. Consegna al cliente (il MASTER flessibile, livello 99)

Il livello **99** indica "ultimo risultato": ciò che si compila e si consegna. I numeri 10-98 restano liberi per progetti futuri.

Un solo workspace, un crate `99_MASTER\master` che dipende da **tutti** i progetti ma come **dipendenze opzionali**, accese da feature:

```toml
# 99_MASTER/master/Cargo.toml (estratto)
[features]
default = []
casa = ["dep:casa"]
cdm  = ["dep:cdm"]
llpp = ["dep:llpp"]
pres = ["dep:pres"]
ltt  = ["dep:ltt"]
completo = ["casa", "cdm", "llpp", "pres", "ltt"]
```

| Consegna | Comando |
|---|---|
| Tutto il progetto | `cargo build --release -p master --features completo` |
| Solo lavori pubblici e presenze (03 e 04) | `cargo build --release -p master --features llpp,pres` |

Si compilano e si portano al cliente **solo** `llpp`, `pres` e le loro dipendenze di `02_BASE`: Cargo lo risolve da sé. I profili restano nel file `99_MASTER\PROFILI.txt` (un cliente per riga: `LLPP_PRES|llpp,pres`) e il navigatore li legge per costruire il comando.

Se il cliente deve ricevere il **sorgente** (non solo l'eseguibile), `BAT\ESPORTA_CLIENTE.ps1 -Profilo LLPP_PRES` copia in una cartella nuova `02_BASE`, `06_LLPP`, `07_PRES`, un `Cargo.toml` di workspace ridotto e il `Cargo.lock`, e verifica con `cargo check` che compili da solo. Non scrive mai dentro il workspace.

## 6. I tre file per ogni livello

### 6.1 Come si leggono (importante)
> **Superato il 2026-12-15** (decisione dell'utente): c'è un solo `CLAUDE.md`, nella radice; nei livelli solo `TODO_<NN>_<COD>.md` e `DONE_<NN>_<COD>.md`. Regola in `CLAUDE.md`, Regole dei microprogetti (R6; fino al 2026-12-18 in `97_REGOLE\DIPENDENZE.md`). Il testo qui sotto resta come storia.

Claude Code carica `CLAUDE.md` della radice e quelli delle cartelle superiori, e legge quello di una sottocartella quando ci lavora. Quindi:
- radice: regole generali, **corte** (< 200 righe);
- progetto e micro: **solo ciò che cambia** rispetto al livello sopra. Mai ripetere una regola: si rimanda con `Vedi ../CLAUDE.md, sez. N` (una spiegazione in un solo posto, come R6).
- i dettagli lunghi (git, navigatore, nomi) stanno in `97_REGOLE\*.md` e si richiamano con `@97_REGOLE/GIT.md` solo dove servono.

### 6.2 Contenuto

**CLAUDE.md** (micro): scopo in 2 righe, crate e dipendenze ammesse, tabelle possedute, comandi (`cargo test -p casa_auto`), eccezioni alle regole generali, link al README.
**TODO.md**: sezioni `ATTIVE` (max 3) e `TODO` numerate, con data "Aggiornato". Prima cosa da leggere a ogni sessione.
**DONE.md**: voce = data, cosa, esito, commit. Mai riscritta, solo aggiunte in cima.

### 6.3 Una sola fonte
Ogni micro è la **fonte** del suo TODO/DONE. Il `TODO.md` e il `DONE.md` della radice sono un **indice generato** da `BAT\AGGREGA_TODO.ps1` (ATTIVE di ogni micro, con link), non si scrivono a mano. Così sparisce l'allineamento a tre posti.

## 7. Navigatore (menu) per Rust

Resta `NAVIGATORE_N01_PRINCIPALE.bat` (l'idea unica e funzionante), con voci adattate:

| Voce | Cosa fa | Conferma |
|---|---|---|
| `C` collaudo | `fmt --check`, `clippy`, `test` su un crate o sul workspace + `CONTROLLA_LIVELLI` | no |
| `B` build | `cargo build` di un crate o di un profilo `99_MASTER` | no |
| `N` nuovo micro | crea cartella, `Cargo.toml`, `src`, i 5 file da modello, lo aggiunge al workspace | `SI` |
| `X` esporta cliente | `ESPORTA_CLIENTE.ps1` (sez. 5) | `SI` |
| `T` TODO / master plan | rigenera il master plan (con l'indice di TODO/DONE) e lo apre | no |
| `G` git | stato, pull `--ff-only`, commit, push | `SI` su commit/push |
| `L`, `A`, `0` | elenco comandi, aiuto, esci | no |

Restano invariate: log per opzione in `LOG\NAVIGATORE\NAV_<x>_<NOME>\`, righe di stato, esito, apertura del log a fine funzione. **Cade**: salvataggi 7z come passo obbligatorio, `Z` (sostituita da `git clone`), `M` master plan HTML, `F` hash.

Miglioria successiva (non ora): spostare la logica in un crate `xtask` (cargo alias `cargo xt collaudo`), così il navigatore diventa un guscio sottile e la logica è in Rust, testabile.

## 8. Git

- **Tante repository, una per macro (con dentro i suoi micro)** (**D3 decisa il 2026-12-12** dall'utente, che lavora già così, con una repository anche per ogni micro; il piano raccomandava una sola repository). **Rivista dall'utente il 2026-12-16:** i micro entrano nella repository del loro macro (`RUST_04_CASA` con `04_AUTO`, `04_TARI`, ...), per semplificare (principio 1): meno repository da creare su GitHub, un solo push per progetto. Motivi: ogni progetto si gestisce, si commita e si invia da solo; le repository raggruppate per nome e Topic su GitHub (`RUST_<NN>_<COD>`: `RUST_05_COND`, `RUST_04_CASA`); nessuna repository cresce senza limite. Nomi sempre con il prefisso `RUST_`, radice `RUST_PROJECT`, servizi `RUST_01_MASTER_PLAN`, `RUST_03_CODICI`, `RUST_95_HASH`. Commit collettivi, di un macro o dei soli file di un micro; si compila solo l'albero completo. Regole operative in `97_REGOLE\REGOLE.md`, regola 2.1 Git.
- **Conseguenze accettate:** il codice compila solo con l'albero completo (le dipendenze sono per percorso e il `Cargo.lock` e' uno solo, nella repository della radice); un cambio a `base_err` puo' toccare piu' repository, quindi i commit vanno coordinati (il navigatore mostra lo stato di tutte); una repository di macro da sola serve a consultare e a salvare, non a costruire. Dimensione: sui sorgenti il rischio dei 100 GB non c'e' (build, `.mdb`, log e salvataggi stanno fuori da git), ma la scelta resta valida per la gestione.
- **Salvataggi locali (non su git):** `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` (adattato dal bat Access `ZIP_7ZIP_INCREMENTALE`) crea un archivio incrementale al giorno in `SALVATAGGI\`, include `.git` e `.gitignore`, esclude `target`, `SALVATAGGI`, `LOG`, `BACKUP_*`, e rinomina lo zip in `.GE614` (e viceversa all'avvio). Log per esecuzione in `LOG\SALVATAGGI_LOCALI\`, riga in `LOG\NAVIGATORE_<LUOGO>_LOG.MD`. Non cancella mai archivi precedenti.
- `.gitignore`: `target/`, `LOG/`, `SALVATAGGI/`, `BACKUP_*/`, `*.sublime-workspace`, `*.mdb`, `*.ldb`.
- Regole invariate: pull solo `--ff-only`, push solo con `SI`, mai `--force`, **prima del pull il push**, a casa si sviluppa e in ufficio si fa solo pull (R7).
- Il commit lo fa Claude solo su richiesta.

## 9. Dati e Access (decisione aperta più importante, D2)

Hai scritto che in Access ospiti link e oggetti di servizio. Per Rust ci sono due strade:
- **A. Rust parla con Access via ODBC** (crate `odbc-api`, driver ACE a 64 bit, presente su questo PC). Pro: continui con i tuoi `.mdb`. Contro: il driver deve essere installato dal cliente, SQL e DDL limitati.
- **B. Rust ha i propri dati (SQLite)** e Access resta front-end o import/export. Pro: un file, nessun driver. Contro: si perde il collegamento diretto.
Va in `base_db` dietro un `trait`, così i micro non sanno quale motore c'è sotto. Raccomando **di scrivere `base_db` con il trait e di partire con la B** nel micro pilota, aggiungendo la A solo dove serve.

**Accertato leggendo `TB12`, `TB30`, `TB40`, `TB99`, `DF14` (2026-12-12):** `MSysObjects` **non è leggibile via ODBC** ("autorizzazione di lettura non disponibile"), mentre DAO (`DAO.DBEngine.120`) la legge. Quindi lo **scanner degli oggetti** (che riempie la tabella `OGGETTI` del catalogo) passa da DAO: uno script PowerShell che esporta un csv, o un piccolo modulo Rust con COM. L'ODBC resta adatto ai dati normali, non all'inventario.

### 9.1 Cosa si riusa da TB12, TB30, TB40, TB99 e DF14 (letti sulle copie)

| Origine | Cosa fa | Dove va in Rust |
|---|---|---|
| `TB12 Cls01_LOG` | file di log per tipo e per giorno in `Logs\`, pulizia dopo N giorni, punto di chiamata nel messaggio | `base_log` |
| `TB12 Cls03_DATABASE` | apre il database, transazioni, `CollegaTabella`, `RicollegaTabelle`, `ElencoCollegamenti`, `RicostruisciDaCatalogo` | `base_db`. La funzione da non perdere è il ricollegamento, perché i percorsi cambiano tra casa e ufficio |
| `TB12 Cls04_OGGETTI` | `ElencoOggetti`, `ContaOggetti`, `Importa`/`EsportaOggetto`, `AccodaElencoInTabella`, `TipoValido` | `base_catalogo` (scanner e tabella `OGGETTI`) |
| tabelle `TB12` (`FILES`, `_OGGETTI`, `_PROGETTI`) | `ID` chiave, indice unico sulla chiave di business, `ATTIVO`, `DATA_INS`, `DATA_MOD`, `NOTE` | modello dei campi del catalogo |
| `TB99` `tmp_ImportOggetti` (`COD_SUB_PROGETTO_s`, `Type`, `Name`) | l'idea del codice sull'oggetto, senza gerarchia | sostituita da `CODICI` con `IdPadre` |
| `TB99` query `MSysObjects_Qry01_xx` (una per tipo: Form, Macro, Report, Moduli, Tabelle, Link, Query) | inventario per tipo | regole dello scanner, un tipo per volta |
| `TB99` `Msys_TB99_LINK` (71 rec), `_Object` (132), `_PATH_DB` (298) | catalogo a tre livelli: tabella collegata → oggetto → database dove si trova, con `Verifica_s` e `Esito_s` | `COLLEGAMENTI` e `OGGETTI`; il campo `Esito` diventa il risultato del controllo di collaudo. `COD_PROGETTO_s` + `COD_SUB_PROGETTO_s` sono già i due livelli di codice: confermano la struttura macro → micro |
| `TB40` `Tb01_PROGETTI` (12 rec) e `Tb02_PAGINE` (57 rec), relazione 1→N con aggiornamento e cancellazione a catena, indice unico `COD_PROGETTO_s` | il **menu della form master**: un progetto ha fino a 12 sottoform (`SottoForm_01..12`) e per ognuna il nome della form e se è visibile | modello del menu in Rust: tabella `MENU_VOCI` (progetto, numero, nome, visibile), con codici dal catalogo |
| `TB40` tabelle `_TMP` (copia di lavoro) | si modifica la copia e poi si conferma | in Rust: transazione di `base_db`, non tabelle `_TMP` |
| `DF14` (`Msys_DF14_Tbl01_DLL`, 15 librerie; il `.mdb` oggi non esiste sul disco, restano il master plan e gli help) | catalogo con **codice unico** `DF14_DLL_NN`, indice unico, **percorso sempre relativo** alla cartella del progetto | stessa regola per `10_LIB` e per i percorsi del catalogo: sempre relativi alla radice |
| `TB30` Frm21/Frm22 (trasferimento oggetti) | importa e cancella oggetti tra database, un form per progetto (`CANCELLA_IMPORTA_CIVILIA`, `..._LLPP_ATTI_Tb01...`, ecc.) | non si porta: il trasferimento in Rust è il workspace. Se serve ancora importare oggetti Access, è **una sola funzione** guidata dal catalogo e non un form per progetto |

**Da non portare** (trovato nei database letti):
- nomi con separatori decorativi (`}-----@`, `{@@@}`, `{===}`) e, in `TB40`/`TB30`, anche **campi** usati come separatori (`PK______UtilitaTabelle`, `EX_______`, `01_______`); lo scanner li ignora, il collaudo li segnala;
- versioni nel nome (`Msys_TB99_LINK_Object_OLD_2026_11_15`, una tabella da 508 record dentro il database vivo), e cinque copie `.mdb` di TB30 in `MDB\OLD` (circa 50 MB): le versioni stanno in git;
- una tabella con **58 campi** (`MSys_TB30_UTIL_MSysObjects`) che mescola inventario, comandi e flag: nel catalogo ogni tabella ha una sola responsabilità (R1);
- `Form_UTILITA_Msys_Frm21_IMPORTA_OGGETTI.cls`, **12.885 righe**, con sei funzioni quasi uguali (`CollectionForm/Query/Table/Macro/Moduli/Report_PFunct`): una funzione parametrica per tipo;
- classi di `TB12` copiate dentro `TB30` (corretto per R3, ma lì non si possono correggere: si correggono in `TB12`);
- maiuscole incoerenti (`Msys_`, `MSys_`, `MSYS_`), una form `TB15` dentro `TB12`, query nascoste (`~sq_c...`) che puntano a tabelle di altri progetti (`CIVILIA_DF07_...`, `LLPP_DF01_...`): lo scanner le segnala come collegamenti rotti, non le importa.

### 9.2 Master plan navigabile (`01_MASTER_PLAN`)

Replica dell'idea di `00_PROGETTO_MASTER_PLAN` di MSYS (31 pagine HTML, menu ad albero con ricerca e tendina per macroprogetto, tre script Python), ma con una regola in piu': **il master plan non contiene nulla di scritto a mano, legge solo i sorgenti**.

| Elemento | Regola |
|---|---|
| Fonti | `CLAUDE.md`, `TODO.md`, `DONE.md`, `README_<COD>.MD`, `CODICI_<COD>.MD` di ogni livello, piu' `97_REGOLE\*.md` e `PIANO_PROGETTO_RUST.md`. Restano dove si lavora: nessuna copia |
| Menu | l'albero si costruisce da `03_CODICI\CODICI.csv` (padre e figli): se un micro e' nel catalogo compare nel menu, senza una mappa da tenere a mano. Ricerca per parti di parola e tendina dei macroprogetti, come in MSYS |
| Pagine | una per macro e per micro (regole, TODO, DONE, tabelle, oggetti), piu' l'indice generato di TODO/DONE (sostituisce `AGGREGA_TODO.ps1`, sez. 6.3) e la pagina delle regole |
| API | ogni micro rimanda alla documentazione di `cargo doc` |
| Generatore | all'inizio i tre script Python di MSYS adattati (`genera_master_plan.py`, `menu_msys.py`, `richiami_msys.py`); piu' avanti eventualmente un crate `xtask` |
| Git | si versionano generatore e sorgenti; le pagine HTML sono **generate**, non si modificano a mano. Se vuoi l'HTML pronto in ufficio senza rigenerarlo, si possono versionare (decisione D8) |
| Navigatore | voce `T`: rigenera il master plan e lo apre |

## 10. Piano a fasi

| Fase | Cosa | Uscita verificabile |
|---|---|---|
| **F0** decisioni | D1 codici (fatta), D2 dati (vedi sez. 9: scanner via DAO), D3 repository, D4 tenere o no `BAT`/`.git` esistente | questa pagina approvata |
| **F1** pulizia e scheletro | `Cargo.toml` di workspace, `.gitignore` corretto, `git init`, README corretto, spostare i bat Access in `AA_ARCHIVIO_ACCESS\` (non cancellare) | `cargo check --workspace` verde |
| **F2** regole (**fatta 2026-12-12**) | `CLAUDE.md` in radice breve + `97_REGOLE\*.md` (5 file: NOMI, DIPENDENZE, RUST, ACCESS, PROCESSO); versione Access archiviata, non cancellata | `CLAUDE.md` < 200 righe: ottenuto, circa 80 |
| **F3** catalogo codici | `03_CODICI\CODICI_SCHEMA.md` e `CODICI.csv` iniziale (livelli 01-09 e i micro noti); creazione di `03_CODICI.mdb` dallo schema; `GENERA_RACCORDI.ps1` che produce i `CODICI_<COD>.MD` | csv e `.mdb` coincidono; i raccordi si generano senza errori |
| **F4** modelli e scaffold | cartella `02_BASE\TEMPLATE_MICRO` con i 5 file + `CODICI_<COD>.MD`; voce `N` del navigatore che registra il nuovo micro nel catalogo | un micro nuovo creato in un comando, già nel catalogo |
| **F4b** master plan (FATTO 2026-12-12: Python, un solo HTML fuori da git, link diretti per crate) | `01_MASTER_PLAN`: generatore adattato dai tre script MSYS, menu da `CODICI.csv`, pagine da `CLAUDE/TODO/DONE/README/CODICI`, indice TODO/DONE generato | il master plan si apre nel browser con tutti i macro e i micro del catalogo e il menu filtra |
| **F5** base | `base_err`, `base_log` (da `Cls01_LOG`), `base_config`, `base_db` (trait, ricollegamento), `base_catalogo` (lettura csv) | test verdi |
| **F6** scanner e collaudo nomi | scanner DAO che esporta gli oggetti di un `.mdb` in csv e riempie `OGGETTI`; controllo nomi (schema, 64 caratteri, separatori vietati, codice unico) | prova su una copia di `TB12`: elenco degli oggetti fuori schema |
| **F7** micro pilota | un micro piccolo e reale (consiglio `04_CASA\04_TARI`) dall'inizio alla fine, con test | collaudo verde |
| **F8** master (livello 99) | `99_MASTER`, feature, `PROFILI.txt`, prima consegna di prova `llpp,pres` | build ridotta compila e parte |
| **F9** navigatore | voci `C B N X T G` adattate, log per opzione | prova con input simulato |
| **F10** migrazione | gli altri micro, in ordine di valore; ogni passo con TODO/DONE aggiornati | per ogni micro: `cargo test` verde |

Non si passa alla fase successiva senza l'uscita verificabile della precedente. In ogni fase la prima cosa che Claude legge è `TODO.md`.

## 11. Decisioni da prendere

1. ~~D1 codici~~ **decisa il 2026-12-12**: tutto a 4 lettere più livello (sez. 4); **rivista il 2026-12-13: 3 o 4 lettere** (decisione dell'utente, `IMUU` diventa `IMU`; regola in `97_REGOLE\REGOLE.md`, capitolo 4 NOMI). Resta da confermare `COND`, `LOTT`, `SPES` (`IMU` deciso il 2026-12-13). Decisa anche la regola dei nomi (4.1): `P<NN>_<MICR>_TB<NN>_...`, cartelle `04_AUTO` annidate, catalogo `03_CODICI`.
2. ~~**D2** dati~~ **decisa il 2026-12-13: SQLite**, un database per micro progetto (dal 2026-12-19 **uno per macro**, decisione dell'utente), dati in una repository privata, Access proprietario finché il micro Rust non è completo e un solo scrittore per micro (`97_REGOLE\REGOLE.md`, capitolo 6 SQLITE, `97_REGOLE\REGOLE.md`, capitolo 5 ACCESS). Lo scanner degli oggetti usa comunque DAO (sez. 9).
3. ~~D3 repository~~ **decisa il 2026-12-12, rivista il 2026-12-16**: una repository per ogni macro con dentro i suoi micro, piu' `RUST_PROJECT` per la radice e i servizi (sez. 8).
4. **D4** `BAT`: archiviare i bat Access e ripartire con un `BAT` Rust, oppure adattarli uno a uno?
5. **D5** ai clienti si consegna l'eseguibile, il sorgente, o dipende dal cliente?
6. **D6** interfaccia utente: console, finestra desktop (`egui`/`slint`) o web locale? Incide su `base_ui` e sul pilota. **Decisa il 2026-12-17:** finestra desktop con `egui_custom` (dipendenza diretta), usata dal pilota `04_TARI` (`96_LIB\EGUI_CUSTOM.md`).
7. **D7** prefisso `P` sugli oggetti Access (consigliato, 4.1) o solo cifre con `P` solo su moduli e classi?
8. **D8** pagine HTML del master plan: generate e non versionate (consigliato) o versionate?

---

## 99. Usage in claude
## MODELLI CLAUDE
   IN ORDINE FORZA POSSO USARE QUESTI MODELLI TRANNE IL PRIMO
   1.  Fable 5.2              For your toughest challenges        = NON USABILE COSTA DI PIU
   2.  Opus 5.5               For complex work and everyday tasks = 
   3.  Sonnet 5.5 √           Most efficient for simpler tasks
   4.  Haiku 5.5              Fastest for quick answers
   5.  Default (recommended)  Opus 5.5 · For complex work and everyday tasks

## Appendice A - Modelli

**`CLAUDE.md` di micro**
```markdown
# <COD> - <nome esteso>
Regole generali: vedi ../../CLAUDE.md. Qui solo le differenze.

## Scopo
<2 righe>

## Crate
- nome: `<prog>_<micro>`; dipende solo da: `base_log`, `base_err`, ...
- tabelle possedute: `<PROG>_<MICRO>_Tbl01_...`

## Comandi
- `cargo test -p <prog>_<micro>`
- `cargo clippy -p <prog>_<micro> -- -D warnings`

## Eccezioni alle regole generali
(nessuna)
```

**`TODO.md`**
```markdown
# TODO - <COD>
Aggiornato: AAAA-MM-GG
## ATTIVE
- ...
## TODO (in ordine)
1. ...
```

**`DONE.md`**
```markdown
# DONE - <COD>
- AAAA-MM-GG - cosa fatto - esito - commit <hash>
```

**`Cargo.toml` di workspace (radice)**
```toml
[workspace]
resolver = "3"
members = ["02_BASE/*", "0[4-9]_*", "0[4-9]_*/*", "99_MASTER/*"]

[workspace.package]
edition = "2024"
version = "0.1.0"

[workspace.lints.rust]
missing_docs = "warn"

[workspace.lints.clippy]
unwrap_used = "warn"
```
(I glob vanno verificati in F1: le cartelle senza `Cargo.toml` vanno escluse con `exclude`.)
