# DONE - attività eseguite (RUST_PROJECT)

Cronistoria **per argomento**: gli argomenti e il loro indice (regola, codice principale) sono nella tabella **Indice per argomento** di `CLAUDE.md`. Dentro ogni argomento le voci nuove in cima, con la data nel titolo. Le liste del vecchio progetto Access sono in `AA_ARCHIVIO_ACCESS\MSYS_ACCESS_2026-12-12\DONE_MSYS_ACCESS.md`.


## NAVIGATORE

### navigatore: avvio da una cartella qualunque e registro per luogo; diagnosi dello scarico in ufficio (2026-12-14)
- **Diagnosi ufficio** (registro dell'ufficio, riprodotto a casa con la voce `Z` in una cartella di prova): i 224 file scaricati da GitHub sono **identici** all'originale; i 126 mancanti sono tutti dei 13 micro che su GitHub non esistono ancora (`RUST_04_AUTO`, `04_IMU`, `04_SPES`, `04_TARI`, `04_ASSI`, `04_BOLL`, `04_LIBR`, `06_MANU`, `06_PATR`, e i 4 di `05_COND` non creati). Da qui la verifica HASH = 1 (DIFFERENZE, solo `MANCA QUI`) e il controllo del catalogo = 1 (solo avvisi, cartelle dei micro assenti). Nessun errore negli script.
- `NAVIGATORE_RUST.bat`: se non sta nella cartella madre crea `C:\CASA\RUST_PROJECT\BAT` e vi scarica da GitHub `NAVIGATORE.ps1`, `LUOGO_LOG.ps1`, `RICOSTRUISCI_DA_GITHUB.ps1` (mai su una copia git), poi avvia il navigatore. Provato in una cartella di prova (creazione, scarico, secondo avvio).
- Registro del navigatore per luogo: `LOG\NAVIGATORE_<LUOGO>_LOG.MD`, nome dato solo da `BAT\LUOGO_LOG.ps1` (luogo in `LOG\LUOGO_<PC>.txt`, chiesto al primo avvio); allineati navigatore, 8 script di `BAT`, `SALVATAGGIO_LOCALE_7ZIP.BAT`, `RICOSTRUISCI_DA_GITHUB.ps1`, `95_HASH\HASH_RUST.ps1` (con ripiego sul nome vecchio per le copie senza lo script). Voci HASH e `Z` usano il luogo del PC senza richiederlo. Registri esistenti rinominati (contenuto intatto): `NAVIGATORE_LOG.txt` → `NAVIGATORE_CASA_LOG.MD`, `NAVIGATORE_LOG_UFFICIO.txt` → `NAVIGATORE_UFFICIO_LOG.MD`. Regole: `NAVIGATORE.md` (sezione Avvio su un PC nuovo), `PROCESSO.md` (Log, Ricostruzione).

### navigatore: menu principale R = RUST (2026-12-13)
- Richiesta dell'utente: un menu principale RUST con le due voci di compilazione. Scelta dell'utente: nel navigatore (il master plan non puo' avviare programmi). Nuovo menu **`R` RUST**: voce 1 MASTER DEBUG, voce 2 MASTER RELEASE, tolte dal menu `C`, che diventa **COLLAUDO E CONTROLLI** (1 collaudo, 2 controllo livelli). Provato con tasti simulati (`-Tasti "R,Esc,C,Esc,Q"`): voci giuste, uscita con codice 0.
- Nuova regola 6 in `97_REGOLE\NAVIGATORE.md` (decisione dell'utente): il master plan contiene solo le istruzioni dei menu del navigatore e del master plan, non avvia nulla; ogni avvio parte dal navigatore.
- Istruzioni aggiornate (`97_REGOLE\NAVIGATORE.md`, `99_MASTER\CLAUDE.md`, `99_MASTER\TODO.md`, nota del generatore); master plan e `NAVIGATORE_VOCI.md` rigenerati, ESITO OK. Senza commit.

### navigatore: MASTER DEBUG e MASTER RELEASE separati (2026-12-13)
- Richiesta dell'utente: due voci separate, debug per controllare gli errori e release per la versione definitiva; la release, se non e' aggiornata, compila le ultime modifiche. Menu `C`: voce 2 **MASTER DEBUG**, voce 3 **MASTER RELEASE**; tolta la voce 5 (avvio automatico del piu' recente) e la funzione `Az-AvviaMaster` (principio 1).
- `Az-Compila`: compila solo se serve (cargo e' incrementale) e dice "nessuna modifica dall'ultima compilazione" o quanti crate ha compilato; se la compilazione fallisce il master non si avvia; niente piu' conferma per la release (finisce in pochi secondi se non ci sono modifiche).
- Provate le due voci: release ha compilato 17 crate rimasti indietro e avviato "MASTER RUST GENERALE - release"; debug "nessuna modifica" e avviato "- debug". Istruzioni aggiornate in `97_REGOLE\NAVIGATORE.md` (sezione Avvio del master, visibile nel master plan) e in `99_MASTER\CLAUDE.md`; master plan e `NAVIGATORE_VOCI.md` rigenerati, ESITO OK. Senza commit.

### spiegazione dell'avvio del master nelle regole del navigatore (2026-12-13)
- `97_REGOLE\NAVIGATORE.md`, sezione "Avvio del master e dei micro": tabella delle voci `C` 1, 2, 3, 5 (cosa fanno e quando usarle), tabella debug/release (file, com'e'), come la voce 5 sceglie l'eseguibile e l'avvertenza "dopo una modifica si ricompila". Prima c'era solo una riga.
- Pagina SERVIZI > NAVIGATORE del master plan: link alle regole e alla sezione sull'avvio; corretta l'indicazione vecchia in testa (`BAT\NAVIGATORE.bat`, "menu M voce 1" -> `NAVIGATORE_RUST.bat`, azione rapida `M` o menu `P` 1). Master plan rigenerato, ESITO OK. Senza commit.

### navigatore come punto di partenza: regole scritte e voci generate (2026-12-13)
- Richiesta dell'utente: il navigatore e' il punto centrale di ogni attivita' (sviluppata o in sviluppo), ogni attivita' in un solo posto, regole scritte cosi' Claude non deve leggere il codice `.ps1`; da fare in TODO, fatto in DONE come cronistoria.
- Nuovo `97_REGOLE\NAVIGATORE.md` (regole: ogni attivita' ha una voce, un solo posto per attivita', cosa c'e' si legge nel file generato, sviluppo e uso separati, avvio del master e dei micro); la sezione Navigatore di `PROCESSO.md` e' diventata un rimando (regola 6). Riga nuova nella tabella "Dove si trova la regola" di `CLAUDE.md`. Il rimando di `DIPENDENZE.md` a `NAVIGATORE.md`, che prima non esisteva, ora funziona.
- `genera_master_plan.py` scrive anche `97_REGOLE\NAVIGATORE_VOCI.md` (generato, non si modifica a mano): menu principale e tabella di tutte le voci con file, programmi, conferma e log. Si scrive solo se cambia; corretto l'ordine delle funzioni visitate (prima cambiava a ogni esecuzione per l'ordine casuale dei `set`). Provato: tre generazioni, il file si scrive solo la prima; ESITO OK, 0 avvisi.
- Navigatore: tolte le azioni rapide `D` e `R` del menu principale (duplicati): debug e release solo nel menu `C`, voci 2 e 3. Aggiornati i rimandi in `99_MASTER\CLAUDE.md` e `TODO.md` e due rimandi vecchi in `PROCESSO.md` (voce `T` -> menu `P` 2, voce `8` -> menu `G` 2). Senza commit.

### navigatore: avvio del master in release e compilazione visibile (2026-12-13)
- Segnalato dall'utente: dopo la compilazione release il master non partiva, e la shell non mostrava l'avanzamento. Causa: `Az-Compila` avviava il master solo in debug (`-not $rel`) e catturava tutto l'output di cargo con `Out-String`, mostrandolo solo alla fine (e solo in caso di errore). L'eseguibile release in se' funzionava (provato: resta aperto).
- Corretto in `BAT\NAVIGATORE.ps1`: ogni riga di cargo compare subito a video (e va comunque nel log `LOG\COMPILA`); dopo la compilazione si avvia il master del profilo compilato (debug o release); la voce `C` 5 avvia il master piu' recente tra debug e release e dice quale. Anche il collaudo (`fmt`, `clippy`, `test`) mostra le righe di cargo in diretta: la lettura e' in una sola funzione `Esegui-Cargo`, usata da collaudo e compilazione. Sintassi controllata; provati la compilazione release (codice 0) e il collaudo completo (ESITO OK, log in `LOG\COLLAUDO`). Senza commit.

### navigatore unico nella cartella madre (2026-12-12)
- Un solo ingresso: `NAVIGATORE_RUST.bat` nella radice avvia direttamente `BAT\NAVIGATORE.ps1` (passa anche i parametri, per esempio `-Tasti`). `BAT\NAVIGATORE_RUST_PROJECT.bat` e' stato mandato nel cestino: le sue funzioni sono riunite nel bat della radice. Il motore `NAVIGATORE.ps1` resta in `BAT`, tra gli script di servizio.
- Riferimenti aggiornati in `PROCESSO.md`, `README_RUST_PROJECT.MD`, `NAVIGATORE.ps1` e `genera_master_plan.py`; master plan rigenerato (ESITO OK, 0 avvisi). Provato con `NAVIGATORE_RUST.bat -Tasti Esc`.

### pulizie dopo la rimozione del vecchio navigatore Access (2026-12-12)
- Tolto a mano dall'utente `NAVIGATORE_N01_PRINCIPALE.bat`. Aggiornati `.gitignore` (riga tolta), `TODO.md`, `CLAUDE.md`, `README_RUST_PROJECT.MD` e il commento di `NAVIGATORE_RUST.bat`. Resta `MSYS_COMANDI.txt` (con la sua riga di ignore). `PIANO_PROGETTO_RUST.md` non toccato: descrive la situazione di partenza.

### navigatore: tutto con le frecce e menu in due colonne (2026-12-12)
- Nuova funzione `Scegli-Lista` (Su/Giu, Invio, ESC o Q annulla) al posto delle domande scritte per: repository di commit/push/pull/init/origin (tutto l'albero, radice o una cartella), livello del master plan (voce `P9`), luogo della verifica hash. Restano da scrivere a mano solo i testi liberi (messaggio del commit, account GitHub, percorso del `.mdb`, codice del micro). Nel menu SALVA CARTELLE anche `Q` torna indietro.
- **Due colonne** nel menu principale e nei sottomenu quando la finestra e' larga almeno 100 colonne: Sinistra/Destra cambiano colonna, Su/Giu scorrono, il testo intero della voce scelta e' sotto la lista (le celle lunghe finiscono con `...`). Le viste delle cartelle restano a una colonna. Provato con i tasti simulati; non in console vera.

### navigatore: intestazione grafica (2026-12-12)
- Riquadro di asterischi a tutta larghezza (60-118 colonne) con titolo e versione, `CARTELLA:` e `LOG:` ciascuno su una riga propria; i percorsi lunghi si accorciano al centro (`...`) cosi' non vanno mai a capo; riga di asterischi anche sotto l'elenco. Provato a video con i tasti simulati; non in console vera.

### navigatore: menu MASTER PLAN completo e lanciatore nella radice (2026-12-12)
- La schermata "NAVIGATORE MSYS UNICO ... solo Z e A" arrivava dal **vecchio** `NAVIGATORE_N01_PRINCIPALE.bat` (Access) nella radice, non dal nuovo. Aggiunto `NAVIGATORE_RUST.bat` nella radice (avvia `BAT\NAVIGATORE.ps1`); il vecchio non e' stato toccato.
- Menu `P` MASTER PLAN: 1 generale (con aggiornamento automatico), 2 rigenera, 3 NAVIGATORE, nuove 4 TODO, 5 DONE, 6 CLAUDE (regole e menu), 7 PIANO, 8 CATALOGO, 9 master plan di un solo livello (chiede il livello). Provato: sintassi e menu a video; apertura nel browser non provata.

### navigatore: azioni rapide M D R e menu H GITHUB (2026-12-12)
- Controllo delle voci richieste: dopo la riorganizzazione in sottomenu mancavano **M, D, R come azioni a una lettera**. Ora il menu principale ha `AZIONI RAPIDE`: `M` avvio master plan, `D` debug, `R` release; il sottomenu del master plan e' passato da `M` a `P`. Gli stessi comandi restano anche nei sottomenu (`P 1`, `C 2`, `C 3`).
- Nuovo menu `H` GITHUB e `BAT\GITHUB_PIANO.ps1` (sola lettura): elenca le 22 repository previste `RUST_<NN>_<COD>` dal catalogo (macro e micro) e controlla i prerequisiti; oggi mancano `gh` (GitHub CLI), il `remote` e i commit. La voce 3 "crea o aggiorna le repository separate" e' **non costruita**: nessuna repository GitHub e' stata creata.
- Idea 08 dell'utente (repository separate per macro e micro): parere dato, **decisione D3 ancora aperta**. Proposta: repository unica come fonte + repository separate in sola lettura con `git subtree split`.
- Provato con tasti simulati (`d`, `m`, `r`, `p`, `h`) e leggendo la pagina SERVIZI > NAVIGATORE rigenerata; `GITHUB_PIANO.ps1` eseguito davvero (esito 1: prerequisiti mancanti). Trovato e corretto: `git rev-list` senza commit scrive su stderr e PowerShell 5.1 lo trattava come errore.

### navigatore: nei menu basta Invio, niente SI (2026-12-12)
- Su richiesta dell'utente la conferma `SI` e' **disattivata** con un interruttore, `$ConfermaSI = $false` all'inizio di `BAT\NAVIGATORE.ps1`: `Chiedi-SI` stampa il messaggio e prosegue. Per riaccenderla basta `$true`. Vale per tutte le voci (release, raccordi, ricrea `.mdb`, profili WT, salvataggi, nuovo micro). Tolto "(chiede SI)" dal testo della voce release.
- Conseguenze da sapere: `Invio` sulla RELEASE avvia subito la compilazione completa; **Nuovo micro** mostra l'anteprima e poi crea subito la cartella, senza fermarsi tra i due passi; la regola 9 di `CLAUDE.md` (push solo con `SI`) riguarda git e non e' toccata.
- Pagina SERVIZI > NAVIGATORE: legge l'interruttore dallo script, dice che basta Invio e mostra la colonna "Conferma SI (disattivata)". Provato: `Chiedi-SI` restituisce `True` senza input con `$false`, `False` con `$true` e stdin vuoto; pagina rigenerata. Non provato in console vera.

### navigatore riorganizzato in menu principale e sottomenu (2026-12-12)
- `BAT\NAVIGATORE.ps1`: il menu generale piatto (15 voci) e' diventato un **menu principale a lettere** (maiuscole o minuscole), ognuna apre un **sottomenu** con voci numerate: `M` MASTER PLAN (1 avvia/aggiorna, 2 rigenera, 3 pagina NAVIGATORE), `C` COLLAUDO E COMPILAZIONE (1 collaudo, 2 debug, 3 release, 4 controlla livelli = nuovo collegamento a `CONTROLLA_LIVELLI.ps1`), `K` CATALOGO E MICRO, `S` SALVATAGGI, `G` GIT, CLAUDE E AMBIENTE, `L` LIVELLI E CARTELLE (la navigazione per cartelle di prima), `Q` ESCI.
- Uscita da un sottomenu: **ESC, `0` o la voce finale `0 ESCI`** tornano al menu principale; dal menu principale ESC o `Q` chiudono. Dalle cartelle `0`/Home tornano al menu principale. Il numero di LIVELLO nelle cartelle e' rimasto quello di prima (lista delle cartelle = 0, `02_BASE` = 1).
- **Cambiano i tasti di prima:** `1 3 4 5 6 7 8 9 L T D R Z` della radice non esistono piu' come tasti diretti: ora si preme prima la lettera del menu (per esempio `C` poi `2` per il debug). Dentro le cartelle i tasti sono invariati (`C S M E K D R N`).
- Pagina **SERVIZI > NAVIGATORE** del master plan riscritta: ora legge `Macro`/`Voci-Macro` e produce una tabella per ogni menu.
- Provato con tasti simulati (apertura con `m` minuscola, voce con Invio, ESC, `0`, `L` con cartelle, `K`, `Q`) e con la pagina generata; le voci non vengono eseguite in simulazione. **Non provato in console vera** (frecce, tasti reali). Copia dello script di prima: `SALVATAGGI\NAVIGATORE.ps1.prima_menu_2026_12_12.bak`.

### navigatore: avviso di rigenerazione, D debug, R release (2026-12-12)
- `M`: se rigenera, avvisa in giallo con il numero di file piu recenti e l'ultimo modificato (`>>> MASTER PLAN DA AGGIORNARE ...`).
- Nuove voci del menu generale: `D` = `cargo build --workspace` (debug; avvia `98_TARGET\debug\master.exe` se esiste), `R` = `cargo build --workspace --release` con conferma `SI`. Log in `LOG\COMPILA\CMP_<profilo>_<data>_LOG.txt`; a fine compilazione elenca gli `.exe` prodotti.
- Provato: avviso di `M` (con HTML datato di un giorno) e `D` reale (compilato OK, log scritto). **`R` non eseguita** (release completa). Per ora nessun `.exe`: il master (F8) non esiste, `D` e `R` compilano solo le librerie.

### voce M "AVVIO MASTER PLAN" nel navigatore principale (2026-12-12)
- Nel menu generale `BAT\NAVIGATORE.ps1` nuova voce `M` in cima: apre `MASTER_PLAN.html` (lo genera se manca). `T` resta per rigenerare e aprire. Dentro le cartelle `M` apre la pagina di quella cartella; tolta l'esclusione di `98_TARGET`, ora ha la sua pagina. `M` ora **si aggiorna da sola**: se un `.md` (esclusi `src`, `target`, `TEMPLATE_MICRO`, `98_TARGET` e il README personale), il catalogo, il generatore, il modello o le parole chiave sono piu recenti dell'HTML, lo rigenera prima di aprirlo; `T` forza la rigenerazione. Provata la funzione con `Start-Process` finto: HTML aggiornato -> apre senza rigenerare; HTML piu vecchio -> rigenera e apre (anche con `#04_CASA`). L'apertura vera del browser non e' stata eseguita.

### navigatore a frecce e profili di Windows Terminal (2026-12-12)
- `BAT\NAVIGATORE.ps1` (+ `NAVIGATORE_RUST_PROJECT.bat`): titolo del livello, percorso completo, voci generali con numeri e lettere, cartelle e micro a frecce (letti dal disco), `ESC` su di un livello, `0`/Home al generale, `Q` esce. Voci: collaudo, salvataggio, controllo catalogo, raccordi, `.mdb`, nuovo micro, Claude, profili WT, git, log; `T` master plan e `Z` ricostruzione da GitHub annunciate come non costruite. Collaudato con tasti simulati (`-Tasti`) fino al livello 3; **non provato in una console interattiva reale** (frecce vere, esecuzione delle voci, apertura delle schede).
- `BAT\AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1` riscritto: 14 profili `RUST ...` generati dal disco (radice `RUST_PROJECT`, un livello ciascuno e `BAT`), scritti in `settings.json` con backup (`settings.json.bak-2026-12-12_13-24-17`). `AVVIA_CLAUDE_RUST_PROJECT.bat` accetta livello e cartella. Gli 7 profili `ACCESS ...` non sono stati toccati. Le due versioni precedenti dei file dell'utente sono sostituite.


## SALVATAGGI E LOG

### salvataggio: blocco HASH staccato e breve nel file del giro (2026-12-14)
- Prova dell'utente con T (23:17), dopo aver riaperto il navigatore: la riga HASH c'è. Al giro delle 23:11 mancava perché il navigatore era aperto dalle 22:50, prima della modifica.
- Richiesta dell'utente (solo impaginazione, un solo calcolo): nelle attività e in cima al riepilogo l'esito HASH è ora un blocco breve tra due separatori `____`, `HASH = OK   (impronta prima del giro, 351 file)`. Il valore dell'impronta e il percorso del log restano solo nel registro (riga `HASH prima del giro`). Provato con una cartella e `HASH0`.

### salvataggio: file del giro SALVATAGGIO_<LUOGO>_LOG.MD, separatori nel registro, luogo chiesto all'avvio (2026-12-14)
- Il salvataggio collettivo delle 22:26 era pulito: 16 cartelle con 0 avvisi e 0 errori, HASH OK. Il "1 errore, 2 avvisi" visto era la **legenda** della riga finale del bat (`Codice piu' alto: 0  (0 OK, 1 avvisi, 2 errore)`), letta come un risultato: ora la riga dice `ESITO DEL GIRO: OK: nessun avviso e nessun errore` (o avvisi / errore).
- `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` (versione 2026.12.14-b): ogni chiamata è un giro (una cartella, `A` o un elenco di cartelle); il giro riscrive da zero `LOG\SALVATAGGI_LOCALI\SALVATAGGIO_<LUOGO>_LOG.MD` (a casa `SALVATAGGIO_CASA_LOG.MD`) con separatore, data `2026 12 14`, attività e in fondo il riepilogo con `ESITO DEL GIRO`, e lo apre nel Blocco note. Nel registro `NAVIGATORE_<LUOGO>_LOG.MD` (sempre in aggiunta) ogni giro comincia con un separatore `=====` e la data e finisce con l'esito. Tolta la variabile `SALV_GIRO`. Decisioni dell'utente: niente riscrittura del registro (regola d'oro 7), file del giro separato.
- Test dell'utente dal navigatore (tasto `T`, 22:50): 16 cartelle OK, file del giro corretto. Ritocchi: il separatore dice `A (tutte le cartelle 01-99 una per una e la radice)`; l'esito dell'impronta HASH (tasto `T`) entra nelle attività, nel riepilogo e nell'esito del giro (opzione del bat `HASH0`/`HASH1`/`HASH2`); provato.
- Regola nuova in `97_REGOLE\PROCESSO.md`, sezione Salvataggi locali: **file liberi della cartella madre**. Nel salvataggio vanno tutti nell'archivio `SALVATAGGI\RADICE_Backup\...GE614`, anche nel giro `A`. Su GitHub vanno solo con commit e push, nella repository `RUST_PROJECT`, tranne gli esclusi da `.gitignore` (elenco al 2026-12-14). Corretto `README_RUST_PROJECT.MD`, che parlava ancora di "archivio Access" nella radice. Master plan rigenerato: la regola compare nella pagina GIT E REPOSITORY e le regole del navigatore (luogo a ogni avvio, voce `L`) sono aggiornate.
- Regola nuova in `97_REGOLE\NAVIGATORE.md`: **lista di chiusura di ogni modifica**, cioè regola aggiornata, voce in DONE, master plan rigenerato e controllato, messaggio finale (decisione dell'utente).
- Navigatore: la selezione multipla chiama il bat una volta sola con l'elenco; il bat apre il file del giro; tasto `L` = file del giro a colori. A ogni avvio chiede il luogo (`C` CASA, `U` UFFICIO, `S` SANGIORNO, `A` altro; ESC tiene quello attuale). Regole: `PROCESSO.md` (Log), `NAVIGATORE.md` (Luogo del PC).
- Provati: selezione di due cartelle (con una cartella MDB), giro `A` completo (16 cartelle OK), nome sbagliato (riga `ESITO: ERRORE`, codice 2; resta nel registro come prova). Non provati: la scelta del luogo all'avvio e l'apertura del Blocco note dal navigatore (li prova l'utente). In `LOG\SALVATAGGI_LOCALI` restano due file delle prove intermedie (`ULTIMO_SALVATAGGIO.txt`, `ULTIMO_SALVATAGGIO_CASA_LOG.txt`): nel cestino a mano.

### salvataggio separato dei progetti Access (2026-12-13)
- Richiesta dell'utente: i progetti Access sono grandi e non devono gonfiare ogni salvataggio giornaliero. `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` (versione 2026.12.13-a): `RADICE` non salva più la cartella `ACCESS` ma solo i suoi file liberi (registro, `.gitignore`); `TUTTO` la esclude; nuovi parametri `ACCESS\<cartella>` (un progetto, archivio `SALVATAGGI\ACCESS_<cartella>_Backup\...`) e `ACCESS` (tutta); controlli sul nome (vuoto, sottocartella non diretta, cartella inesistente → errore, codice 2); i progetti Access anche nel menu console del bat.
- Navigatore, menu `S`, SALVA CARTELLE: le righe `ACCESS\<cartella>` con la data dell'ultimo salvataggio, da spuntare e salvare con `G`; `T` (tutti) e `U` non le includono, e i testi lo dicono.
- Provato su una copia di prova: archivio di `ACCESS\04_CASA` con solo il suo `.mdb`; `RADICE` con il registro e senza database (0 avvisi con `.git` e `.cargo` presenti); `TUTTO` senza `ACCESS`; i tre errori di nome. Navigatore simulato: la riga `ACCESS\04_CASA` compare. Regole in `97_REGOLE\PROCESSO.md` (Salvataggi locali) e `ACCESS.md`.

### menu S SALVA CARTELLE a sottomenu con selezione (2026-12-12)
- Voce `S` del generale apre il sottomenu: `T` tutti (ogni cartella e la radice), `U` tutto in un archivio, `R` radice, `C` console del bat, `V` SALVATAGGI, `L` ultimo log; lista delle cartelle con Spazio per spuntare e `G` per salvare le spuntate (un solo `SI`), `X` toglie le spunte; **Invio o ESC tornano al menu principale**.
- Il bat apriva il log in Notepad e, con il pipe verso `Out-Host`, bloccava il navigatore: ora il navigatore passa `NOOPEN`.
- Provato: sottomenu con tasti simulati (spunta 06_LLPP e 07_PRES, T, Invio); salvataggio multiplo reale di 50_SQLI e BAT: tutte OK. Non provati in console vera: frecce, Spazio, `C` e `V`.

### console salva cartelle nel navigatore (2026-12-12)
- Nel menu SALVA CARTELLE (voce `2`) nuova voce `C`: apre la console interattiva di `SALVATAGGIO_LOCALE_7ZIP.BAT` (il suo menu T/R/A/numeri). Provato solo il menu del bat con uscita simulata; la voce `C` dal navigatore non e' stata eseguita (solo analisi sintattica).

### cartella ACCESS e SALVA CARTELLE nel navigatore (2026-12-12)
- `ACCESS` (creata dall'utente) e' una cartella libera fuori da git, solo nei salvataggi locali, per i progetti Access da costruire (`ACCESS\CLAUDE.md`). `.gitignore`, `Cargo.toml` (exclude), bat di salvataggio, navigatore, generatore del master plan e documenti aggiornati; il bat salva `ACCESS` con la voce `RADICE`.
- `AA_ARCHIVIO_ACCESS` **non cancellata** (regola 7: gli archivi si mandano nel cestino a mano): lo spostamento in `SALVATAGGI\ARCHIVIO_ACCESS_MSYS_2026-12-12` e' stato negato perche' Sublime tiene aperta la cartella; resta da fare a mano. Il suo contenuto e' nel salvataggio `RADICE_Backup_2026_12_12`. Finche' resta, `.gitignore` la esclude ancora.
- Navigatore: voce `2` = menu SALVA CARTELLE (collettivo `A`, `T` tutto, `R` radice con cartelle e file liberi; una cartella alla volta con l'ultimo salvataggio a fianco; `V` apre SALVATAGGI, `L` ultimo log). Usa `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT`, adattamento del bat originale `ZIP_7ZIP_INCREMENTALE_{CRIPTA+DECODIFICA_INTERNO}.BAT` (che resta intatto). Provata la voce di `97_REGOLE` con `SI` in ingresso (ESITO OK, log corretto); l'output dei comandi ora e' visibile (prima il navigatore lo catturava) e il nome tra virgolette non finisce piu' nei log.

### salvataggio locale (2026-12-12)
- `23_BAT\SALVATAGGIO_LOCALE_7ZIP.BAT`: archivio 7z incrementale giornaliero in `AA_SALVATAGGI` (fuori da git), `.zip` rinominato `.GE614` e viceversa, log per esecuzione in `24_LOG\SALVATAGGI_LOCALI`, righe STATO ed ESITO, codice di uscita 0/1/2. Il modello Access resta in `23_BAT` com'e'.
- Provato due volte (creazione, poi aggiornamento incrementale): esito OK, `7z t` sull'archivio `.GE614` rinominato: tutto a posto.
- Errore trovato e corretto durante la prova: nei messaggi `->` era letto da cmd come reindirizzamento e aveva sovrascritto l'archivio di prova e creato due file sparsi (`.zip)`, `.GE614)`); rimossi (erano miei, contenevano solo righe di log). Il log del primo giro (12:07:00) resta in `24_LOG`.


## GIT E GITHUB

### micro dentro la repository del loro macro: D3 rivista (2026-12-16)
- Richiesta dell'utente: le cartelle dei micro di `04_CASA` (e lo stesso per `06_LLPP` e gli altri) vanno su GitHub **con il loro macro**, nei salvataggi, nei commit, nei push e nei pull. Decisione D3 rivista: **una repository per macro, con dentro i suoi micro**, più la radice e i servizi (principio 1: niente repository dei micro da creare su GitHub). Regola in `97_REGOLE\PROCESSO.md`, sezione Git; piano sez. 8 e 11.
- `BAT\GIT_REPOSITORY.ps1`: repository solo per le righe del catalogo senza padre; il `.gitignore` dei macro non esclude più le cartelle dei micro; un micro scelto da solo (`-Cartella 04_CASA\04_TARI`) lavora sulla repository del macro con stato, commit e report limitati alla sua cartella (push e pull: tutta la repository); il commit rifiuta se un micro ha ancora un suo `.git`. Azione nuova **`Unisci`** (navigatore, menu `H`, voce `U`).
- Unione fatta: i `.git` di 9 micro (`04_AUTO`, `04_ASSI`, `04_BOLL`, `04_LIBR`, `04_IMU`, `04_SPES`, `04_TARI`, `06_MANU`, `06_PATR`, 5 commit ciascuno, nessuno su GitHub) **spostati, non cancellati** in `SALVATAGGI\GIT_MICRO_Backup\GIT_MICRO_Backup_2026_12_16\`, con il loro `.gitignore` generato. Ora `RUST_04_CASA` ha 92 file nuovi dei micro e `RUST_06_LLPP` 27 (solo sorgenti, `.md`, bat e progetti Sublime). **Commit e push non fatti**: aspettano la richiesta dell'utente (`TODO.md`).
- Adattati: `GENERA_BAT_GIT.ps1` (i bat dei micro restano, con descrizione e repository del macro; rigenerati), `RICOSTRUISCI_DA_GITHUB.ps1` (voce `Z`: scarica solo i macro), `GITHUB_PIANO.ps1` (macro con l'elenco dei micro dentro; segnala un micro da unire), `NAVIGATORE.ps1` (menu `H`: testi, voce `U`, elenco dei soli macro e servizi), `genera_master_plan.py` (catalogo: colonna "dentro `RUST_04_CASA`"; pagina GIT E REPOSITORY con i soli macro). Salvataggi e file hash non cambiano: leggono i `.git` che ci sono su disco.
- Provati: `Stato -Tutte` e `Stato -Cartella 04_CASA\04_TARI`, `Unisci -Tutte` (esito OK), `GENERA_BAT_GIT.ps1` (OK), `GITHUB_PIANO.ps1`, analisi della sintassi degli script modificati. Non provati: SALVA dopo l'unione, bat di un micro, voce `Z`.

### SALVA SU GIT: commit e push del 2026-12-14 e riepilogo GIT_<LUOGO>_LOG.MD che si apre alla fine (2026-12-14)
- Commit e push dell'utente alle 23:27 (messaggio "2026/12/14 SISTEMAZIONE DEL NAVIGATORE"): `RUST_PROJECT` c73f880 (10 file), `RUST_01_MASTER_PLAN` 428436a (il generatore), `RUST_95_HASH` 2c4df2c (impronta rigenerata alle 23:27:26). Push OK per tutte e tre, 0 errori. Gli avvisi sono quelli noti: 4 micro di `05_COND` senza repository, 9 repository da creare su GitHub. Su GitHub ora c'è anche `BAT\LUOGO_LOG.ps1`, quindi è chiusa l'attiva "navigatore in ufficio".
- Richiesta dell'utente: SALVA SU GIT non mostrava una stampa finale. Ora `BAT\GIT_REPOSITORY.ps1` (azione Salva) raccoglie l'esito di commit e push per ogni repository, riscrive `LOG\GIT\GIT_<LUOGO>_LOG.MD` (a casa `GIT_CASA_LOG.MD`) e lo apre nel Blocco note. Non lo apre con `-SiPush`, l'opzione delle prove. Regola in `PROCESSO.md` (Git).
- Provato sull'albero vero senza messaggio e senza `SI`, quindi senza commit né push: tabella con 13 saltate, "niente da fare (14)", avvisi in fondo, esito 1. Sintassi controllata.
- **Prima prova vera dell'utente** (23:36): salvataggio T delle 23:34 con HASH OK e 16 cartelle OK; poi SALVA SU GIT con T. `RUST_PROJECT` 9fdcc97 (4 file) e `RUST_95_HASH` 4bf1201 con push OK, 0 errori; `GIT_CASA_LOG.MD` si è aperto da solo. Le tre repository di servizio toccate stasera sono allineate con GitHub e senza modifiche.

### voce Z: ricostruzione da GitHub in C:\CASA\RUST_PROJECT_NUOVA (2026-12-13)
- Richiesta dell'utente, sul modello della voce `Z` del navigatore MSYS (`RICOSTRUISCI_LIVELLI.ps1`): nuovo `BAT\RICOSTRUISCI_DA_GITHUB.ps1`, azione rapida **`Z`** del menu principale (chiede il luogo per l'impronta, poi `SI`). Destinazione sempre `C:\CASA\RUST_PROJECT_NUOVA`, ovunque stia il navigatore; la copia in uso non si tocca. Radice, poi servizi (`03_CODICI` per primo), poi catalogo dai macro ai micro: clone se manca, `pull --ff-only` se c'e', errore se piena senza `.git`, avviso se non esiste su GitHub. Controlli: membri del workspace, `egui_custom`, impronta hash. Sostituzione con `_OLD` solo a mano (istruzioni a video). Tolta la vecchia voce `G` 5 "non costruita" (ATTIVITA CLAUDE passa a `G` 5).
- Prova vera da GitHub in una cartella di prova: 14 repository clonate, 13 non su GitHub saltate con avviso, 0 errori di clone; il controllo ha trovato 12 membri del workspace mancanti (i micro non su GitHub e `08_LOTT`, `50_SQLI`, `96_LIB` ancora vuote), `egui_custom` assente accanto alla copia di prova e le differenze di impronta delle modifiche non ancora inviate. Seconda esecuzione: pull di tutte; cartella piena senza `.git`: si ferma e non tocca nulla. Regole in `PROCESSO.md` (sezione Ricostruzione), master plan e `NAVIGATORE_VOCI.md` rigenerati (ESITO OK).

### GIT: il commit attiva anche il push; micro sempre compresi (2026-12-13)
- Richiesta dell'utente: segnalare nel navigatore e nelle regole che il commit collettivo attiva anche il push, e includere i micro. Menu `H`: titolo "il commit attiva anche il push (con SI); micro compresi", voce 1 **SALVA SU GIT = COMMIT + PUSH**.
- `GIT_REPOSITORY.ps1` (push): una repository senza origin si collega da sola con l'account di `RUST_PROJECT`; al primo invio si controlla che esista su GitHub (`ls-remote`); quelle che mancano si elencano alla fine con il loro bat `GIT_<COD>_7_CREA_GITHUB.BAT`, e il push delle altre continua. Navigatore: una repository non collegata con commit conta "da inviare". Regola in `PROCESSO.md` (sezione Git).
- Prova su un albero di prova: 4 commit, 4 origin collegati da soli, `TARI` (assente sul remoto) elencata con il suo bat, 3 push OK. Master plan rigenerato (ESITO OK).

### SALVATAGGI: su GitHub solo il .gitignore (2026-12-13)
- Decisione dell'utente: dalla cartella `SALVATAGGI` va su GitHub **solo il `.gitignore`** (`*` e `!.gitignore`), nessun altro file. Tolto `!LEGGIMI.md`; `LEGGIMI.md` tolto da git con `git rm --cached` (resta sul PC, regola 7); la spiegazione della cartella ora sta nel commento del `.gitignore`. Controllato con `git check-ignore`: cartelle `*_Backup`, archivi `.GE614`, liste, `.bak`, `a.txt` e `LEGGIMI.md` bloccati, passa solo `.gitignore`. Regola in `PROCESSO.md` (sezione Git). Va su GitHub con il prossimo SALVA della radice.
- Stessa decisione per `ACCESS` e `98_TARGET` (`LEGGIMI.md` tolti da git, restano sul PC): ora tutte e quattro le cartelle locali mandano su GitHub solo il `.gitignore`; regola di `PROCESSO.md` riscritta come regola unica.
- Stessa decisione per `LOG`: su GitHub solo il `.gitignore` (tutto il resto escluso, sottocartelle e `NAVIGATORE_LOG.txt` compresi); `LOG\LEGGIMI.md` tolto da git e lasciato sul PC, spiegazione nel commento del `.gitignore`.
- Controllo delle repository su GitHub: le 12 con contenuto sono tutte su `main`; `RUST_08_LOTT`, `RUST_50_SQLI`, `RUST_96_LIB` vuote e ora collegate (origin impostato); `RUST_20_UTIL`, `RUST_97_REGOLE`, `RUST_98_TARGET`, `RUST_ACCESS`, `RUST_BAT`, `RUST_LOG`, `RUST_SALVATAGGI` vuote e non usate (decisione del 2026-12-13: cartelle nella radice), da cancellare a mano se non servono; mancano i 9 micro.

### bat git in ogni cartella, agganciati al navigatore (2026-12-13)
- Richiesta dell'utente, sul modello dei bat di `MSys_DF02` (`git_COMMIT`, `git_PUSH`, `git_PULL`, `git_STATUS`, `git_OpenGitHub`, collettivo): bat per ogni cartella, adattati per codice e nome, e integrati nel navigatore. Fatti **generati e senza logica**, per non copiare il codice (principi 1, 2 e 4): ogni bat è di 5 righe e richiama `BAT\GIT_REPOSITORY.ps1` con la sua cartella.
- Nuovo `BAT\GENERA_BAT_GIT.ps1`: in 22 cartelle (macro, micro, servizi 01, 03, 95, 99; i 4 micro di `05_COND` non esistono ancora) scrive 7 bat `GIT_<COD>_<N>_<ATTIVITA>.BAT` (154 bat): STATO, SALVA, PULL, REPORT_COMMIT, REPORT_PUSH, APRI_GITHUB, CREA_GITHUB. Riscrive solo se cambiano; un bat non più generato si segnala e non si cancella (regola 7). Richiamato anche da `NUOVO_MICRO.ps1`.
- `GIT_REPOSITORY.ps1`: azioni `Crea` (Inizializza + origin + pagina `github.com/new` con il nome già scritto per le repository mai inviate) e `GitHub` (apre la pagina dall'origin); `-Chiedi` (Salva chiede il messaggio solo se ci sono modifiche); per Remote, se manca l'account, si prende dall'origin di `RUST_PROJECT`.
- Navigatore: dentro una cartella voce **`G` GIT di questa cartella** (elenco dei bat con la loro descrizione, si lancia quello scelto; con `NAVIGATORE_RUST` il bat non fa la sua pausa); menu `H` voce **`B`** rigenera i bat. Regole in `PROCESSO.md` (sezione Git) e in `NAVIGATORE.md` (regola 2, eccezione della voce `G`).
- Prove: albero di prova con remote locali: SALVA di `04_AUTO` da cmd ha chiesto il messaggio, fatto 2 commit (con il micro `04_ASSI`) e 2 push dopo SI; STATO, REPORT_COMMIT, CREA (repository già inviate: nessuna pagina aperta), APRI (origin non GitHub: avviso). Voce `G` provata su `04_TARI` (elenco e STATO). `CONTROLLA_LIVELLI`: solo gli avvisi e l'errore già noti (`20_UTIL`, micro di `05_COND`); master plan ESITO OK. Prova a video da fare. Senza commit.

### navigatore: menu H, REPORT COMMIT e REPORT PUSH collettivi (2026-12-13)
- Richiesta dell'utente: nel navigatore mancavano il report dei commit collettivi e quello dei push collettivi. Nuove voci del menu `H`: **4 REPORT COMMIT** e **5 REPORT PUSH** (le voci GitHub passano a 6-8, HASH a 9 e A).
- `BAT\GIT_REPOSITORY.ps1`, azioni `ReportCommit` e `ReportPush` (opzione `-Quanti`, 15 gruppi): dati presi da git, valgono anche per i salvataggi passati. Commit raggruppati per messaggio e giorno, con ogni repository e il suo codice; push dal registro del ramo remoto (`update by push`), raggruppati se a meno di 5 minuti, con i commit inviati e l'ultimo commit per repository. COLLETTIVO = più repository, SINGOLO = una. Il report resta anche in `LOG\GIT`.
- Provati sulle repository vere: commit "PRIMO GIT 2026 12 13" = COLLETTIVO 22 repository; push del 13/12 18:28 = COLLETTIVO 10 repository, quello del 12/12 17:55 = 8. Navigatore provato con tasti simulati (`H`), regole in `PROCESSO.md`, master plan e `NAVIGATORE_VOCI.md` rigenerati (ESITO OK). Senza commit.

### navigatore: menu H, voce unica SALVA SU GIT per progetto o T = tutti (2026-12-13)
- Difetto segnalato dall'utente: il menu del commit collettivo e individuale non era chiaro né utile. Cause: l'elenco mostrava solo percorsi in ordine alfabetico, senza stato; scegliendo un macro si salvava solo la sua repository e non i micro; commit e push erano due giri separati.
- Decisioni dell'utente: **progetto = macro con tutti i micro sotto**; **commit e push in un solo passo**, con il push solo se si scrive `SI` (senza `SI` restano i commit locali).
- `BAT\NAVIGATORE.ps1`: elenco ad albero (micro rientrati sotto il macro) con lo stato di ogni repository (modifiche, commit da inviare, non collegata a GitHub, a posto) e la riga `[T] TUTTI` con i totali; se non c'è niente da salvare lo dice e non chiede il messaggio; senza modifiche ma con commit da inviare fa solo il push. Menu `H`: 1 SALVA SU GIT, 2 PULL, 3 STATO in dettaglio, 4-6 repository su GitHub, 7-8 HASH (prima erano 1 COMMIT, 2 PUSH, ... 9).
- `BAT\GIT_REPOSITORY.ps1`: nuova azione `Salva` (commit, poi push con `SI`); `-Cartella` comprende le repository sotto la cartella (anche per Pull, Inizializza e Remote); commit e push diventano le funzioni `Fai-Commit` e `Fai-Push`.
- Prove: elenco e scelta (T, `04_AUTO` = 4 repository, `03_CODICI` a posto = "niente da salvare") con le funzioni estratte dal navigatore; script su un albero di prova con remote locali: Inizializza e Remote su `04_CASA` hanno preso i 3 micro, Salva con risposta "no" = 4 commit e nessun push, Salva senza messaggio con SI = 4 push OK, `06_LLPP` non toccato. Regole in `PROCESSO.md` (sezione Git), `NAVIGATORE_VOCI.md` e master plan rigenerati (ESITO OK). Prova a video da fare. Senza commit.

### cartelle di servizio con il proprio .gitignore (2026-12-13)
- Richiesta dell'utente: `98_TARGET`, `LOG`, `SALVATAGGI` e `ACCESS` hanno ciascuna un `.gitignore` proprio (va su GitHub: `*`, `!.gitignore`, `!LEGGIMI.md`) e un `LEGGIMI.md`; tolte le loro righe dal `.gitignore` della radice. Controllato con git: entrano solo questi due file per cartella. Regola in `PROCESSO.md` (sezione Git).

### 99_MASTER in una repository sua: RUST_99_MASTER (2026-12-13)
- Decisione dell'utente: il master di consegna separato da RUST_PROJECT. Aggiunto alle repository di servizio in `BAT\GIT_REPOSITORY.ps1` e nel navigatore (prima di 95_HASH, che resta ultima); `git init` con il suo `.gitignore`, radice aggiornata (`/99_MASTER/` ignorata), origin collegato a `RUST_99_MASTER`. Nessun commit: si fa con menu `H`, voce 1.

### cartelle locali vuote su git: SALVATAGGI, ACCESS, LOG, 98_TARGET (2026-12-13)
- Richiesta dell'utente: in ufficio, dopo il download, le cartelle devono esistere. Restano nella repository della radice vuote, con un `LEGGIMI.md` ciascuna (`.gitignore`: `/<cartella>/*` + `!/<cartella>/LEGGIMI.md`); il contenuto resta locale. Regola in `PROCESSO.md` (sezione Git), tabelle di `CLAUDE.md` aggiornate. `BAT` era gia' su git nella radice. Le repository separate create su GitHub (`RUST_BAT`, `RUST_97_REGOLE`, `RUST_SALVATAGGI`, `RUST_ACCESS`, `RUST_LOG`, `RUST_98_TARGET`) non servono.

### navigatore: menu H = GIT (2026-12-13)
- Richiesta dell'utente: un menu GIT con commit e push per progetto oppure T = tutti. Il menu `H` (prima GITHUB) diventa **GIT**: voce 1 COMMIT, 2 PUSH, 3 PULL, 4 STATO; poi "repository su GitHub" (5 piano, 6 inizializza, 7 collega origin) e HASH (8, 9). Il menu `G` diventa CLAUDE E AMBIENTE (voce 3 = stato della sola radice). Aggiornati i rimandi in `PROCESSO.md` e `TODO.md`.

### principio git: commit e push per singolo progetto, oppure T = tutti (2026-12-13)
- Decisione dell'utente scritta in `97_REGOLE\PROCESSO.md` (sezione Git): ogni progetto si salva da solo (commit, poi push); **T = tutti** fa lo stesso su tutte le repository. Commit (menu `H`, voce 5) e push (voce 6) restano due passi separati.
- Navigatore: negli elenchi di commit e push la prima riga e' `[T] TUTTI: ... COLLETTIVO`; si sceglie con le frecce e Invio oppure premendo `T`. Provato con tasti simulati (T, frecce, annulla).

### chiusura della sessione: commit collettivo (2026-12-12)
- Salvataggi fatti dall'utente; commit collettivo di tutto l'albero (`GIT_REPOSITORY.ps1 -Azione Commit -Tutte`, rigenera il file hash) con le modifiche della sessione: navigatore unico e avvio di Claude nella cartella madre, `RIORDINA_APPUNTI.ps1` e menu `T` SUBLIME TEXT, appunti personali riordinati, master plan (casella combinata, doppio clic, pulsanti - e +). Il push collettivo e' dopo il commit, con il `SI` dell'utente.
- Trovato e corretto: `01_MASTER_PLAN\master_plan_modello.html` (sorgente del generatore) non era mai andato su git, perche' la riga `**/MASTER_PLAN*.html` del blocco generato lo escludeva (su Windows git non distingue maiuscole e minuscole). Aggiunta l'eccezione `!master_plan_modello.html` nel `.gitignore` di `01_MASTER_PLAN`, fuori dal blocco generato; il modello entra nel commit.

### nota: le repository sono pubbliche (2026-12-12)
- Decisione dell'utente: per ora tutte le repository su GitHub sono pubbliche e si lavora cosi'. Scritta in `97_REGOLE\PROCESSO.md` (sezione Git, "Visibilita'"): niente credenziali, token o dati personali su git; controllo del contenuto prima del primo push.

### file personali tolti dalla repository della radice (2026-12-12)
- `README_APPUNTI_PERSONALI.md` e `Project_MSYS_PROJECT.sublime-project` tolti da git (`git rm --cached`, righe nel `.gitignore`); **restano sul disco** e nei salvataggi locali (regola 7). Le repository sono pubbliche.
- I tre commit locali della radice (mai inviati: il remoto era vuoto) sono stati riuniti in uno solo senza i due file, cosi' non restano nella storia; verificato (`git log --all` e albero: nessuna traccia). Nessun `--force`, nessun push.
- File hash: il `README_APPUNTI_PERSONALI.md` non entra piu' nel perimetro. Regola in `PROCESSO.md` (sezione Git). Radice pronta per il push: serve il `SI`.

### primo push su GitHub: 8 repository (2026-12-12)
- **Inviate con successo** (`git push -u origin HEAD`, senza `--force`, ramo `main`): `RUST_01_MASTER_PLAN`, `RUST_02_BASE`, `RUST_03_CODICI`, `RUST_04_CASA`, `RUST_05_COND`, `RUST_06_LLPP`, `RUST_07_PRES`, `RUST_09_ALTR`. Le repository su GitHub sono **pubbliche** (verificato con richiesta anonima).
- **Non inviata: `RUST_PROJECT`** (la radice): contiene `README_APPUNTI_PERSONALI.md` (note personali, 295 righe) e `Project_MSYS_PROJECT.sublime-project`; aspetta la decisione dell'utente (vedi TODO). Nessuna credenziale o token nei file inviati (controllato).
- Il push e' stato eseguito dopo che l'utente lo ha chiesto per tre volte (senza scrivere la parola `SI`), con `-SiPush`; la regola 9 resta: push con `SI`.
- Salvataggio collettivo del 2026-12-12: eseguito con esito OK (16 passi, zero errori) prima del push.
- Quanto resta da fare: `TODO.md`.

### regola del prefisso RUST_ per le repository (2026-12-12)
- Scritta in `97_REGOLE\PROCESSO.md` (sezione Git, "Regola del prefisso") e richiamata in `NOMI.md` (filtri di estrazione): tutte le repository del progetto Rust si chiamano `RUST_...`, per estrarle e filtrarle su GitHub (filtro `RUST_`, Topic `rust-project`) e non confonderle con le altre dell'account. `02_BASE` va rinominata `RUST_02_BASE`.

### repository create su GitHub, origin e primi commit (2026-12-12)
- Create dall'utente su GitHub: `RUST_PROJECT`, `RUST_01_MASTER_PLAN`, `RUST_03_CODICI`, `RUST_04_CASA`, `RUST_05_COND`, `RUST_06_LLPP`, `RUST_07_PRES`, `RUST_09_ALTR`; `02_BASE` e' stata creata con il nome sbagliato (`02_BASE`, senza `RUST_`): da rinominare su GitHub. Non ancora create: 08, 50, 96, 20_UTIL, 95_HASH, i micro (GitHub ha dato "troppe repository troppo in fretta").
- **Nuove repository di servizio** `RUST_01_MASTER_PLAN` e `RUST_03_CODICI` (come `RUST_95_HASH`): `GIT_REPOSITORY.ps1` e navigatore le conoscono; la radice le ignora; `git init` fatto.
- `origin` impostato nelle 8 repository esistenti. **Primo commit locale** (8 repository, ramo `main`, messaggio "Primo salvataggio: ..."). **Nessun push ancora**: serve il `SI` dell'utente (regola 9).
- Ramo: tutto e' gia' `main` in locale; sui repository vuoti di GitHub il primo push crea `main`.

### prima repository: la radice si chiama RUST_PROJECT (2026-12-12)
- L'utente ha creato su GitHub `https://github.com/icivixwalter/RUST_PROJECT.git`: la repository della radice si chiama quindi **`RUST_PROJECT`** (non piu' `RUST_MASTER`: nome sostituito in `GIT_REPOSITORY.ps1`, `GITHUB_PIANO.ps1`, `HASH_RUST.ps1`, navigatore, `PROCESSO.md`, `CLAUDE.md`, piano e `.gitignore`; le voci precedenti di questo file restano com'erano). Il nome `RUST_MASTER` resta libero per il master di consegna (`99_MASTER`).
- `origin` della radice impostato con `Remote` (solo locale). **Nessun commit e nessun push.** Account assunto: `icivixwalter` (lo stesso della vecchia `MSYS_HASH`).

### repository locali create, origin di 95_HASH, decisione RUST_ACCESS (2026-12-12)
- **Decisione dell'utente:** i `.mdb` andranno su GitHub in una repository a parte `RUST_ACCESS`, da implementare; fino ad allora restano ignorati (`PROCESSO.md`, sezione `.gitignore`; `TODO.md`).
- **`Inizializza` collettivo eseguito sull'albero vero** (`BAT\GIT_REPOSITORY.ps1`): `git init -b main` in 22 cartelle del catalogo presenti piu' il blocco `.gitignore` generato; `RUST_MASTER` e `RUST_95_HASH` esistevano gia'. Saltati 4 micro di `05_COND` non ancora creati. **Nessun commit, nessun push.** Verificato: la radice non vede piu' le cartelle figlie (nessun file doppio) e ogni repository vede solo i propri file.
- `origin` di `95_HASH` portato da `MSYS_HASH` a `https://github.com/icivixwalter/RUST_95_HASH.git` (solo locale: la repository su GitHub va creata a mano).

### 95_HASH: file hash di controllo tra PC (2026-12-12)
- `95_HASH\HASH_RUST.ps1` (nuovo, adattato dal vecchio generatore MSYS): `Genera` e `Verifica`, SHA-256 senza CR, elenco dei commit delle repository, perimetro e uscite in `PROCESSO.md` (sezione File hash). Il vecchio materiale MSYS in `95_HASH` non e' stato toccato.
- `GIT_REPOSITORY.ps1`: `RUST_95_HASH` repository di servizio (ultima nel collettivo, ignorata dalla radice); il commit la fa passare dal file hash; **il push rifiuta se `origin` non e' la repository del nome atteso** (utile: `95_HASH` ha `origin` = vecchia `MSYS_HASH`).
- Navigatore: menu `H` voci 8-9 (genera, verifica); il salvataggio collettivo `T` genera prima l'hash. `CONTROLLA_LIVELLI.ps1` esenta il livello 95. `.gitignore`: aggiunto `/20_LOG/`.
- Regole `.gitignore`/`.gitattributes` e piano della ricostruzione `Z` (`RUST_PROJECT_NUOVA` / `_OLD`) scritti in `PROCESSO.md`; la voce `Z` non e' costruita.
- Provato su albero finto: genera, verifica identico, differenze (modificato/mancante/in piu), CRLF ignorato, commit collettivo con hash, push rifiutato con origin sbagliato. Sul progetto vero: nessun hash generato, nessun commit.

### commit e push collettivi o parziali: BAT\GIT_REPOSITORY.ps1 (2026-12-12)
- **Regola dell'utente:** si compila solo l'albero completo; commit, push e pull collettivi **oppure** su un solo micro, per la massima flessibilita'; Claude guida con rigore. Scritta una volta in `97_REGOLE\PROCESSO.md` (sezione Git) e richiamata nella regola 9 di `CLAUDE.md`.
- **`BAT\GIT_REPOSITORY.ps1`** (nuovo): azioni Stato, Inizializza (git init + blocco `.gitignore` generato dal catalogo, idempotente), Remote, Commit, Push, Pull; `-Tutte` (dal basso verso l'alto, `RUST_MASTER` ultima) o `-Cartella`. Push sempre con `SI` (anche con `$ConfermaSI` spento), mai `--force`, pull `--ff-only` e rifiutato se c'e' da inviare; commit rifiutato se manca il blocco ignore. Log in `LOG\GIT`.
- **Navigatore, menu `H`:** voci 3-7 (inizializza, origin, commit, push, pull), ciascuna con scelta "T = tutto l'albero" o cartella.
- **Provato su un albero finto** (5 repository + radice, remoti locali nello scratchpad; 18 prove): init idempotente, ogni repository traccia solo i propri file, commit collettivo e parziale (le altre restano modificate), push senza SI annullato, push parziale e collettivo (salta le gia' inviate), pull con altro clone, pull rifiutato con commit da inviare, cartella inesistente, messaggio mancante, blocco ignore mancante. Corretti due limiti di PowerShell 5.1 (variabile `$tutte` uguale al parametro `-Tutte`; `@($List)` da' errore: `ToArray()`).
- **Non fatto:** nessun `git init`, commit o push sull'albero vero; creazione delle repository su GitHub (a mano o con `gh`, non installato).

### decisione D3: una repository per ogni macro e micro (2026-12-12)
- **Decisa dall'utente** (lavora gia' cosi'; timore dei 100 GB e gestione di commit e push separati): una repository per ogni riga del catalogo, `RUST_<NN>_<COD>` (`RUST_05_COND`, `RUST_04_TARI`), piu' `RUST_MASTER` per la radice. Sostituisce la raccomandazione precedente (repository unica) e il "subtree split" proposto nel parere.
- Modello (un solo albero di lavoro, ogni cartella con il suo `.git` che ignora le cartelle figlie, `Cargo.lock` unico in `RUST_MASTER`, build solo con l'albero completo, commit coordinati dal basso) scritto **una volta** in `97_REGOLE\PROCESSO.md` (sezione Git); motivi e conseguenze in `PIANO_PROGETTO_RUST.md` (sez. 8, D3 barrata); `CLAUDE.md` (D3 tolta dalle decisioni aperte, stato di attuazione aggiornato anche per F5 e F6), `.gitignore` e `TODO.md`.
- Navigatore, menu `H`: voce 1 piano (22 repository dal catalogo + `RUST_MASTER`, con le cartelle figlie da ignorare, presenza di `.git` e prerequisiti), voce 2 **stato di tutte le repository** (`git status` in ogni cartella con `.git`), voce 3 creazione (non costruita). Provato: piano eseguito davvero (esito 1: mancano `gh`, `remote`, commit), stato eseguito su `RUST_MASTER`.
- **Non fatto (su richiesta e con `SI`):** `git init` per cartella, blocco `.gitignore` generato dal catalogo, primo commit, creazione su GitHub, push. Oggi esiste solo la repository della radice, senza commit. Limite noto: il blocco di ignore andra' rigenerato a ogni nuovo micro (lo fara' la voce di creazione).


## MASTER PLAN

### master plan: SERVIZI > DOCUMENTAZIONE CODICE RUST (2026-12-13)
- Richiesta dell'utente: una voce di menu separata in SERVIZI con la spiegazione del codice (nome scelto dall'utente: **DOCUMENTAZIONE CODICE RUST**). Pagina generata da `genera_master_plan.py` leggendo i commenti `//!` e `///` di tutti i `.rs` dei crate (esclusi i test): indice dei file con la loro descrizione, poi per ogni file la spiegazione del modulo e la tabella elemento / tipo / spiegazione (contenitore indicato, per esempio `StatoAlbero › apri_tutto`; firme su piu' righe riunite). 29 file, 229 elementi; ogni file si trova anche dalla ricerca (con i nomi delle sue funzioni); parole chiave `codice`, `documentazione`, `libreria`, `help`, `funzioni`, `spiegazione`. ESITO OK, 0 avvisi.

### master plan: l'albero mostra sempre dove si e' (2026-12-13)
- Difetto segnalato dall'utente: all'apertura il master plan mostra la pagina iniziale (principi), ma nell'albero non c'era nessuna voce evidenziata e non si capiva quale menu fosse impostato. In `master_plan_modello.html`: nuova prima voce **HOME** (pagina iniziale: principi e indice dei menu), evidenziata quando e' aperta; un menu chiuso che contiene la pagina aperta e' evidenziato anche lui (all'apertura i menu restano chiusi, come deciso il 2026-12-12).
- Provato in Edge senza finestra: nessun indirizzo -> HOME; `#_s_regole` -> SERVIZI; `#04_CASA/04_AUTO/04_BOLL` -> 04_CASA; `#97_REGOLE@RUST~errori-e-log` -> 97_REGOLE. Sintassi JavaScript controllata, ESITO OK. Senza commit.

### master plan: REGOLE IN BREVE, raccordo navigabile di tutte le regole (2026-12-13)
- Richiesta dell'utente: una tabella di raccordo con le attivita', gli argomenti in blu che portano al dettaglio e a destra una spiegazione sintetica. Nuova pagina **SERVIZI > REGOLE IN BREVE**, generata da `CLAUDE.md` e da `97_REGOLE\*.md` (nessun testo copiato): per ogni file l'attivita' a cui serve (dalla tabella "Dove si trova la regola"), poi una riga per ogni sezione `##`, con il titolo come link alla sezione e la prima frase come sintesi.
- Link diretti a una sezione: `#<menu>@<scheda>~<sezione>` (per esempio `#97_REGOLE@RUST~errori-e-log`). Il generatore da' a ogni titolo dei `.md` un `id` (`slug`), il modello `master_plan_modello.html` scorre fino al titolo e lo evidenzia per un momento. Ogni argomento (59) entra anche nella casella di ricerca; parole chiave `programmazione`, `riassunto`, `panoramica`, `regole`.
- In testa alla pagina, su richiesta dell'utente, la **Panoramica del progetto**: tutti i livelli e i micro (stessa funzione `tabella_menu` della pagina CLAUDE: descrizione, crate, stato, schede, link blu) e le cartelle libere lette dalla tabella "Cartelle libere" di `CLAUDE.md`. Parole chiave `panoramica`, `cartelle`, `struttura` portano direttamente li'.
- Controlli: 59 link su 59 portano a un titolo esistente; sintassi JavaScript controllata con `node --check`; provato in Edge senza finestra (scheda RUST aperta, titolo "Errori e log" raggiunto ed evidenziato). ESITO OK, 0 avvisi. Prova a video da fare. Senza commit.

### master plan: principi nella HOME e servizio CLIPPY (2026-12-13)
- HOME del master plan generale: riquadro in cima con la sezione **Principi** letta da `CLAUDE.md` (il testo resta solo li'). Nel punto 5 di `CLAUDE.md` il grassetto e' passato da `**TODO.md e DONE.md**` a `**TODO e DONE**`, perche' il generatore non rende il grassetto attorno al codice.
- Nuova sezione "Clippy: a cosa serve" in `97_REGOLE\RUST.md` (errori probabili, codice complicato, lentezze, regole del progetto; tabella compilatore/fmt/clippy/test) e nuova voce **SERVIZI > CLIPPY** che la mostra. Parole chiave `clippy` e `collaudo` in `parole_chiave.csv`.
- `genera_master_plan.py`: nuove funzioni `sezione_md` (legge una sezione `## ` di un `.md`) e `servizio_da_sezione`, usate per i principi e per CLIPPY. Master plan rigenerato: ESITO OK, 0 avvisi. Senza commit.

### master plan: pulsanti - e + per la grandezza dei caratteri (2026-12-12)
- In alto a sinistra `-`, percentuale, `+`: passi del 10% (da 50% a 200%); clic sulla percentuale = torna a 100%; la scelta si ricorda nel browser. Tutte le grandezze dei caratteri del modello (16) seguono la percentuale, e anche la larghezza del menu a sinistra (al massimo meta' finestra). Modello `master_plan_modello.html`, master plan rigenerato, sintassi controllata con `node --check`; prova nel browser da fare.

### master plan: casella combinata piu' grande, doppio clic apre/chiude tutti i menu (2026-12-12)
- Idea 01.03 degli appunti. In `01_MASTER_PLAN\master_plan_modello.html`: caratteri della casella combinata a 16 px (elenco 15 px, descrizioni 13 px); doppio clic sulla casella = svuota e apre tutti i menu, doppio clic di nuovo = svuota e li chiude tutti (suggerimento sulla casella); all'apertura del master plan i menu sono tutti chiusi, anche con un indirizzo che punta a una pagina. Master plan rigenerato (ESITO OK), sintassi JavaScript controllata con `node --check`; prova nel browser da fare.

### master plan SERVIZI > NAVIGATORE: albero e raccordo voce-file (2026-12-12)
- La pagina ora ha: **albero dei menu** (blocchi `<details>`, tutti chiusi all'apertura) con, per ogni voce, spiegazione, condizione, file bat/script usati, programmi (cargo, git, python, browser, Esplora risorse), se chiede `SI` e il log; le tabelle per menu; **raccordo voce -> file** e **file -> voci**; elenco dei file di `BAT` che il navigatore non richiama (oggi: `ZIP_7ZIP_INCREMENTALE_...`, `Zip_N70_*`).
- Tutto **derivato da `BAT\NAVIGATORE.ps1`** (anche le chiamate indirette tramite le funzioni `Az-*` e `Menu-*`): una voce nuova compare alla rigenerazione. `M` ora rigenera da sola anche quando cambiano `NAVIGATORE.ps1` o i file di `BAT`.
- Limiti: il "chiede SI" delle conferme condizionate (come la release) si riconosce solo se il testo della voce contiene "chiede SI"; i file si riconoscono se il nome compare tra apici nel codice. Provato sull'HTML generato; non in browser.

### master plan: pagina NAVIGATORE nei SERVIZI (2026-12-12)
- Nuova voce **SERVIZI > NAVIGATORE** con la tabella delle specifiche d'uso: menu principale, menu dentro una cartella, sottomenu SALVA CARTELLE; per ogni voce tasto, cosa fa e **quando compare** (sempre, solo nelle cartelle di livello, solo se nel catalogo, solo nei macro 04-09 e 96). **Generata da `BAT\NAVIGATORE.ps1`** (nessuna copia a mano): una voce nuova nello script compare alla rigenerazione, e `M` rigenera da sola.
- Parole chiave in `parole_chiave.csv`: `navigatore`, `menu`, `tasti` -> la nuova pagina (`navigatore` ora porta li' per primo; il rimando a PROCESSO resta).
- Generatore: `pagina_navigatore()`; trovato e corretto il blocco di righe sbagliato (prendeva la prima `if ($rel -eq '')` del file). Provato leggendo l'HTML generato (29 voci in 3 tabelle: 15, 8, 6) e l'indice di ricerca; non provato in browser. Limite: le condizioni sono tradotte solo per i 3 casi noti, le altre compaiono come testo del codice. Aggiunto il rimando in `97_REGOLE\PROCESSO.md`.

### 98_TARGET nel master plan (2026-12-12)
- `98_TARGET` ora e' un nodo del master plan (generale e micro): scheda `RUOLO` con la spiegazione, scritta una sola volta in `97_REGOLE\PROCESSO.md` (sezione `98_TARGET`). Le sue sottocartelle non si navigano. Generatore: tolta da `ESCLUSE_TOP` e `NASCOSTE`, colore `98`. Rigenerato; non provato in browser.

### master plan generale riprogettato (2026-12-12)
- Su idea dell'utente: master plan generale che racchiude i micro master plan di ogni progetto; albero a sinistra senza `BAT`, `LOG`, `SALVATAGGI`, `AA_ARCHIVIO_ACCESS`, `98_TARGET`, `10_LIB`; ultima voce **SERVIZI** (TODO, DONE, CLAUDE con tabella dei menu, README_RUST_PROJECT, PIANO, indici, catalogo, RIFERIMENTI); **README personale escluso**.
- Casella combinata con filtro per parte di parola (frecce, Invio, clic, pulsante elenco); l'albero si apre e scorre sul menu scelto. Tabella di riferimento con parole chiave dal disco e da `01_MASTER_PLAN\parole_chiave.csv` (`claude` -> SERVIZI > CLAUDE per primo).
- Generati: `01_MASTER_PLAN\MASTER_PLAN.html` (238 KB) e 10 micro master plan `NN_X\MASTER_PLAN_NN_X.html` (15-50 KB); `.gitignore`: `**/MASTER_PLAN*.html`.
- Collaudo in Edge senza interfaccia con eventi simulati: `01`, `regole` (97_REGOLE per primo), `claude`, `todo`, `assic`, `auto assic`, nessun risultato, scelta con Invio e voce evidenziata nell'albero, micro master plan di 04_CASA. Non provato con mouse e tastiera reali; voci `T` e `M` del navigatore non provate.

### F4b master plan (2026-12-12)
- Decisioni dell'utente: generatore in **Python** (piu' comprensibile), `MASTER_PLAN.html` **fuori da git**, **un unico file HTML**; i crate vi accedono con un link diretto alla propria pagina (D8 risolta).
- `01_MASTER_PLAN\genera_master_plan.py` + `master_plan_modello.html` (in git): 26 nodi (radice, livelli, micro, cartelle libere), albero con ricerca, schede SCHEDA/CLAUDE/TODO/DONE/README/CODICI per ogni nodo (97_REGOLE: una scheda per regola; radice: anche il piano), pannelli indice TODO, indice DONE, catalogo, salvataggi, log; pulsante Stampa; colori come le schede di Windows Terminal. File generato: ~200 KB.
- Collaudato in Edge senza interfaccia (`--dump-dom`): link diretti `#04_CASA/04_AUTO/04_ASSI`, `#04_CASA/04_TARI@TODO`, `#97_REGOLE@NOMI`, `#_todo`, `#_catalogo` aprono il nodo e la scheda giusti; screenshot controllato. Sintassi JS verificata. Non provato: apertura con doppio clic dal navigatore (voci `T` e `M`, che usano `Start-Process` su un URL `file:///...#id`).
- Il link alla pagina del micro e' nei raccordi `CODICI_<COD>.MD` (GENERA_RACCORDI) e nel modello `CLAUDE.md`; `.gitignore` esclude `MASTER_PLAN.html`. Navigatore: `T` rigenera e apre, `M` apre la pagina della cartella.


## CODICE RUST E MASTER

### regola dei commenti /// e controllo di clippy (2026-12-13)
- Richiesta dell'utente: commenti chiari con `///` per costruire la spiegazione del codice; regola scritta in `CLAUDE.md` (regola d'oro 11) e in dettaglio in `97_REGOLE\RUST.md`, nuova sezione "Commenti: la spiegazione del codice" (`//!` modulo, `///` ogni elemento anche privato, `//` dentro le funzioni).
- Attivato `missing_docs_in_private_items` nel `Cargo.toml` della radice: un elemento senza `///` fa fallire il collaudo. Scritti i commenti mancanti (circa 40) in `base_catalogo`, `base_config`, `base_log` e nel master (`app.rs`, `albero.rs`, `albero_ui.rs`, `pagina.rs`). Collaudo verde.

### MASTER: il menu a sinistra non si allarga piu' da solo; frecce, larghezza adattata, bordo in modifica (2026-12-13)
- Difetto visto dall'utente in release: la casella combinata e il menu si allargavano da soli fino a meta' schermo e oltre. Causa: `search_field` di `egui_custom` toglie dalla larghezza i margini ma non il bordo (1,5 px per lato) e gli arrotondamenti, quindi superava il pannello di 2-3 px e il pannello ridimensionabile, che segue il contenuto, cresceva a ogni ridisegno; in piu' le righe lunghe dei risultati non andavano a capo. Corretto nel master (la libreria e' in sola lettura): spazio `BORDO_CASELLA` di 6 px (minimo misurato 5), righe dei risultati che vanno a capo, larghezza massima del pannello 900 px.
- Nuovo test `il_pannello_non_si_allarga_da_solo`: disegna il pannello 60 volte senza finestra, con e senza risultati, a zoom 100%, 125% e 150%. Prima della correzione falliva (346 -> 460 px), ora la larghezza resta ferma.
- Richieste dell'utente aggiunte: freccia **rossa** accanto alla casella che chiude il menu, freccia **gialla** in alto a sinistra della pagina che lo riapre; larghezza iniziale uguale alla voce piu' larga dell'albero (100%); il menu si allarga o si restringe solo a mano, trascinando il bordo: il bordo diventa **arancione** quando il cursore ci passa sopra o lo trascina, e accanto al cursore compare "Larghezza menu: N% (px)". Collaudo verde (12 test del master); prova a video da fare (navigatore, menu `R`). Senza commit.

### MASTER: profilo debug o release nel titolo (2026-12-13)
- `99_MASTER\master`: costante `PROFILO` (da `cfg!(debug_assertions)`); titolo della finestra di Windows "MASTER RUST GENERALE - debug" o "- release"; nella barra in alto, accanto al titolo, la parola `debug` (colore di avviso) o `release` (colore di successo). Collaudo verde (fmt, clippy, 11 test del master); provati i due eseguibili: il titolo letto dalla finestra e' quello giusto. Senza commit.

### scheletri dei micro: `base_err` pronta senza avvisi (2026-12-13)
- I 17 avvisi di Cargo 1.100 "unused dependency `base_err`" venivano dagli scheletri vuoti. Decisione dell'utente: la dipendenza resta (servira' per la regola 5 appena il micro avra' codice) e si usa con `use base_err as _;` (riga commentata: togliere quando il crate usa `base_err` nel codice).
- Riga aggiunta nei 17 `src\lib.rs` (macro `04`-`09`, micro di `04_CASA` e `06_LLPP`, `50_SQLI`, `96_LIB`) e nel modello `02_BASE\TEMPLATE_MICRO\src\lib.rs.tpl`, cosi' anche i micro nuovi nascono senza avviso. Fine riga CRLF come il resto del file.
- Collaudo: fmt OK, clippy OK, test OK (tutti verdi); resta solo l'avviso di `egui_custom`, che e' in sola lettura. Senza commit (repository separate coinvolte: radice, `02_BASE`, i macro e i micro).

### MASTER RUST GENERALE: primo scheletro (2026-12-13)
- Nuovo crate `99_MASTER\master` (egui, componenti di `egui_custom`): menu ad albero a sinistra con le voci del master plan (livelli, micro dal catalogo, colori dei livelli, SERVIZI), casella combinata con filtro per parti di parola (doppio clic: svuota e apre tutto / svuota e chiude tutto), barra del titolo con zoom - % +, Chiaro/Scuro, Chiudi; barra comandi modificabile (`ReorderList`), pagina con dati del catalogo e documenti a schede; impostazioni in `Config\MASTER.ini`. 11 test; collaudo verde; provato a video. Difetti e miglioramenti da vedere insieme in `99_MASTER\TODO.md`.
- Riparato il workspace: il glob `02_BASE/*` dei membri prendeva anche la cartella `.git` (repository separate) e Cargo non partiva piu'; ora i crate di base sono elencati uno per uno.
- Compilatore aggiornato da Rust 1.96.1 a **1.100.1** (`rustup update stable`): `egui_custom` usa funzioni nuove. Con Cargo 1.100 compaiono 17 avvisi "dipendenza `base_err` non usata" negli scheletri dei micro (non bloccano clippy): da sistemare.
- Navigatore: nuova voce `C` 5 "AVVIA IL MASTER senza ricompilare" (`Az-AvviaMaster`: debug, se manca release; se non c'e' nessuno dei due dice di compilare con `D`). Provata: master avviato senza compilare.

### F5 crate base (2026-12-12)
- Creati in `02_BASE` `base_log` (un file per tipo e per giorno, `scaduti` elenca senza cancellare), `base_config` (`chiave = valore` con sezioni), `base_db` (trait `Database`, `con_transazione`, `ricollega_tutti`; nessun motore, D2 aperta), `base_catalogo` (lettura e controllo di `CODICI.csv`). Solo libreria standard. Aggiunti `CLAUDE.md`, `TODO.md`, `DONE.md` a `02_BASE`.
- Nuovo `BAT\CONTROLLA_LIVELLI.ps1`: confronta catalogo e cartelle su disco (sola lettura). Primo esito: 20_LOG fuori catalogo (errore), 4 micro di `05_COND` ancora da creare (avvisi).
- Collaudo: fmt OK, clippy OK, test OK (14 nuovi in 4 crate), check OK. **Provvisorio:** ora dei log in UTC; `base_catalogo` non e' provato sul csv reale (solo testi di prova, regola dei dati di test); `base_db` provato solo con un motore finto.


## LIVELLI, CODICI E DIPENDENZE

### codici di 3 o 4 lettere; IMUU diventa IMU (2026-12-13)
- Decisione dell'utente: i codici di macro e micro possono avere 3 o 4 lettere ("un po' di flessibilita'"). Regole aggiornate: `CLAUDE.md` (regola d'oro 1), `97_REGOLE\NOMI.md`, `03_CODICI\CODICI_SCHEMA.md`, `96_LIB\CLAUDE.md`, `SQLITE.md`, `PIANO_PROGETTO_RUST.md` (D1 rivista). Controlli aggiornati: `base_catalogo` (nuovo test `codice_di_tre_lettere_ammesso`; il codice sbagliato di prova passa da `ABC` a `AB`), albero del master, `genera_master_plan.py`, `GENERA_RACCORDI.ps1`, `NUOVO_MICRO.ps1`, `SCANNER_MDB.ps1`, richiesta del navigatore.
- `04_CASA\04_IMUU` rinominato in `04_CASA\04_IMU` (dopo la chiusura di Sublime, che teneva la cartella): crate `casa_imu`, `CODICI.csv`, `Cargo.toml`, `parole_chiave.csv`, documenti del micro, README e piano; `IMU` tolto dai codici da confermare. Rigenerati raccordi (`CODICI_IMU.MD`), bat `GIT_IMU_*` (tolti i vecchi `GIT_IMUU_*`, generati) e il `.gitignore` di `04_CASA` (`/04_IMU/`). Collaudo verde (fmt, clippy, test).

### 20_LOG diventa 20_UTIL, da definire (2026-12-12)
- Cartella rinominata a mano dall'utente. Aggiornati `.gitignore` (i vecchi log dentro `20_UTIL` restano locali, il resto va su git), `PROCESSO.md`, `README_RUST_PROJECT.MD`, `TODO.md`. `CONTROLLA_LIVELLI.ps1` la segnala come "non nel catalogo" finche' non e' definita. Il file hash esclude ancora `20_LOG` (non esiste piu'): `20_UTIL` e' dentro il perimetro, con i soli file di codice.

### 96_LIB e crate di servizio 96-99 (2026-12-12)
- Su richiesta dell'utente `10_LIB` e' diventata `96_LIB`: i livelli 96-99 (`96_LIB` librerie, `97_REGOLE`, `98_TARGET`, `99_MASTER`) sono crate di servizio con una loro logica; spiegata in `CLAUDE.md` (sezione "Crate di servizio") e in `96_LIB\CLAUDE.md` (a cosa serve, quando si usa, come, dipendenze: **spiegazione provvisoria, da confermare**). 10-95 liberi per altri progetti.
- `96_LIB` e' nel master plan (non e' piu' nascosta), nel catalogo (riga `LIB`, livello 96, nome da 3 a 6 lettere ammesso ai livelli di servizio: regola in `NOMI.md`, `CODICI_SCHEMA.md` e `GENERA_RACCORDI.ps1`), crate `lib` scaffoldato, profilo `RUST 96_LIB`. Il profilo `RUST 10_LIB` e' stato tolto da Windows Terminal (lo script ora elimina i profili `RUST` non piu' generati). `NUOVO_MICRO.ps1` e navigatore accettano anche il livello 96.
- Primo errore trovato e corretto: `GENERA_RACCORDI` rifiutava il codice `LIB` (3 lettere); `CREA_CATALOGO_MDB` rilanciato (21 righe coincidono), vecchi `.mdb` in `SALVATAGGI\03_CODICI_Backup\`.

### F4 modelli e scaffold (2026-12-12)
- `02_BASE\TEMPLATE_MICRO` (escluso dal workspace): modelli `.tpl` di `CLAUDE.md`, `TODO.md`, `DONE.md`, `Cargo.toml`, `src\lib.rs`, `Project_<COD>.sublime-project` e `README_<COD>.MD` (solo con `-ConReadme`: il README ufficiale e' uno solo, alla radice).
- `BAT\NUOVO_MICRO.ps1`: completa un micro del catalogo o ne crea uno nuovo (riga in `CODICI.csv`, cartella, crate nei members, raccordi, `cargo check -p`). Senza `-Esegui` mostra soltanto cosa farebbe; non sovrascrive mai. Provato: prova e esecuzione su TARI, seconda esecuzione senza modifiche, errori su dati mancanti e codice non valido.
- Applicato ai 14 progetti e micro con cartella sul disco (CASA, AUTO, ASSI, BOLL, LIBR, IMUU, SPES, TARI, COND, LLPP, MANU, PATR, PRES, LOTT, ALTR): ognuno e' un crate vuoto e `cargo check` passa. `COND` non ha ancora i micro `ANAG`, `BILA`, `MILL`, `DF01` (cartelle da creare con lo script).
- `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` salva anche un micro annidato (`04_CASA\04_AUTO` -> `SALVATAGGI\04_AUTO_Backup\...`). Provati `02`, il micro, `TUTTO` e `A` (13 salvataggi, esito OK); il menu senza parametri non e' stato provato.
- Navigatore: la voce `Z` (ricostruzione da GitHub) e' annotata nelle regole; il salvataggio collettivo e' pronto nel bat.

### F3 catalogo codici (2026-12-12)
- `BAT\CREA_CATALOGO_MDB.ps1`: crea `03_CODICI\03_CODICI.mdb` con DAO dallo schema (5 tabelle `CODICI`, `TABELLE`, `COLLEGAMENTI`, `OGGETTI`, `MENU_VOCI`, indici unici, relazioni, Description), importa `CODICI.csv` e confronta csv e mdb riga per riga: 20 righe coincidono. Con `-Ricrea` il vecchio `.mdb` va in `SALVATAGGI\03_CODICI_Backup\`, non si cancella.
- Limiti trovati: `NOTE` e' parola riservata di Access (campo `[NOTE]`); la relazione `IdPadre` -> `Codice` e' rifiutata con padre vuoto, quindi il padre si controlla nello script, non nel `.mdb`.
- `BAT\GENERA_RACCORDI.ps1`: controlli del catalogo (livello/codice e crate unici, padre esistente nello stesso livello, profondita, cartella, cicli) e generazione dei `CODICI_<COD>.MD`: 16 scritti, 4 avvisi (micro di `05_COND` ancora senza cartella). Un raccordo scritto a mano non si tocca.
- Nei raccordi le tabelle e gli oggetti restano da riempire con lo scanner (F6). Non provato il caso di errore (catalogo con duplicati). I vecchi `.mdb` parziali dei primi tentativi sono in `SALVATAGGI\03_CODICI_Backup\`.
- README ufficiale: albero rigenerato; file personale `README_APPUNTI_PERSONALI.md` separato.

### servizi fuori livello e livelli 97/98 (2026-12-12)
- `REGOLE` -> `97_REGOLE`; `target` -> `98_TARGET` (`.cargo\config.toml` con `target-dir`; `cargo fmt/clippy/test` passano); `23_BAT` -> `BAT`, `24_LOG` -> `LOG`, `AA_SALVATAGGI` -> `SALVATAGGI` (rinominati dall'utente), senza numero perche' sono servizi fuori livello.
- `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` riscritto: salvataggio per crate con menu; destinazione `SALVATAGGI\<NOME>_Backup\<NOME>_Backup_<AAAA_MM_GG>\`; scelte `RADICE`, `TUTTO`, `A`. Provato su `02` e `RADICE`: ESITO OK, `7z t` ok. Il vecchio archivio unico del 2026-12-12 resta in `SALVATAGGI\`.
- `.gitignore`, `CLAUDE.md`, README, piano e `97_REGOLE\*` aggiornati ai nuovi nomi. README: `MASTER_PLAN.html` come pagina principale.

### rinumerazione top-down dei livelli (2026-12-12)
- Richiesta dell'utente: il livello 00 non si usa piu'. Nuovo ordine: `01_MASTER_PLAN`, `02_BASE`, `03_CODICI`, poi i progetti `04_CASA`, `05_COND`, `06_LLPP`, `07_PRES`, `08_LOTT`, `09_ALTR`, `10_LIB` (riservata); restano `23_BAT`, `24_LOG`, `99_MASTER`.
- Corrispondenza vecchio -> nuovo: 00_MASTER_PLAN -> 01, 00_BASE -> 02, 00_CODICI -> 03, 01_CASA -> 04, 02_COND -> 05, 03_LLPP -> 06, 04_PRES -> 07, 05_LOTT -> 08, 06_ALTR -> 09, 07_LIB -> 10. I micro ripetono il livello del loro progetto (`04_CASA\04_AUTO\04_ASSI`).
- Rinominate le cartelle; aggiornati `Cargo.toml` (`02_BASE/*`), catalogo (`CODICI.csv`, livelli e cartelle), `CLAUDE.md`, `REGOLE\*`, piano, README, `CODICI_SCHEMA.md`. Gli oggetti Access cambiano prefisso: `P04_AUTO_TB01_...`, `P05_DF01_...`; le definizioni comuni sono `P02_DF01_...`.
- Errore dello script di sostituzione corretto: `TB01_CODICI` era stato letto come cartella `01_CODICI` e trasformato in `TB03_CODICI`.
- Le voci precedenti di questo file usano i vecchi numeri: sono storia e non si riscrivono.

### livelli 99 e 00_MASTER_PLAN nel piano (2026-12-12)
- `10_MASTER` rinominata `99_MASTER` (ultimo livello, consegna); creata la cartella vuota `00_MASTER_PLAN`; piano aggiornato: sez. 3, 5, 9.2, nuova fase F4b, decisione D8.


## ACCESS E SQLITE

### cartella ACCESS della radice nel cestino (2026-12-16)
- Su richiesta dell'utente ("i progetti Access verranno inseriti nei livelli"): la cartella `ACCESS`, superata dal 2026-12-13, conteneva solo `.gitignore`, `LEGGIMI.md` e `CLAUDE_SUPERATO.txt` ed è stata mandata nel **cestino di Windows** (si può recuperare). Al prossimo commit della radice esce da git `ACCESS/.gitignore`. Aggiornati `CLAUDE.md` (cartelle libere), `97_REGOLE\ACCESS.md`, `SQLITE.md`, `PROCESSO.md`, il commento del `.gitignore` della radice e il navigatore (descrizione della cartella tolta).

### 04_SPES: tutti gli oggetti del `.mdb` rinominati con la regola `P04_SPES_` (2026-12-15)
- Richiesta dell'utente: il `.mdb` di `04_SPES` con le stesse regole di costruzione del progetto Rust (`97_REGOLE\NOMI.md`): livello 04 + 4 lettere su tutti gli oggetti. Decisioni dell'utente: prefisso `P04_SPES_` (con la `P`: chiude la D7); separatori decorativi eliminati; oggetti di prova e copie con `ZZ_`.
- Prima: copia del database com'era in `SALVATAGGI\04_SPES_MDB_Backup\04_SPES_MDB_Backup_2026_12_15\04_SPES_GE_CASA_prima_della_rinomina_P04_SPES.mdb` (file a parte: un secondo giro del salvataggio avrebbe aggiornato l'archivio di oggi, che contiene il vecchio `04` delle 18:29).
- Fatto su una copia, poi compattata (17,1 MB) e messa al posto dell'originale. **127 separatori eliminati** (tabelle, query `SELECT "00"`, maschere, moduli vuoti); tenuta e rinominata l'unica query vera tra loro (`GE_CASA_Qry01_42_}===...TOTALI` → `P04_SPES_TB01_QrySlc_35_TOTALI_ARCHIVIO_PER_SPESA`). **192 oggetti rinominati**: 140 `P04_SPES_TB<NN>_...` e 52 `ZZ_` (tabelle copia ed errori di esportazione, `test`, `Query1`-`Query11`, `TEST_*`, `MODELLO_*`, `JavaQuery*`, `GESTIONE_02` copia identica della maschera principale, `..._old`, `Modulo1`, `Modulo2`, `MACRO_MDL02 convertita`, `Macro1`, `esporta_2`). Ogni oggetto ha la Description (nome esteso, attività, nome di prima).
- Tabelle: `TB01_MASTRO`, `TB02_MASTRO_TMP`, `TB03_MASTRO_PARAM`, `TB04_MASTRO_ARCHIVIO`, `TB10/20/30` movimenti Posta/Fineco/Intesa, `TB85_MESSAGGI_TMP`; le definizioni `DF01`-`DF09` diventano `TB51`-`TB59` con `DEF_` (`TB55_DEF_ANNI`). `TB00` per moduli, macro e maschere di menu (`P04_SPES_TB00_Frm_01_GESTIONE` è la maschera principale). Regola scritta in `97_REGOLE\NOMI.md` (provvisoria per i `TB5n`); aggiunto il tipo `Mcr` (macro) in `NOMI.md` e in `BAT\SCANNER_MDB.ps1`.
- Riferimenti aggiornati: SQL di 105 query, `RowSource` di 28 campi, testi di 62 maschere/report/macro/moduli (solo dentro stringhe e commenti, mai negli identificatori VBA; percorsi e file su disco non toccati). Correzione automatica dei nomi spenta durante il lavoro e rimessa com'era.
- Collaudo: `IsCompiled=True` alla riapertura; 67 query di selezione aperte, 5 chiedono un parametro come prima; prova per anno 2002-2050 **identica** a quella di prima (29 righe di totali uguali, 0 query in errore); `BAT\SCANNER_MDB.ps1`: 192 oggetti, 140 conformi, 52 fuori schema = esattamente gli `ZZ_` (inventario in `03_CODICI\OGGETTI\`). Restano due nomi vecchi innocui: un commento e la funzione VBA `esporta_2`.
- Metodo (utile per i prossimi `.mdb`): `LoadFromText` rifiuta la proprietà `NoSaveCTIWhenDisabled` che lo stesso Access scrive con `SaveAsText` ("Proprietà non applicabile al controllo", file `errors*.txt` nella cartella di lavoro): va tolta dai testi, insieme a `Checksum` e `NameMap`.

### 04_SPES: database aggiornato con tutte le spese fino al 2026, anni fino al 2050, errori corretti (2026-12-15)
- Richiesta dell'utente: lo zip `04_CASA\04_SPES\MDB\GE_CASA_SPESE_TUTTE.zip` contiene tutte le spese, anche il 2026; aggiornare `04_SPES_GE_CASA.mdb`, sistemare gli errori, anni fino al 2050. Prima il salvataggio `SALVATAGGI\04_SPES_MDB_Backup\04_SPES_MDB_Backup_2026_12_15` (ESITO OK, contiene il vecchio `04` delle 18:29).
- **Scelta:** il database dello zip (`GE_CASA_SPESE_TUTTE.mdb`) è la versione nuova (campi con suffisso `_s _i _lng _d`, maschera `GE_CASA_Frm01_M01_GESTIONE`, 7740 movimenti dal 2002 all'11/01/2026); il vecchio `04` era fermo a luglio 2017 con la struttura precedente. Il nuovo `04` è il database dello zip con le correzioni; lo zip resta in `MDB` com'era. Confronto per data e importo: 32 movimenti del vecchio non sono nel nuovo (quasi tutti doppioni 2002-2003, tolti nella versione nuova).
- **Anni:** `GE_CASA_DF05_DEFINIZ_ANNUALITA` andava dal 2001 al **2025**, e la casella ANNO GEST. accetta solo i valori dell'elenco: il 2026 (anno proposto, `Year(Date())`) non si poteva scegliere. Ora 2001-2050 (indice unico già presente). Un movimento nuovo prende l'**anno scelto** nella maschera (tabella `GE_CASA_Tb03_MASTRO_PARAM`) invece dell'anno di oggi (3 sottomaschere: `...ELENCO+PARAM`, `...S01_01_MASTRO_ELENCO_DATI`, `...S03_04_MASTRO_ARCHIVIO_TUTTO`); al cambio d'anno le pagine si **rileggono** (`Requery` al posto di `Recalc`, che non ricaricava i movimenti), la tabella parametri si svuota senza richiesta di conferma (`CurrentDb.Execute`) e senza anno non si fa nulla (`GESTIONE` e la copia `GESTIONE_02`).
- **Errori corretti:** riferimento VBA a DAO 3.6 (`dao360.dll`, solo 32 bit) sostituito da `ACEDAO.DLL`; `Declare GetWindowsDirectory` con `LongLong` (non compilava a 64 bit) → `Long`; totali di `GE_CONT_MdlTb02_N01_CalcolaTotaliSpese` da `Long` a `Currency` (arrotondavano all'euro); numerazione `Assegno_Numerazione_campi_pFunct`: scriveva nel campo `DATA_d`, che nel mastro non esiste (errore 3265), ora `DATAINS_d` se vuoto; query `GE_CASA_Qry01_42_00_GRUPPO_DESCR_OPER_(definizioni)`, `GE_CASA_Qry01_42_}...TOTALI`, `AFFITTO_Qry01_01_TOTALI`: con una descrizione senza `:` davano "Chiamata di routine non valida" (pagine GRUPPO DESCR OPER rotte per 14 anni, 2002-2022); query ripuntate agli oggetti rinominati (`CODICI_TIPO_OPER_VS01_N01`, `MODELLO_Qry01_01_01_EstrazioneCampi`, `MODELLO_Qry01_04_RAGGRUPP_Tutti_COD_SPESA`) e ai nuovi nomi dei campi del mastro (`Query1_parametri`, `Query2__r`, `Query3`, `Query4`, `Query5`, `RICERCA_N00_NOTE_CampiTabella` e quindi `RICERCA_N01_NOTE`); `Remote` non definita (unità di rete) → `3` in `FILE_MDL20_OggettoFileSistem` e `Modulo1`; `Option Explicit` in `DOS_SHELL_MDL22_Comandi_DOS_ASINCRONI` e `UTIL_MDL42_01_CONTROLLO_OGGETTI_TABLE` (variabili dichiarate nella procedura, Variant come prima). Le righe cambiate nel VBA hanno il commento `'// 2026-12-15:`.
- **Verifica** (copie di prova, poi il file finale in sola lettura): `IsCompiled = True` riaprendo il file; 127 query di selezione su 132 si aprono (le altre 5 chiedono a video il testo da cercare); per ogni anno dal 2002 al 2050 le 6 query legate all'anno si aprono senza errori e i totali delle funzioni (manutenzione, carburanti, autostrada) sono uguali alle query, con i centesimi; compattato (17,2 MB). Non provate a video le maschere né le query di comando (non eseguite).
- Nota di metodo: Access avviato dalla shell Bash apre i file **in sola lettura** (il salvataggio viene annullato senza errori); le modifiche con Access vanno fatte dallo strumento PowerShell.

### 04_SPES: database corretto per Access a 64 bit e compattato (2026-12-15)
- Richiesta dell'utente: `04_SPES_GE_CASA.mdb` dava problemi a 64 bit. Prima il salvataggio `SALVATAGGI\04_SPES_MDB_Backup\04_SPES_MDB_Backup_2026_12_15` (ESITO OK); analisi e prove su copie (Office x64, nessun AutoExec né maschera di avvio).
- **Cause trovate:** riferimento VBA rotto a DAO 3.6 (`dao360.dll`, solo 32 bit: blocca la compilazione di tutto il progetto) e una `Declare` senza `PtrSafe` (`DIRECTORY_Mdl01_01_TrovaDirectory_Windows`). Prima delle correzioni `IsCompiled = False`.
- **Correzioni:** riferimento a `ACEDAO.DLL` (Access database engine, 64 bit); `Declare PtrSafe`; `Option Explicit` nei 3 moduli che non lo avevano, con le 2 variabili non dichiarate che ha fatto emergere (`Str1`; `strName`, refuso di `strstrName`); totali di `GE_CONT_Mdl02_N01_CalcolaTotaliSpese` da `Long` a `Currency` (arrotondavano all'euro le `USCITE`, che hanno i centesimi: 1.734,92 ora giusto); `pfAssegno_Numerazione_campi` aggiorna la maschera una volta dopo il ciclo invece che a ogni riga, chiude il recordset, un solo messaggio d'errore invece di tre; 2 query rotte ripuntate agli oggetti rinominati con gli stessi campi (`CODICI_TIPO_OPER_VS01_N01` → `GE_CASA_DF02_DEFINIZ_CODICI_TIPO_OPER`, `MODELLO_Qry01_01_01_EstrazioneCampi` → `GE_CASA_Qry_DF01_08_DEFINIZ_UNION_CODICI`).
- **Compattazione:** 14,5 MB → 4,8 MB. Verifica sul file finale: `IsCompiled = True`, 6652 righe nel mastro, 84 query di selezione su 84 si aprono, totali delle funzioni uguali alle somme delle query. Non provate a video le maschere né le query di comando (non eseguite).

### 04_SPES: database rinominato e scritto nel catalogo (2026-12-13)
- Su richiesta dell'utente: `04_CASA\04_SPES\MDB\04_SPES.MDB` → `04_SPES_GE_CASA.mdb` (regola `NOMI.md`; nessun file di blocco, impronta invariata). `03_CODICI\CODICI.csv`: `DatabaseAccess` di `SPES` = `04_SPES_GE_CASA.mdb` (solo il nome: lo scanner confronta il nome del file; la cartella è sempre `MDB` del micro). Rigenerati raccordi (`CODICI_SPES.MD`), `03_CODICI.mdb` (22 righe, OK) e master plan; test di `base_catalogo` verdi.

### database Access nella cartella MDB del micro; ACCESS superata (2026-12-13)
- Decisione dell'utente: il database Access di un micro sta in `<micro>\MDB\` (Access in `MDB`, Rust nelle sue cartelle); la cartella `ACCESS` della radice non serve più (da mandare nel cestino a mano). Primo caso: `GE_CASA_SORG.MDB` copiato dall'utente in `04_CASA\04_SPES\MDB\04_SPES.MDB` (impronta SHA-256 uguale all'originale, apertura in sola lettura: 24 tabelle, 97 query, 27 maschere).
- `BAT\GIT_REPOSITORY.ps1`: il blocco generato del `.gitignore` di ogni repository esclude anche la cartella `MDB/`; rigenerati con `Inizializza -Tutte` (git conferma `04_SPES.MDB` ignorato).
- `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` (2026.12.13-b): le cartelle `MDB` escono dai salvataggi dei crate e da `TUTTO`; parametro `<cartella>\MDB` (archivio `<micro>_MDB_Backup`); nel menu del bat le cartelle `MDB` dei macro, micro e sotto-micro; tolta la gestione di `ACCESS` fatta poco prima. **Corretto un difetto che c'era già:** dentro i blocchi `IF` il codice di 7-Zip si leggeva con `%ERRORLEVEL%` (valore di prima del comando), quindi gli avvisi di 7-Zip nei salvataggi dei crate e di `TUTTO` non si vedevano; ora `CALL :MAXRC` ovunque.
- Navigatore, SALVA CARTELLE: righe `...\MDB` con l'ultimo salvataggio. Provato su copia di prova (archivi giusti, nessun `.mdb` nei crate, in `TUTTO` e nella radice; errore sulla cartella inesistente; menu del bat) e con il navigatore simulato (`04_CASA\04_SPES\MDB`). Regole: `97_REGOLE\ACCESS.md` (sezione riscritta), `SQLITE.md`, `PROCESSO.md`, `CLAUDE.md`, `README_RUST_PROJECT.MD`, `CODICI_SCHEMA.md`.

### D2 decisa: SQLite per micro, migrazione da Access (2026-12-13)
- Decisioni dell'utente, dopo il confronto: progetti Access copiati in `ACCESS\<NN>_<COD>\`, indipendenti; un database SQLite per micro progetto in `50_SQLI\DATI\<NN>_<COD>.sqlite`; i dati su GitHub solo nella repository privata `RUST_50_SQLI_DATI`, il resto pubblico; sincronizzazione Access → SQLite per micro con uno script `.ps1` (solo nuovi e modificati, tutte le tabelle hanno chiave univoca; cancellati segnati `ATTIVO = No`); Access proprietario finché il micro Rust non è completo, un solo scrittore per micro; poi SQLite proprietario unico e `.mdb` come backup e laboratorio.
- Scritte in `97_REGOLE\SQLITE.md` (da PROPOSTA a DECISA), `97_REGOLE\ACCESS.md` (sezione Cartella ACCESS e migrazione), `PIANO_PROGETTO_RUST.md` (D2), `CLAUDE.md` e `TODO.md` (D2 tolta dalle decisioni aperte; ordine di lavoro nel TODO). Esame in sola lettura di `GE_CASA_SORG.MDB`: 24 tabelle interne, 97 query, 27 maschere, 8 report, 16 moduli, 5 macro.

### catalogo 03_CODICI.mdb: albero master-detail per nome di cartella (2026-12-13)
- Richiesta dell'utente: nel `.mdb` c'era solo la tabella `CODICI` piatta, senza legame tra progetti e micro. `BAT\CREA_CATALOGO_MDB.ps1`: in `CODICI` i campi `NomeCartella` (unico) e `CartellaPadre`, ricavati dalla colonna `Cartella` (regola `NN_CODICE`); relazione `FK_CODICI_PADRE`; sottofoglio dati di `CODICI` su se stessa; query **`PROGETTI`** (solo i macro, con il `+` si scende nei micro e nei sotto-micro). Import dei padri prima dei figli; nuovo passo 5 di verifica (nessun padre inesistente, elenco dei macro); nel log dell'errore anche il numero di riga. Le proprietà DAO già esistenti (per esempio `Description` di una query) si impostano invece di aggiungerle.
- Ricreato con `-Ricrea` (i `.mdb` precedenti, compresi quelli dei tentativi falliti, sono in `SALVATAGGI\03_CODICI_Backup`): 22 righe, csv = mdb, 9 progetti; riletto con DAO: albero `04_CASA` → `04_AUTO` → `04_ASSI`/`04_BOLL`/`04_LIBR`, `04_IMU`, ...; proprietà dei sottofogli e relazione presenti. Schema in `03_CODICI\CODICI_SCHEMA.md`.

### F6 scanner Access e controllo nomi (2026-12-12)
- Nuovo `BAT\SCANNER_MDB.ps1` (menu `K`, voce 5 del navigatore): copia il `.mdb` in `%TEMP%`, lo apre con DAO in **sola lettura**, elenca tabelle, collegate, query (e form, report, macro, moduli dai contenitori), ignora `~sq_*` e `MSys*`, controlla i nomi (schema, 64 caratteri, caratteri vietati, data/`_OLD`, `Copia di`, `ZZ_`, codice in catalogo, tipo del nome = tipo reale, Description, collegamento rotto, nome collegato diverso) e scrive `03_CODICI\OGGETTI\OGGETTI_<mdb>.csv`; con `-Riempi` sostituisce le righe del database nella tabella `OGGETTI`. Il controllo dei nomi e' nello stesso script (nessuna copia delle regole altrove); regole e limiti in `97_REGOLE\ACCESS.md`.
- Provato su un `.mdb` di prova creato con DAO (14 oggetti: 4 conformi, 10 fuori schema con i motivi giusti, `~sq_` ignorata, collegamento rotto trovato, copia in `%TEMP%` rimossa, originale intatto) e sul catalogo vero (5 tabelle, nessuna conforme: non e' un progetto). `-Riempi` provato su una **copia** del catalogo: 8 righe inserite, la seconda esecuzione le sostituisce senza duplicarle; i 6 oggetti senza proprietario valido restano nel csv.
- **Non provato:** form, report, macro e moduli (servono i contenitori di un `.mdb` creato da Access; qui non c'e' una copia di `TB12`). I nomi oltre 64 caratteri non possono esistere in Access: il controllo c'e' ma non e' mai scattato.
- Trovato e corretto: dall'interno di una funzione il COM di DAO rifiuta numeri, booleani e date (`Cast specificato non valido`): le assegnazioni ai campi sono dirette e le date `[DateTime]::Now`, come in `CREA_CATALOGO_MDB.ps1`.

### AA_ARCHIVIO_ACCESS cancellata (2026-12-12)
- Su richiesta esplicita dell'utente (eccezione alla regola 7). Il Cestino non era disponibile, cancellazione diretta. Contenuto (21 file) nel salvataggio `SALVATAGGI\RADICE_Backup\RADICE_Backup_2026_12_12` (126 voci in `_LISTA.TXT`).

### crate vuoto 50_SQLI (2026-12-12)
- Creato `50_SQLI` (crate `sqli`, livello 50, stato PROPOSTO) con `NUOVO_MICRO.ps1`, esteso al livello 50. Riga nel catalogo (22 righe, `.mdb` ricreato e coincidente), raccordo, master plan (23 nodi, 14 progetti di primo livello), 16 profili WT. Collaudo: fmt OK, clippy OK, 36 "test result: ok", nessun fallito.

### proposta SQLITE (livello 50) (2026-12-12)
- Scritta `97_REGOLE\SQLITE.md` (PROPOSTA, non costruita): un solo database SQLite per tutti i micro, tabelle `<NN>_<MICRO>_TB<NN>_<NOME>`, vuoto all'inizio e popolato dai progetti Access; solo lo schema `.sql` va in git. Aggiunta al master plan come servizio `SQLITE` (parole chiave `sqlite`, `database`), a CLAUDE.md e a RUST.md.
- Correzioni da segnalare all'utente: il nome `50_MSQLITE` (7 lettere) viola la regola dei 4 caratteri dei livelli 10-95 -> proposto `50_SQLI`; la logica dei micro non va nel crate 50 (R2), l'accesso passa dal trait `base_db` di `02_BASE`.


## INTERFACCIA

### libreria egui_custom: scheda dei componenti e voce nel master plan (2026-12-13)
- Studiata `C:\CASA\RUST_GIACOMO\egui_custom` (egui/eframe 0.37, 6 crate, 29 pagine `docs\*.md`, 17 esempi). Nuova scheda `96_LIB\EGUI_CUSTOM.md`: dove sta, crate, elenco dei `.md` dei componenti con breve descrizione, esempi, proposta d'uso (dipendenza, non copia; eventuale `lib_egui`). Candidata per la decisione D6, in modo provvisorio.
- `01_MASTER_PLAN\genera_master_plan.py`: nuova voce `SERVIZI > EGUI_CUSTOM`; parole chiave `egui`, `componenti`, `interfaccia` in `parole_chiave.csv`. Master plan rigenerato (avvisi 0, ESITO OK). Senza commit.
- Regola dell'utente: `egui_custom` **non va mai pushata** (sola lettura, niente commit); scritta in `96_LIB\CLAUDE.md` con la procedura per recepire i suoi aggiornamenti, rimando in `97_REGOLE\PROCESSO.md` (Git) e nella scheda.


## STRUMENTI DI LAVORO

### finestra ATTIVITA CLAUDE: stato e orologio a destra (2026-12-13)
- Richiesta dell'utente: vedere nella shell se Claude lavora o e' fermo, anche mentre ragiona. Nuovi `BAT\attivita_claude.py` (registratore chiamato dagli hook, una riga per evento in `LOG\CLAUDE_ATTIVITA\`) e `BAT\ATTIVITA_CLAUDE.ps1` (pannello a destra di Windows Terminal: LAVORO / RAGIONO / ASPETTO TE / FERMO con orologio ogni secondo e ultime attivita'; `-Apri` non apre doppioni).
- Hook in `.claude\settings.local.json` (personale, aggiunto al `.gitignore`): SessionStart (apre la finestra), UserPromptSubmit, Pre/PostToolUse, PostToolUseFailure, Notification, Stop; `showThinkingSummaries` attivo. Provati: gli hook scrivono gia' nel log in questa sessione, la finestra e' partita. Navigatore: menu `G`, voce 6. Regola in `97_REGOLE\PROCESSO.md` (Schede di Windows Terminal e Claude). Senza commit.

### riordino degli appunti personali e menu SUBLIME TEXT nel navigatore (2026-12-12)
- `README_APPUNTI_PERSONALI.md`: sezione IDEE riordinata per argomento (5 argomenti, 18 idee), titoli `##` (argomento) e `###` (idea, `NN.MM_`) che in Sublime si chiudono e si aprono; tra parentesi il numero vecchio (`ex NN`).
- Nuovo `BAT\RIORDINA_APPUNTI.ps1`: rinumera solo la sezione `## IDEE` (il resto del file non cambia), manda le idee scritte fuori argomento in `DA SMISTARE`, sposta un'idea se le si cambia il prefisso `NN.xx_`; controlla che nessuna riga di testo vada persa e salva prima una copia in `SALVATAGGI\RADICE_Backup`; `-Prova` scrive il risultato solo nel log (`LOG\APPUNTI`). Provato su una copia (idea nuova, idea sciolta, spostamento, seconda passata senza modifiche) e poi sul file vero.
- Navigatore: nuovo menu `T` SUBLIME TEXT (1 riordina, 2 prova, 3 apri il file in Sublime); altre procedure per Sublime si aggiungeranno qui o in un secondo menu. Master plan rigenerato.

### avvio di Claude nella cartella madre (2026-12-12)
- `AVVIA_CLAUDE_RUST_PROJECT.bat` spostato da `BAT` alla radice (`git mv`), accanto a `NAVIGATORE_RUST.bat`: si avvia subito con un doppio clic. Il navigatore lo richiama dalla radice (voci `G`-`1` e `C`): la logica dei profili resta in un solo posto. In `BAT` restano solo gli script di servizio.
- Riferimenti aggiornati in `NAVIGATORE.ps1`, `AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1`, `PROCESSO.md` e `README_RUST_PROJECT.MD`; master plan rigenerato (ESITO OK).

### Ctrl+V per tutto nel terminale e in Claude Code (2026-12-12)
- Su richiesta dell'utente (Alt+V scomodo): **Windows Terminal** `settings.json`: l'incolla del testo passa da `ctrl+v` a `ctrl+shift+v` (backup `settings.json.bak-2026-12-12_16-29-41` nella stessa cartella), cosi' `Ctrl+V` arriva a Claude Code. **Claude Code** `~/.claude/keybindings.json` (nuovo): contesto `Chat`, `ctrl+v` -> `chat:imagePaste`; `Alt+V` resta attivo.
- Da verificare dall'utente (non provato, serve una scheda nuova): `Ctrl+V` con un'immagine negli appunti; cosa fa `Ctrl+V` con del testo (se non incolla, usare `Ctrl+Shift+V`). Per tornare indietro: ripristinare il backup di `settings.json` e cancellare `keybindings.json`.


## REGOLE, PIANO E DECISIONI

### un solo CLAUDE.md, TODO_ e DONE_ nei livelli (2026-12-15)
- Decisione dell'utente: un solo `CLAUDE.md`, valido per Rust e per Access, nella radice; un solo `TODO.md` e un solo `DONE.md` nella radice; nei livelli solo `TODO_<NN>_<COD>.md` e `DONE_<NN>_<COD>.md` (nome della cartella: `TODO_04_SPES.md`). Motivo: un `CLAUDE.md` in un livello Claude lo carica insieme a quello della radice (confusione e doppioni).
- Il contenuto vero dei `CLAUDE.md` di livello è passato in `97_REGOLE`: `96_LIB` → nuovo `97_REGOLE\LIB.md`; tabella dei crate di `02_BASE` → `DIPENDENZE.md` (R4); crate `master` di `99_MASTER` → `PROCESSO.md` (Consegna, "Crate master"). Tolti i 19 `CLAUDE.md` di livello (`git rm`), `ACCESS\CLAUDE.md` (fuori da git) rinominato `CLAUDE_SUPERATO.txt`; `TODO.md`/`DONE.md` dei 19 livelli rinominati con `git mv`. Ciò che vale per un solo livello va nel suo `README_<COD>.MD`.
- Adattati: modello dei micro (`02_BASE\TEMPLATE_MICRO`: tolto `CLAUDE.md.tpl`, `TODO_@LIV@_@COD@.md.tpl`, `DONE_@LIV@_@COD@.md.tpl`), `BAT\CONTROLLA_LIVELLI.ps1` (cerca `TODO_`/`DONE_` e segnala come errore un `CLAUDE.md`, un `TODO.md` o un `DONE.md` in un livello), `BAT\NAVIGATORE.ps1` (voce `D` mostra `TODO_<cartella>.md`, tolta la voce `K`), `BAT\RICOSTRUISCI_DA_GITHUB.ps1`, `01_MASTER_PLAN\genera_master_plan.py` (documenti dei livelli, INDICE TODO e DONE), `99_MASTER\master\src\albero.rs` e il suo test; testi in `CLAUDE.md`, `DIPENDENZE.md` (R6), `NAVIGATORE.md`, `PROCESSO.md`, `RUST.md`, `EGUI_CUSTOM.md`, `README_RUST_PROJECT.MD`, `TODO.md`; nota in `PIANO_PROGETTO_RUST.md` (6.1). Master plan e `NAVIGATORE_VOCI.md` rigenerati (avvisi 0).
- Collaudo: `cargo fmt --all --check` OK, `cargo clippy --workspace -- -D warnings` OK (resta il solo avviso noto di `egui_custom`), `cargo test --workspace` OK; `CONTROLLA_LIVELLI.ps1` dà solo l'errore voluto di `20_UTIL`.
- Una domanda dell'utente: "nel progetto Rust e nei `.mdb` le stesse regole di costruzione degli oggetti?" Sì: `97_REGOLE\NOMI.md` è una regola sola per cartelle, crate e oggetti Access (vedi la rinomina di `04_SPES` in ACCESS E SQLITE).

### DONE e TODO per argomento, indice unico in CLAUDE.md, ordine di lettura (2026-12-14)
- Decisioni dell'utente: una **tabella unica** degli argomenti, una spiegazione in un solo posto. Il posto scelto è `CLAUDE.md`, sezione **Indice per argomento**, perché si legge a ogni sessione. Ha preso il posto della tabella "Dove si trova la regola" e per ogni argomento dà: se devi…, regola, codice principale.
- `CLAUDE.md`, "Prima di tutto", punto 4: **ordine di lettura** per sapere cosa è stato fatto: indice → regola → DONE → TODO → solo alla fine il codice, con una ricerca mirata. "I tre file di ogni livello" descrive la nuova forma di DONE e TODO della radice.
- `DONE.md` riordinato in 10 sezioni `## ARGOMENTO`, con le 88 voci come `### titolo (data)`. Lo script di verifica ha confrontato le 241 righe di contenuto: sono identiche, nessuna persa.
- `TODO.md` riscritto: ATTIVE ridotte a 3 (erano 6), con l'argomento tra parentesi quadre; passo 0 = prossima fase; una sezione `### ARGOMENTO` per argomento. Tolte 4 righe doppie o superate: "Nessuna in corso. Prossimo passo: F7" e "Prossima fase F7" (già nel passo 0); "Il salvataggio locale si lancia con…" e "I database Access… non vanno su git" (già in `PROCESSO.md`). Corretta la nota "voce `Z` da costruire": la voce è costruita.
- `01_MASTER_PLAN\genera_master_plan.py`: pagina nuova **SERVIZI > INDICE PER ARGOMENTO**. Mostra la tabella di `CLAUDE.md` con, per ogni argomento, i collegamenti alle sezioni di DONE e TODO, quante voci ci sono e la data dell'ultima; se in DONE o TODO manca la sezione di un argomento, dà un avviso. REGOLE IN BREVE ora legge la tabella nuova, e INDICE DONE prende le voci più recenti per data. Master plan rigenerato con 0 avvisi.

### principi del progetto in cima a CLAUDE.md (2026-12-13)
- Dichiarati dall'utente e scritti nella nuova sezione **Principi** di `CLAUDE.md`: semplificare strutture e procedure, codice di sviluppo condiviso, navigatore al centro del controllo e dell'avvio, regole e disposizioni in un solo posto, `TODO.md`/`DONE.md` come unica traccia. Ogni proposta si misura su questi punti. Senza commit.

### allineamento di regole, commit, push, salvataggi e master plan (2026-12-12)
- **Master plan:** nuova pagina di servizio **GIT E REPOSITORY** (regole di git, file hash e salvataggi lette da `PROCESSO.md`, piu' tabella di tutte le repository con `.git` locale e `origin` letti dal disco); colonna **Repository GitHub** (`RUST_<NN>_<COD>`) nel catalogo; parole chiave `git`, `repository`, `github`, `commit`, `push`, `hash`, `salvataggi` portano alla pagina.
- **Salvataggi:** `SALVATAGGIO_LOCALE_7ZIP.BAT` scrive nel log lo stato git della radice e della cartella salvata (ogni cartella porta con se' il suo `.git`); regola scritta in `PROCESSO.md`.
- **Regole:** `PROCESSO.md` (stato di attuazione, salvataggi e git), `CLAUDE.md`, `PIANO_PROGETTO_RUST.md` (nomi con `RUST_`, servizi, commit/push collettivi o parziali), `TODO.md`.
- **Commit collettivo** (`GIT_REPOSITORY.ps1 -Tutte`, file hash generato prima di `RUST_95_HASH`): 21 repository locali; 4 micro di `05_COND` non esistono ancora.
- **Push: non eseguito** (serve `SI`, regola 9).

### fase F2: regole (2026-12-12)
- `CLAUDE.md` della radice ridotto da 893 righe (75 KB) a un indice di circa 80 righe: regole d'oro, dove si trova ogni regola, collaudo, stato di attuazione, decisioni aperte. L'originale Access è intero in `AA_ARCHIVIO_ACCESS\MSYS_ACCESS_2026-12-12\CLAUDE_MSYS_ACCESS.md` (copia verificata identica prima della sostituzione).
- Regole in `REGOLE\`, cinque file: `NOMI.md`, `DIPENDENZE.md` (R1-R9 adattate), `RUST.md`, `ACCESS.md`, `PROCESSO.md` (git, salvataggi, log, navigatore, consegna, master plan).
- `TODO.md` e `DONE.md` della radice contengono solo le attività Rust; le liste Access sono archiviate nella stessa cartella.
- Albero delle cartelle aggiunto a `README_RUST_PROJECT.MD`.

### README unico (2026-12-12)
- `README_RUST_PROJECT.MD` (ex `REAME_MSYS_PROJECT.MD`) riscritto: finalita', tre file per livello, consegna con il master a livello 99, tabella dei livelli, catalogo completo, regola dei nomi, flusso di lavoro. Tolto l'incarico a Claude (ora nel piano), corretti percorso e refusi. Il file e' stato rinominato `README_RUST_PROJECT.MD` (README unico, richiesta dell'utente): il vecchio `REAME_MSYS_PROJECT.MD` non esiste piu'.

### fase F1 (2026-12-12): scheletro e pulizia
- `23_BAT` (bat Access, con il suo `.git`) spostata in `AA_ARCHIVIO_ACCESS\23_BAT_ACCESS`: `git fsck` pulito, stato pulito, nulla cancellato. `23_BAT` ricreata vuota.
- Cartelle rinominate secondo il catalogo (vuote): `02_COND`, `05_LOTT`, `01_CASA\01_AUTO` (con `01_ASSI`, `01_BOLL`, `01_LIBR`), `01_IMUU`, `01_SPES`, `01_TARI`; create `03_LLPP\03_MANU`, `03_PATR`, `00_BASE`, `99_MASTER`, `07_LIB`, `REGOLE`.
- `Cargo.toml` di workspace (edition 2024, resolver 3, lint comuni), primo crate `00_BASE\base_err` con un test.
- `.gitignore` nuovo (vecchio copiato in `AA_ARCHIVIO_ACCESS`), `.gitattributes`, `README_RUST_PROJECT.MD`, `git init -b main` (nessun commit, nessun remote).
- Verifica: `cargo check`, `fmt --check`, `clippy -D warnings`, `test`: tutto verde.


Elenco delle attivita' gia' completate. Le attivita' in corso e da fare sono in `TODO.md`. La stessa lista e' in `CLAUDE.md`, sezione 4: i file devono restare uguali.

Aggiornato: 2026-12-11
