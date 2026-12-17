# 97_REGOLE - Navigatore: il punto di partenza di ogni attività

Il navigatore (`BAT\NAVIGATORE.ps1`, si avvia solo con `NAVIGATORE_RUST.bat` nella cartella madre) è l'**ingresso unico di sviluppo**: ogni attività del progetto, già sviluppata o in sviluppo, parte da una sua voce. Le voci in uso, con file, programmi e log, sono in **`97_REGOLE\NAVIGATORE_VOCI.md`** (generato).

## Regole
1. **Ogni attività ha una voce.** Uno script, una compilazione, un avvio, un controllo nuovo nasce insieme alla sua voce nel navigatore; senza voce non si usa. Nelle istruzioni all'utente si scrive "menu X, voce N".
2. **Un solo posto per attività.** Una stessa azione non sta in due menu (per esempio debug e release solo nel menu `R` RUST). Fa eccezione l'azione rapida `M` del menu principale (apre il master plan, come `P` 1), tenuta per comodità; e la voce `G` dentro la cartella di un progetto, che lancia i bat git della cartella (`GIT_<COD>_*.BAT`, generati): fanno le stesse cose del menu `H` sulla sola cartella (con i micro sotto), richiamando lo stesso script (`PROCESSO.md`, sezione Git).
3. **Cosa c'è si legge nel file generato, non nel codice.** Per sapere quali voci esistono, cosa fanno e dove scrivono il log si legge `NAVIGATORE_VOCI.md`; il codice `.ps1` si apre solo per modificarlo. Il file si rigenera con il master plan (menu `P`, voce 2) e non si modifica a mano (regola d'oro 10).
4. **Cosa fare e cosa è fatto stanno altrove:** le voci da costruire vanno in `TODO.md` (radice) o `TODO_<NN>_<COD>.md` (livello), le voci concluse in `DONE.md` o `DONE_<NN>_<COD>.md` come cronistoria. Qui solo le regole.
5. **Ogni voce mostra e registra il lavoro:** righe `STATO` a video e, per i programmi lunghi (cargo), ogni riga in diretta (`Esegui-Cargo`); un file di log nuovo in `LOG\<FUNZIONE>\` a ogni esecuzione; riga finale `ESITO`; una riga nel registro del luogo, `LOG\NAVIGATORE_<LUOGO>_LOG.MD` (`PROCESSO.md`, sezione Log).
6. **Il master plan spiega, il navigatore avvia** (decisione dell'utente, 2026-12-13): nel master plan HTML ci sono solo le istruzioni di funzionamento dei menu del navigatore e dei menu del master plan stesso; dal master plan non parte nessun programma. Ogni avvio, compilazione o controllo si fa da una voce del navigatore.
7. **Sviluppo e uso sono separati:** il navigatore è per chi sviluppa (casa). Il cliente usa il **master** (`99_MASTER\master`), che è il punto di partenza dell'applicazione; il navigatore lo compila, lo collauda e lo avvia.
8. **Ogni voce ha il suo aiuto** (decisione dell'utente, 2026-12-17). Una voce nuova o cambiata non è finita senza il suo aiuto:
   - **Dove si legge:** in ogni menu (principale, sottomenu, cartelle) la voce **`?` AIUTO DI QUESTO MENU** (tasto `?`) apre l'elenco delle voci di quel menu, con `(manca)` accanto a quelle ancora senza aiuto; si sceglie con le frecce, Invio mostra l'aiuto della voce, un tasto torna all'elenco (sulla stessa voce), ESC torna al menu con il cursore sull'ultima voce letta. Sotto il menu non compaiono più righe di aiuto.
   - **Cosa contiene:** al massimo **30 righe**, solo quando servono (decisione dell'utente, 2026-12-17: con 10 le spiegazioni erano troppo brevi, soprattutto la `Z`) con i punti essenziali (cosa fa, in che ordine, cosa chiede, dove scrive il risultato, cosa fare dopo) e, in fondo, il rimando alla regola completa. È un riassunto: la spiegazione completa resta nella regola (regola d'oro 6) e, se la regola cambia, l'aiuto si aggiorna con lei.
   - **Dove si scrive:** dentro `BAT\NAVIGATORE.ps1`, accanto alla voce (`Con-Aiuto <voce> <regola> <righe>`), così c'è anche su un PC nuovo, dove arriva solo il navigatore. Il generatore del master plan lo riporta in `NAVIGATORE_VOCI.md` (sezione **Aiuto delle voci**, con l'elenco delle voci senza aiuto o troppo lunghe) e a ogni rigenerazione dà un AVVISO per ogni voce senza aiuto, con l'aiuto vuoto o con più di 30 righe. Le righe stanno una per riga, `'testo',` (ammesse anche più stringhe sulla stessa riga); un aiuto lungo può stare in una variabile (`$AiutoZ`).
   - **Stato (2026-12-17):** costruiti elenco `?`, aiuti di tutte le voci (menu principale, sottomenu, cartelle) e controllo del generatore.

## Lista di chiusura di ogni modifica (decisa il 2026-12-14)
Vale per ogni modifica al navigatore (`BAT\NAVIGATORE.ps1`) o a uno script richiamato da una sua voce (salvataggio, HASH, git, master plan, ...). La modifica non è finita finché non sono fatti tutti e cinque i passi:
1. **Regola aggiornata:** la regola che descrive quel funzionamento (questo file, `PROCESSO.md` o un altro di `97_REGOLE`) si riscrive con il funzionamento di **adesso**, in un solo posto. La regola non diventa un diario: la storia va in `DONE.md`.
2. **Aiuto della voce aggiornato** (regola 8): le sue righe dicono ancora il vero, al massimo 30, con il rimando alla regola.
3. **Voce in `DONE.md`:** cosa è cambiato, perché (con la decisione dell'utente, se c'è) e quali prove sono state fatte.
4. **Master plan rigenerato** (menu `P`, voce 2) e **controllato**: la novità deve comparire nelle pagine generate (`NAVIGATORE_VOCI.md`, tabelle dei menu, pagina GIT E REPOSITORY).
5. **Messaggio finale all'utente:** quali regole sono state aggiornate e cosa non è stato provato.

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

## Avvio su un PC nuovo (ufficio, San Giorno, ...)
- **`NAVIGATORE_RUST.bat` basta da solo** (2026-12-14): nella cartella madre usa il suo `BAT\NAVIGATORE.ps1`; copiato in una cartella qualunque (per esempio Download) crea `C:\CASA\RUST_PROJECT\BAT` se manca, vi scarica da GitHub `NAVIGATORE.ps1`, `LUOGO_LOG.ps1` e `RICOSTRUISCI_DA_GITHUB.ps1` (prima in `.nuovo`, poi al posto del vecchio solo se lo scarico è riuscito) e avvia il navigatore di `C:\CASA\RUST_PROJECT`. Se `C:\CASA\RUST_PROJECT` è una copia git (casa) non scarica niente: lì i file si aggiornano solo con git. Da quel navigatore la voce `Z` ricostruisce tutto il progetto (`PROCESSO.md`, sezione Ricostruzione).
- **Aggiornamento da GitHub all'avvio** (decisione dell'utente, 2026-12-17: **CASA è l'origine di tutto**), subito dopo la scelta del luogo:

| Luogo | Cartella | All'avvio |
|---|---|---|
| CASA | qualunque | **niente**: si lavora qui, gli aggiornamenti partono da qui con SALVA SU GIT (scaricare sovrascriverebbe il lavoro non inviato) |
| UFFICIO, SANGIORNO, altro | copia git (dopo la `Z`) | **`git pull --ff-only` della sola radice** (dove sta `BAT`). Già aggiornata: si va dritti al menu. Aggiornata: commit prima e dopo, file cambiati e, se è cambiato il navigatore, "chiudilo e riaprilo" (lo script in esecuzione è quello vecchio). Modifiche locali, niente rete o storia diversa: git rifiuta, **nessun file toccato**, avviso a video |
| qualunque | senza git (PC nuovo) | lo scarico dei `.ps1` lo fa `NAVIGATORE_RUST.bat` prima di avviare il navigatore (punto sopra) |

  I macro si aggiornano con la voce `Z` o con il pull del menu `H`. Ogni esito va nel registro del navigatore (riga `AGGIORNA_AVVIO`). Con `-Tasti` (prova simulata) non si aggiorna.
- **Luogo del PC:** a ogni avvio (dal 2026-12-14) il navigatore chiede dove ci si trova: `C` CASA, `U` UFFICIO, `S` SANGIORNO, `A` un altro nome; ESC tiene il luogo attuale. Lo scrive in `LOG\LUOGO_<NOME_PC>.txt` (non va su git: ogni PC tiene il suo). Dal luogo vengono il nome del registro (`LOG\NAVIGATORE_CASA_LOG.MD`, `LOG\NAVIGATORE_UFFICIO_LOG.MD`, ...), quello del file dei salvataggi (`SALVATAGGIO_<LUOGO>_LOG.MD`) e il luogo delle voci HASH e `Z`, che non lo richiedono più. Il nome lo calcola solo `BAT\LUOGO_LOG.ps1` (un solo posto); per cambiare luogo: `BAT\LUOGO_LOG.ps1 -Imposta <LUOGO>`.

## Uso
- Menu a frecce. In cima il TITOLO del livello (livello 0 = generale), sotto il PERCORSO completo, in fondo i tasti. Su/Giù scelgono, Invio apre o esegue, `ESC` sale di un livello, `0` o Home torna sempre al generale, `Q` esce; nel generale ESC, `0` e `Q` escono. Livelli e micro si leggono dal disco: crescono da soli. Ogni voce torna al menu con un tasto (Invio o `0`); nessuna schermata blocca l'utente.
- **Aiuto delle voci:** tasto `?` in ogni menu (regola 8).
- Prova senza console: `-Tasti "Down,Enter,Esc"` (simula i tasti, non esegue le voci).
- **Conferma:** basta scegliere la voce e premere Invio (decisione dell'utente, 2026-12-12): l'interruttore `$ConfermaSI` all'inizio dello script è `$false`; con `$true` le voci che modificano file chiedono `SI`. Il push chiede sempre `SI` (`PROCESSO.md`, sezione Git). Le operazioni restano non distruttive (salvataggi incrementali, vecchi `.mdb` e `settings.json` salvati prima di sostituirli).
- La pagina master plan > SERVIZI > NAVIGATORE mostra le stesse voci in HTML, con il raccordo voce → file.

## Piano originale (fase F9)
Voci previste all'inizio, non ancora tutte costruite: `B` build di un crate o di un profilo, `X` esporta cliente, stampe e altri servizi (la `Z`, ricostruzione da GitHub, è costruita: `PROCESSO.md`, sezione Ricostruzione). Quando una si costruisce, si toglie da qui e compare in `NAVIGATORE_VOCI.md`.
