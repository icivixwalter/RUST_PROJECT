# 97_REGOLE - Responsabilità e dipendenze (ex R1-R9 di MSYS, adattate a Rust)

Motivazioni e confronto con le regole Access: `PIANO_PROGETTO_RUST.md`, sezione 2.

## R1 Una responsabilità, un proprietario
- Ogni crate ha **una sola responsabilità**. Ogni oggetto ha **un solo proprietario**: si crea e si corregge solo nel crate che lo possiede.
- Le copie non si modificano mai a mano: si corregge nel proprietario. In Rust le copie non servono: si usa una dipendenza (R3).
- Si crea un nuovo micro quando un pezzo ha una vita propria o serve a più clienti.

## R2 Dipendenze in una sola direzione
- Ordine: `macro` → `micro` → `sotto-micro` → `02_BASE`. Mai il contrario.
- Un macro **non** dipende da un altro macro. Se serve a due macro, sale in `02_BASE`.
- Un micro non dipende da un micro di un altro macro.
- Nessun giro circolare: Cargo lo rifiuta; `BAT\CONTROLLA_LIVELLI.ps1` (da costruire, F5) controlla anche la regola dei livelli leggendo `cargo metadata` e il catalogo.

## R3 Dati collegati, codice usato come dipendenza
- I **dati** Access si collegano (tabelle collegate, catalogo in `03_CODICI`).
- Il **codice** non si trasferisce né si copia: si usa come dipendenza del workspace. Il trasferimento oggetti di TB30 non esiste più.
- Per il cliente si compila il master con le feature scelte (`97_REGOLE\CONSEGNA.md`).

## R4 Crate di base (`02_BASE`) e di libreria (`96_LIB`)
- `96_LIB` contiene i wrapper di librerie esterne e DLL (`lib_<nome>`): dipendono solo dalla libreria esterna e da `02_BASE`, mai da un progetto. Spiegazione in `97_REGOLE\LIB.md`.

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

## R5 Controllo prima dell'uso
Prima di usare ciò che può mancare (database di un altro micro, tabella collegata, file) il codice lo controlla. Se manca o non è pronto: avviso, operazione annullata, il log registra il punto di chiamata. Nessun errore tecnico davanti all'utente.

## R6 Documentazione
- **Un solo `CLAUDE.md`, un solo `TODO.md`, un solo `DONE.md`: quelli della radice** (decisione dell'utente, 2026-12-15: un `CLAUDE.md` in un livello Claude lo caricherebbe insieme a quello della radice). Ogni livello ha `TODO_<NN>_<COD>.md` e `DONE_<NN>_<COD>.md`, con il nome della sua cartella (`04_CASA\04_SPES\TODO_04_SPES.md`, `DONE_04_SPES.md`); ogni micro anche `README_<COD>.MD` e `CODICI_<COD>.MD`. Ciò che vale per un solo livello (scopo, librerie usate, eccezioni) sta nel suo `README_<COD>.MD`; una regola sta solo in `97_REGOLE`. `BAT\CONTROLLA_LIVELLI.ps1` segnala un `CLAUDE.md` fuori dalla radice.
- **Una spiegazione in un solo posto**; altrove un link con una riga. Se serve a più micro sale al livello sopra; se serve a uno solo scende nel suo.
- Il master plan (`01_MASTER_PLAN`) è **generato** dai sorgenti e non si modifica a mano.

## R7 Casa = sviluppo, ufficio = uso
- Modifiche a codice, oggetti e documenti: **solo a casa**. In ufficio: uso, pull, nessun commit.
- Un programma si lavora in **un solo file** portato tra casa e ufficio con git: niente copie parallele (`_UFFICIO`).
- I programmi restano leggeri: l'ufficio ha 4 GB di memoria, 2 occupati da Windows.

## R8 Servizi tra micro
- Un micro che usa il servizio di un altro **non lo copia**: lo importa come libreria dal proprietario.
- Solo se serve un processo separato (per esempio un secondo Access) si apre l'altro programma passando **un parametro solo** (il percorso del database del cliente), con **percorso relativo**, in **sola lettura**.
- Ogni servizio offerto è nel catalogo e descritto nel `README_<COD>.MD` del proprietario.

## R9 Operazioni collettive
- Le operazioni su più livelli insieme (pull, push, salvataggi, rigenerazione del master plan, collaudo) stanno in **un solo navigatore** (`97_REGOLE\NAVIGATORE.md`).
- Nessuna operazione collettiva forza git, sovrascrive o cancella archivi: pull solo `--ff-only`, push solo con `SI`, salvataggi solo aggiuntivi.
- Un nuovo bat collettivo si aggiunge alla descrizione del navigatore **nello stesso momento**: senza descrizione non si usa.

## Lista di controllo prima di modificare un micro
1. La modifica rispetta R1-R9? Altrimenti prima si decide qui l'eccezione.
2. Chi usa ciò che cambio? (catalogo, `cargo tree -i <crate>`)
3. Salvataggio locale recente (`BAT\SALVATAGGIO_LOCALE_7ZIP.BAT`) e `git status` letto.
4. Modifica, poi `cargo fmt`, `cargo clippy -- -D warnings`, `cargo test`.
5. Aggiorno `TODO_<NN>_<COD>.md`/`DONE_<NN>_<COD>.md` del micro, il catalogo se cambia un codice o una tabella, e il suo `README_<COD>.MD`.
