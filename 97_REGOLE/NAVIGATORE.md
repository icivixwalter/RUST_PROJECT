# 97_REGOLE - Navigatore: il punto di partenza di ogni attività

Il navigatore (`BAT\NAVIGATORE.ps1`, si avvia solo con `NAVIGATORE_RUST.bat` nella cartella madre) è l'**ingresso unico di sviluppo**: ogni attività del progetto, già sviluppata o in sviluppo, parte da una sua voce. Le voci in uso, con file, programmi e log, sono in **`97_REGOLE\NAVIGATORE_VOCI.md`** (generato).

## Regole
1. **Ogni attività ha una voce.** Uno script, una compilazione, un avvio, un controllo nuovo nasce insieme alla sua voce nel navigatore; senza voce non si usa. Nelle istruzioni all'utente si scrive "menu X, voce N".
2. **Un solo posto per attività.** Una stessa azione non sta in due menu (per esempio debug e release solo nel menu `R` RUST). Fa eccezione l'azione rapida `M` del menu principale (apre il master plan, come `P` 1), tenuta per comodità; e la voce `G` dentro la cartella di un progetto, che lancia i bat git della cartella (`GIT_<COD>_*.BAT`, generati): fanno le stesse cose del menu `H` sulla sola cartella (con i micro sotto), richiamando lo stesso script (`PROCESSO.md`, sezione Git).
3. **Cosa c'è si legge nel file generato, non nel codice.** Per sapere quali voci esistono, cosa fanno e dove scrivono il log si legge `NAVIGATORE_VOCI.md`; il codice `.ps1` si apre solo per modificarlo. Il file si rigenera con il master plan (menu `P`, voce 2) e non si modifica a mano (regola d'oro 10).
4. **Cosa fare e cosa è fatto stanno altrove:** le voci da costruire vanno in `TODO.md` (radice o livello), le voci concluse in `DONE.md` come cronistoria. Qui solo le regole.
5. **Ogni voce mostra e registra il lavoro:** righe `STATO` a video e, per i programmi lunghi (cargo), ogni riga in diretta (`Esegui-Cargo`); un file di log nuovo in `LOG\<FUNZIONE>\` a ogni esecuzione; riga finale `ESITO`; una riga in `LOG\NAVIGATORE_LOG.txt` (`PROCESSO.md`, sezione Log).
6. **Il master plan spiega, il navigatore avvia** (decisione dell'utente, 2026-12-13): nel master plan HTML ci sono solo le istruzioni di funzionamento dei menu del navigatore e dei menu del master plan stesso; dal master plan non parte nessun programma. Ogni avvio, compilazione o controllo si fa da una voce del navigatore.
7. **Sviluppo e uso sono separati:** il navigatore è per chi sviluppa (casa). Il cliente usa il **master** (`99_MASTER\master`), che è il punto di partenza dell'applicazione; il navigatore lo compila, lo collauda e lo avvia.

## Avvio del master e dei micro
Il master (`99_MASTER\master`) si prova sempre dal menu principale **`R` RUST**, con **due voci separate**: prima debug per controllare gli errori, poi release per la versione definitiva. Il collaudo sta nel menu `C` (COLLAUDO E CONTROLLI).

| Voce | Cosa fa | Quando |
|---|---|---|
| `R` 1 | **MASTER DEBUG:** compila le ultime modifiche in debug e avvia il master, con la finestra nera dei log | per **controllare gli errori** dopo una modifica |
| `R` 2 | **MASTER RELEASE:** se ci sono modifiche non ancora compilate in release le compila, poi avvia il master | quando con il debug è tutto a posto: **versione definitiva** |
| `C` 1 | collaudo: `fmt`, `clippy`, `test`, con le righe di cargo in diretta | prima di dichiarare finito un lavoro |

Tutte e due compilano **solo se serve**: cargo confronta il codice con l'ultima compilazione e, senza modifiche, finisce in pochi secondi (a video: "nessuna modifica dall'ultima compilazione"); con modifiche le compila e dice quanti crate. Se la compilazione fallisce il master **non** si avvia (si aprirebbe la versione vecchia) e a video compaiono le ultime righe dell'errore; il log completo è in `LOG\COMPILA`.

**Debug e release** sono due compilazioni dello stesso programma, in due file:

| Versione | File | Com'è |
|---|---|---|
| debug | `98_TARGET\debug\master.exe` | di prova: più lento, con la finestra nera dei log accanto |
| release | `98_TARGET\release\master.exe` | definitiva: veloce, senza finestra nera; è quella del cliente |

Il master scrive la sua versione nel titolo della finestra e nella barra in alto (`debug` in colore di avviso, `release` in verde). Il 2026-12-13 debug e release sono passati dal menu `C` al menu `R` RUST, ed è stata tolta la vecchia voce di avvio del più recente senza ricompilare: due voci separate sono più chiare e non avviano mai una versione vecchia.
- **Micro (da costruire, F7-F9):** i micro sono librerie e non si avviano da soli: si provano dentro il master. Dal menu `L`, nella cartella del micro, si aggiungeranno le voci "collaudo del solo micro" (`cargo test -p <crate>`) e "avvia il master con il solo micro" (feature del master, F8).

## Uso
- Menu a frecce. In cima il TITOLO del livello (livello 0 = generale), sotto il PERCORSO completo, in fondo i tasti. Su/Giù scelgono, Invio apre o esegue, `ESC` sale di un livello, `0` o Home torna sempre al generale, `Q` esce; nel generale ESC, `0` e `Q` escono. Livelli e micro si leggono dal disco: crescono da soli. Ogni voce torna al menu con un tasto (Invio o `0`); nessuna schermata blocca l'utente.
- Prova senza console: `-Tasti "Down,Enter,Esc"` (simula i tasti, non esegue le voci).
- **Conferma:** basta scegliere la voce e premere Invio (decisione dell'utente, 2026-12-12): l'interruttore `$ConfermaSI` all'inizio dello script è `$false`; con `$true` le voci che modificano file chiedono `SI`. Il push chiede sempre `SI` (`PROCESSO.md`, sezione Git). Le operazioni restano non distruttive (salvataggi incrementali, vecchi `.mdb` e `settings.json` salvati prima di sostituirli).
- La pagina master plan > SERVIZI > NAVIGATORE mostra le stesse voci in HTML, con il raccordo voce → file.

## Piano originale (fase F9)
Voci previste all'inizio, non ancora tutte costruite: `B` build di un crate o di un profilo, `X` esporta cliente, `Z` ricostruzione del progetto da GitHub (clone, copia di ciò che git non ha da `SALVATAGGI`, `cargo check`; piano in `PROCESSO.md`), stampe e altri servizi. Quando una si costruisce, si toglie da qui e compare in `NAVIGATORE_VOCI.md`.
