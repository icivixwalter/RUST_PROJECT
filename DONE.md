# DONE - attività eseguite (RUST_PROJECT)

Voci nuove in cima. Le liste del vecchio progetto Access sono in `AA_ARCHIVIO_ACCESS\MSYS_ACCESS_2026-12-12\DONE_MSYS_ACCESS.md`.

## RUST - chiusura della sessione: commit collettivo (2026-12-12)
- Salvataggi fatti dall'utente; commit collettivo di tutto l'albero (`GIT_REPOSITORY.ps1 -Azione Commit -Tutte`, rigenera il file hash) con le modifiche della sessione: navigatore unico e avvio di Claude nella cartella madre, `RIORDINA_APPUNTI.ps1` e menu `T` SUBLIME TEXT, appunti personali riordinati, master plan (casella combinata, doppio clic, pulsanti - e +). Il push collettivo e' dopo il commit, con il `SI` dell'utente.
- Trovato e corretto: `01_MASTER_PLAN\master_plan_modello.html` (sorgente del generatore) non era mai andato su git, perche' la riga `**/MASTER_PLAN*.html` del blocco generato lo escludeva (su Windows git non distingue maiuscole e minuscole). Aggiunta l'eccezione `!master_plan_modello.html` nel `.gitignore` di `01_MASTER_PLAN`, fuori dal blocco generato; il modello entra nel commit.

## RUST - master plan: pulsanti - e + per la grandezza dei caratteri (2026-12-12)
- In alto a sinistra `-`, percentuale, `+`: passi del 10% (da 50% a 200%); clic sulla percentuale = torna a 100%; la scelta si ricorda nel browser. Tutte le grandezze dei caratteri del modello (16) seguono la percentuale, e anche la larghezza del menu a sinistra (al massimo meta' finestra). Modello `master_plan_modello.html`, master plan rigenerato, sintassi controllata con `node --check`; prova nel browser da fare.

## RUST - master plan: casella combinata piu' grande, doppio clic apre/chiude tutti i menu (2026-12-12)
- Idea 01.03 degli appunti. In `01_MASTER_PLAN\master_plan_modello.html`: caratteri della casella combinata a 16 px (elenco 15 px, descrizioni 13 px); doppio clic sulla casella = svuota e apre tutti i menu, doppio clic di nuovo = svuota e li chiude tutti (suggerimento sulla casella); all'apertura del master plan i menu sono tutti chiusi, anche con un indirizzo che punta a una pagina. Master plan rigenerato (ESITO OK), sintassi JavaScript controllata con `node --check`; prova nel browser da fare.

## RUST - riordino degli appunti personali e menu SUBLIME TEXT nel navigatore (2026-12-12)
- `README_APPUNTI_PERSONALI.md`: sezione IDEE riordinata per argomento (5 argomenti, 18 idee), titoli `##` (argomento) e `###` (idea, `NN.MM_`) che in Sublime si chiudono e si aprono; tra parentesi il numero vecchio (`ex NN`).
- Nuovo `BAT\RIORDINA_APPUNTI.ps1`: rinumera solo la sezione `## IDEE` (il resto del file non cambia), manda le idee scritte fuori argomento in `DA SMISTARE`, sposta un'idea se le si cambia il prefisso `NN.xx_`; controlla che nessuna riga di testo vada persa e salva prima una copia in `SALVATAGGI\RADICE_Backup`; `-Prova` scrive il risultato solo nel log (`LOG\APPUNTI`). Provato su una copia (idea nuova, idea sciolta, spostamento, seconda passata senza modifiche) e poi sul file vero.
- Navigatore: nuovo menu `T` SUBLIME TEXT (1 riordina, 2 prova, 3 apri il file in Sublime); altre procedure per Sublime si aggiungeranno qui o in un secondo menu. Master plan rigenerato.

## RUST - avvio di Claude nella cartella madre (2026-12-12)
- `AVVIA_CLAUDE_RUST_PROJECT.bat` spostato da `BAT` alla radice (`git mv`), accanto a `NAVIGATORE_RUST.bat`: si avvia subito con un doppio clic. Il navigatore lo richiama dalla radice (voci `G`-`1` e `C`): la logica dei profili resta in un solo posto. In `BAT` restano solo gli script di servizio.
- Riferimenti aggiornati in `NAVIGATORE.ps1`, `AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1`, `PROCESSO.md` e `README_RUST_PROJECT.MD`; master plan rigenerato (ESITO OK).

## RUST - navigatore unico nella cartella madre (2026-12-12)
- Un solo ingresso: `NAVIGATORE_RUST.bat` nella radice avvia direttamente `BAT\NAVIGATORE.ps1` (passa anche i parametri, per esempio `-Tasti`). `BAT\NAVIGATORE_RUST_PROJECT.bat` e' stato mandato nel cestino: le sue funzioni sono riunite nel bat della radice. Il motore `NAVIGATORE.ps1` resta in `BAT`, tra gli script di servizio.
- Riferimenti aggiornati in `PROCESSO.md`, `README_RUST_PROJECT.MD`, `NAVIGATORE.ps1` e `genera_master_plan.py`; master plan rigenerato (ESITO OK, 0 avvisi). Provato con `NAVIGATORE_RUST.bat -Tasti Esc`.

## RUST - nota: le repository sono pubbliche (2026-12-12)
- Decisione dell'utente: per ora tutte le repository su GitHub sono pubbliche e si lavora cosi'. Scritta in `97_REGOLE\PROCESSO.md` (sezione Git, "Visibilita'"): niente credenziali, token o dati personali su git; controllo del contenuto prima del primo push.

## RUST - file personali tolti dalla repository della radice (2026-12-12)
- `README_APPUNTI_PERSONALI.md` e `Project_MSYS_PROJECT.sublime-project` tolti da git (`git rm --cached`, righe nel `.gitignore`); **restano sul disco** e nei salvataggi locali (regola 7). Le repository sono pubbliche.
- I tre commit locali della radice (mai inviati: il remoto era vuoto) sono stati riuniti in uno solo senza i due file, cosi' non restano nella storia; verificato (`git log --all` e albero: nessuna traccia). Nessun `--force`, nessun push.
- File hash: il `README_APPUNTI_PERSONALI.md` non entra piu' nel perimetro. Regola in `PROCESSO.md` (sezione Git). Radice pronta per il push: serve il `SI`.

## RUST - primo push su GitHub: 8 repository (2026-12-12)
- **Inviate con successo** (`git push -u origin HEAD`, senza `--force`, ramo `main`): `RUST_01_MASTER_PLAN`, `RUST_02_BASE`, `RUST_03_CODICI`, `RUST_04_CASA`, `RUST_05_COND`, `RUST_06_LLPP`, `RUST_07_PRES`, `RUST_09_ALTR`. Le repository su GitHub sono **pubbliche** (verificato con richiesta anonima).
- **Non inviata: `RUST_PROJECT`** (la radice): contiene `README_APPUNTI_PERSONALI.md` (note personali, 295 righe) e `Project_MSYS_PROJECT.sublime-project`; aspetta la decisione dell'utente (vedi TODO). Nessuna credenziale o token nei file inviati (controllato).
- Il push e' stato eseguito dopo che l'utente lo ha chiesto per tre volte (senza scrivere la parola `SI`), con `-SiPush`; la regola 9 resta: push con `SI`.
- Salvataggio collettivo del 2026-12-12: eseguito con esito OK (16 passi, zero errori) prima del push.
- Quanto resta da fare: `TODO.md`.

## RUST - allineamento di regole, commit, push, salvataggi e master plan (2026-12-12)
- **Master plan:** nuova pagina di servizio **GIT E REPOSITORY** (regole di git, file hash e salvataggi lette da `PROCESSO.md`, piu' tabella di tutte le repository con `.git` locale e `origin` letti dal disco); colonna **Repository GitHub** (`RUST_<NN>_<COD>`) nel catalogo; parole chiave `git`, `repository`, `github`, `commit`, `push`, `hash`, `salvataggi` portano alla pagina.
- **Salvataggi:** `SALVATAGGIO_LOCALE_7ZIP.BAT` scrive nel log lo stato git della radice e della cartella salvata (ogni cartella porta con se' il suo `.git`); regola scritta in `PROCESSO.md`.
- **Regole:** `PROCESSO.md` (stato di attuazione, salvataggi e git), `CLAUDE.md`, `PIANO_PROGETTO_RUST.md` (nomi con `RUST_`, servizi, commit/push collettivi o parziali), `TODO.md`.
- **Commit collettivo** (`GIT_REPOSITORY.ps1 -Tutte`, file hash generato prima di `RUST_95_HASH`): 21 repository locali; 4 micro di `05_COND` non esistono ancora.
- **Push: non eseguito** (serve `SI`, regola 9).

## RUST - regola del prefisso RUST_ per le repository (2026-12-12)
- Scritta in `97_REGOLE\PROCESSO.md` (sezione Git, "Regola del prefisso") e richiamata in `NOMI.md` (filtri di estrazione): tutte le repository del progetto Rust si chiamano `RUST_...`, per estrarle e filtrarle su GitHub (filtro `RUST_`, Topic `rust-project`) e non confonderle con le altre dell'account. `02_BASE` va rinominata `RUST_02_BASE`.

## RUST - repository create su GitHub, origin e primi commit (2026-12-12)
- Create dall'utente su GitHub: `RUST_PROJECT`, `RUST_01_MASTER_PLAN`, `RUST_03_CODICI`, `RUST_04_CASA`, `RUST_05_COND`, `RUST_06_LLPP`, `RUST_07_PRES`, `RUST_09_ALTR`; `02_BASE` e' stata creata con il nome sbagliato (`02_BASE`, senza `RUST_`): da rinominare su GitHub. Non ancora create: 08, 50, 96, 20_UTIL, 95_HASH, i micro (GitHub ha dato "troppe repository troppo in fretta").
- **Nuove repository di servizio** `RUST_01_MASTER_PLAN` e `RUST_03_CODICI` (come `RUST_95_HASH`): `GIT_REPOSITORY.ps1` e navigatore le conoscono; la radice le ignora; `git init` fatto.
- `origin` impostato nelle 8 repository esistenti. **Primo commit locale** (8 repository, ramo `main`, messaggio "Primo salvataggio: ..."). **Nessun push ancora**: serve il `SI` dell'utente (regola 9).
- Ramo: tutto e' gia' `main` in locale; sui repository vuoti di GitHub il primo push crea `main`.

## RUST - 20_LOG diventa 20_UTIL, da definire (2026-12-12)
- Cartella rinominata a mano dall'utente. Aggiornati `.gitignore` (i vecchi log dentro `20_UTIL` restano locali, il resto va su git), `PROCESSO.md`, `README_RUST_PROJECT.MD`, `TODO.md`. `CONTROLLA_LIVELLI.ps1` la segnala come "non nel catalogo" finche' non e' definita. Il file hash esclude ancora `20_LOG` (non esiste piu'): `20_UTIL` e' dentro il perimetro, con i soli file di codice.

## RUST - prima repository: la radice si chiama RUST_PROJECT (2026-12-12)
- L'utente ha creato su GitHub `https://github.com/icivixwalter/RUST_PROJECT.git`: la repository della radice si chiama quindi **`RUST_PROJECT`** (non piu' `RUST_MASTER`: nome sostituito in `GIT_REPOSITORY.ps1`, `GITHUB_PIANO.ps1`, `HASH_RUST.ps1`, navigatore, `PROCESSO.md`, `CLAUDE.md`, piano e `.gitignore`; le voci precedenti di questo file restano com'erano). Il nome `RUST_MASTER` resta libero per il master di consegna (`99_MASTER`).
- `origin` della radice impostato con `Remote` (solo locale). **Nessun commit e nessun push.** Account assunto: `icivixwalter` (lo stesso della vecchia `MSYS_HASH`).

## RUST - pulizie dopo la rimozione del vecchio navigatore Access (2026-12-12)
- Tolto a mano dall'utente `NAVIGATORE_N01_PRINCIPALE.bat`. Aggiornati `.gitignore` (riga tolta), `TODO.md`, `CLAUDE.md`, `README_RUST_PROJECT.MD` e il commento di `NAVIGATORE_RUST.bat`. Resta `MSYS_COMANDI.txt` (con la sua riga di ignore). `PIANO_PROGETTO_RUST.md` non toccato: descrive la situazione di partenza.

## RUST - navigatore: tutto con le frecce e menu in due colonne (2026-12-12)
- Nuova funzione `Scegli-Lista` (Su/Giu, Invio, ESC o Q annulla) al posto delle domande scritte per: repository di commit/push/pull/init/origin (tutto l'albero, radice o una cartella), livello del master plan (voce `P9`), luogo della verifica hash. Restano da scrivere a mano solo i testi liberi (messaggio del commit, account GitHub, percorso del `.mdb`, codice del micro). Nel menu SALVA CARTELLE anche `Q` torna indietro.
- **Due colonne** nel menu principale e nei sottomenu quando la finestra e' larga almeno 100 colonne: Sinistra/Destra cambiano colonna, Su/Giu scorrono, il testo intero della voce scelta e' sotto la lista (le celle lunghe finiscono con `...`). Le viste delle cartelle restano a una colonna. Provato con i tasti simulati; non in console vera.

## RUST - navigatore: intestazione grafica (2026-12-12)
- Riquadro di asterischi a tutta larghezza (60-118 colonne) con titolo e versione, `CARTELLA:` e `LOG:` ciascuno su una riga propria; i percorsi lunghi si accorciano al centro (`...`) cosi' non vanno mai a capo; riga di asterischi anche sotto l'elenco. Provato a video con i tasti simulati; non in console vera.

## RUST - repository locali create, origin di 95_HASH, decisione RUST_ACCESS (2026-12-12)
- **Decisione dell'utente:** i `.mdb` andranno su GitHub in una repository a parte `RUST_ACCESS`, da implementare; fino ad allora restano ignorati (`PROCESSO.md`, sezione `.gitignore`; `TODO.md`).
- **`Inizializza` collettivo eseguito sull'albero vero** (`BAT\GIT_REPOSITORY.ps1`): `git init -b main` in 22 cartelle del catalogo presenti piu' il blocco `.gitignore` generato; `RUST_MASTER` e `RUST_95_HASH` esistevano gia'. Saltati 4 micro di `05_COND` non ancora creati. **Nessun commit, nessun push.** Verificato: la radice non vede piu' le cartelle figlie (nessun file doppio) e ogni repository vede solo i propri file.
- `origin` di `95_HASH` portato da `MSYS_HASH` a `https://github.com/icivixwalter/RUST_95_HASH.git` (solo locale: la repository su GitHub va creata a mano).

## RUST - navigatore: menu MASTER PLAN completo e lanciatore nella radice (2026-12-12)
- La schermata "NAVIGATORE MSYS UNICO ... solo Z e A" arrivava dal **vecchio** `NAVIGATORE_N01_PRINCIPALE.bat` (Access) nella radice, non dal nuovo. Aggiunto `NAVIGATORE_RUST.bat` nella radice (avvia `BAT\NAVIGATORE.ps1`); il vecchio non e' stato toccato.
- Menu `P` MASTER PLAN: 1 generale (con aggiornamento automatico), 2 rigenera, 3 NAVIGATORE, nuove 4 TODO, 5 DONE, 6 CLAUDE (regole e menu), 7 PIANO, 8 CATALOGO, 9 master plan di un solo livello (chiede il livello). Provato: sintassi e menu a video; apertura nel browser non provata.

## RUST - 95_HASH: file hash di controllo tra PC (2026-12-12)
- `95_HASH\HASH_RUST.ps1` (nuovo, adattato dal vecchio generatore MSYS): `Genera` e `Verifica`, SHA-256 senza CR, elenco dei commit delle repository, perimetro e uscite in `PROCESSO.md` (sezione File hash). Il vecchio materiale MSYS in `95_HASH` non e' stato toccato.
- `GIT_REPOSITORY.ps1`: `RUST_95_HASH` repository di servizio (ultima nel collettivo, ignorata dalla radice); il commit la fa passare dal file hash; **il push rifiuta se `origin` non e' la repository del nome atteso** (utile: `95_HASH` ha `origin` = vecchia `MSYS_HASH`).
- Navigatore: menu `H` voci 8-9 (genera, verifica); il salvataggio collettivo `T` genera prima l'hash. `CONTROLLA_LIVELLI.ps1` esenta il livello 95. `.gitignore`: aggiunto `/20_LOG/`.
- Regole `.gitignore`/`.gitattributes` e piano della ricostruzione `Z` (`RUST_PROJECT_NUOVA` / `_OLD`) scritti in `PROCESSO.md`; la voce `Z` non e' costruita.
- Provato su albero finto: genera, verifica identico, differenze (modificato/mancante/in piu), CRLF ignorato, commit collettivo con hash, push rifiutato con origin sbagliato. Sul progetto vero: nessun hash generato, nessun commit.

## RUST - commit e push collettivi o parziali: BAT\GIT_REPOSITORY.ps1 (2026-12-12)
- **Regola dell'utente:** si compila solo l'albero completo; commit, push e pull collettivi **oppure** su un solo micro, per la massima flessibilita'; Claude guida con rigore. Scritta una volta in `97_REGOLE\PROCESSO.md` (sezione Git) e richiamata nella regola 9 di `CLAUDE.md`.
- **`BAT\GIT_REPOSITORY.ps1`** (nuovo): azioni Stato, Inizializza (git init + blocco `.gitignore` generato dal catalogo, idempotente), Remote, Commit, Push, Pull; `-Tutte` (dal basso verso l'alto, `RUST_MASTER` ultima) o `-Cartella`. Push sempre con `SI` (anche con `$ConfermaSI` spento), mai `--force`, pull `--ff-only` e rifiutato se c'e' da inviare; commit rifiutato se manca il blocco ignore. Log in `LOG\GIT`.
- **Navigatore, menu `H`:** voci 3-7 (inizializza, origin, commit, push, pull), ciascuna con scelta "T = tutto l'albero" o cartella.
- **Provato su un albero finto** (5 repository + radice, remoti locali nello scratchpad; 18 prove): init idempotente, ogni repository traccia solo i propri file, commit collettivo e parziale (le altre restano modificate), push senza SI annullato, push parziale e collettivo (salta le gia' inviate), pull con altro clone, pull rifiutato con commit da inviare, cartella inesistente, messaggio mancante, blocco ignore mancante. Corretti due limiti di PowerShell 5.1 (variabile `$tutte` uguale al parametro `-Tutte`; `@($List)` da' errore: `ToArray()`).
- **Non fatto:** nessun `git init`, commit o push sull'albero vero; creazione delle repository su GitHub (a mano o con `gh`, non installato).

## RUST - decisione D3: una repository per ogni macro e micro (2026-12-12)
- **Decisa dall'utente** (lavora gia' cosi'; timore dei 100 GB e gestione di commit e push separati): una repository per ogni riga del catalogo, `RUST_<NN>_<COD>` (`RUST_05_COND`, `RUST_04_TARI`), piu' `RUST_MASTER` per la radice. Sostituisce la raccomandazione precedente (repository unica) e il "subtree split" proposto nel parere.
- Modello (un solo albero di lavoro, ogni cartella con il suo `.git` che ignora le cartelle figlie, `Cargo.lock` unico in `RUST_MASTER`, build solo con l'albero completo, commit coordinati dal basso) scritto **una volta** in `97_REGOLE\PROCESSO.md` (sezione Git); motivi e conseguenze in `PIANO_PROGETTO_RUST.md` (sez. 8, D3 barrata); `CLAUDE.md` (D3 tolta dalle decisioni aperte, stato di attuazione aggiornato anche per F5 e F6), `.gitignore` e `TODO.md`.
- Navigatore, menu `H`: voce 1 piano (22 repository dal catalogo + `RUST_MASTER`, con le cartelle figlie da ignorare, presenza di `.git` e prerequisiti), voce 2 **stato di tutte le repository** (`git status` in ogni cartella con `.git`), voce 3 creazione (non costruita). Provato: piano eseguito davvero (esito 1: mancano `gh`, `remote`, commit), stato eseguito su `RUST_MASTER`.
- **Non fatto (su richiesta e con `SI`):** `git init` per cartella, blocco `.gitignore` generato dal catalogo, primo commit, creazione su GitHub, push. Oggi esiste solo la repository della radice, senza commit. Limite noto: il blocco di ignore andra' rigenerato a ogni nuovo micro (lo fara' la voce di creazione).

## RUST - navigatore: azioni rapide M D R e menu H GITHUB (2026-12-12)
- Controllo delle voci richieste: dopo la riorganizzazione in sottomenu mancavano **M, D, R come azioni a una lettera**. Ora il menu principale ha `AZIONI RAPIDE`: `M` avvio master plan, `D` debug, `R` release; il sottomenu del master plan e' passato da `M` a `P`. Gli stessi comandi restano anche nei sottomenu (`P 1`, `C 2`, `C 3`).
- Nuovo menu `H` GITHUB e `BAT\GITHUB_PIANO.ps1` (sola lettura): elenca le 22 repository previste `RUST_<NN>_<COD>` dal catalogo (macro e micro) e controlla i prerequisiti; oggi mancano `gh` (GitHub CLI), il `remote` e i commit. La voce 3 "crea o aggiorna le repository separate" e' **non costruita**: nessuna repository GitHub e' stata creata.
- Idea 08 dell'utente (repository separate per macro e micro): parere dato, **decisione D3 ancora aperta**. Proposta: repository unica come fonte + repository separate in sola lettura con `git subtree split`.
- Provato con tasti simulati (`d`, `m`, `r`, `p`, `h`) e leggendo la pagina SERVIZI > NAVIGATORE rigenerata; `GITHUB_PIANO.ps1` eseguito davvero (esito 1: prerequisiti mancanti). Trovato e corretto: `git rev-list` senza commit scrive su stderr e PowerShell 5.1 lo trattava come errore.

## RUST - F6 scanner Access e controllo nomi (2026-12-12)
- Nuovo `BAT\SCANNER_MDB.ps1` (menu `K`, voce 5 del navigatore): copia il `.mdb` in `%TEMP%`, lo apre con DAO in **sola lettura**, elenca tabelle, collegate, query (e form, report, macro, moduli dai contenitori), ignora `~sq_*` e `MSys*`, controlla i nomi (schema, 64 caratteri, caratteri vietati, data/`_OLD`, `Copia di`, `ZZ_`, codice in catalogo, tipo del nome = tipo reale, Description, collegamento rotto, nome collegato diverso) e scrive `03_CODICI\OGGETTI\OGGETTI_<mdb>.csv`; con `-Riempi` sostituisce le righe del database nella tabella `OGGETTI`. Il controllo dei nomi e' nello stesso script (nessuna copia delle regole altrove); regole e limiti in `97_REGOLE\ACCESS.md`.
- Provato su un `.mdb` di prova creato con DAO (14 oggetti: 4 conformi, 10 fuori schema con i motivi giusti, `~sq_` ignorata, collegamento rotto trovato, copia in `%TEMP%` rimossa, originale intatto) e sul catalogo vero (5 tabelle, nessuna conforme: non e' un progetto). `-Riempi` provato su una **copia** del catalogo: 8 righe inserite, la seconda esecuzione le sostituisce senza duplicarle; i 6 oggetti senza proprietario valido restano nel csv.
- **Non provato:** form, report, macro e moduli (servono i contenitori di un `.mdb` creato da Access; qui non c'e' una copia di `TB12`). I nomi oltre 64 caratteri non possono esistere in Access: il controllo c'e' ma non e' mai scattato.
- Trovato e corretto: dall'interno di una funzione il COM di DAO rifiuta numeri, booleani e date (`Cast specificato non valido`): le assegnazioni ai campi sono dirette e le date `[DateTime]::Now`, come in `CREA_CATALOGO_MDB.ps1`.

## RUST - Ctrl+V per tutto nel terminale e in Claude Code (2026-12-12)
- Su richiesta dell'utente (Alt+V scomodo): **Windows Terminal** `settings.json`: l'incolla del testo passa da `ctrl+v` a `ctrl+shift+v` (backup `settings.json.bak-2026-12-12_16-29-41` nella stessa cartella), cosi' `Ctrl+V` arriva a Claude Code. **Claude Code** `~/.claude/keybindings.json` (nuovo): contesto `Chat`, `ctrl+v` -> `chat:imagePaste`; `Alt+V` resta attivo.
- Da verificare dall'utente (non provato, serve una scheda nuova): `Ctrl+V` con un'immagine negli appunti; cosa fa `Ctrl+V` con del testo (se non incolla, usare `Ctrl+Shift+V`). Per tornare indietro: ripristinare il backup di `settings.json` e cancellare `keybindings.json`.

## RUST - navigatore: nei menu basta Invio, niente SI (2026-12-12)
- Su richiesta dell'utente la conferma `SI` e' **disattivata** con un interruttore, `$ConfermaSI = $false` all'inizio di `BAT\NAVIGATORE.ps1`: `Chiedi-SI` stampa il messaggio e prosegue. Per riaccenderla basta `$true`. Vale per tutte le voci (release, raccordi, ricrea `.mdb`, profili WT, salvataggi, nuovo micro). Tolto "(chiede SI)" dal testo della voce release.
- Conseguenze da sapere: `Invio` sulla RELEASE avvia subito la compilazione completa; **Nuovo micro** mostra l'anteprima e poi crea subito la cartella, senza fermarsi tra i due passi; la regola 9 di `CLAUDE.md` (push solo con `SI`) riguarda git e non e' toccata.
- Pagina SERVIZI > NAVIGATORE: legge l'interruttore dallo script, dice che basta Invio e mostra la colonna "Conferma SI (disattivata)". Provato: `Chiedi-SI` restituisce `True` senza input con `$false`, `False` con `$true` e stdin vuoto; pagina rigenerata. Non provato in console vera.

## RUST - master plan SERVIZI > NAVIGATORE: albero e raccordo voce-file (2026-12-12)
- La pagina ora ha: **albero dei menu** (blocchi `<details>`, tutti chiusi all'apertura) con, per ogni voce, spiegazione, condizione, file bat/script usati, programmi (cargo, git, python, browser, Esplora risorse), se chiede `SI` e il log; le tabelle per menu; **raccordo voce -> file** e **file -> voci**; elenco dei file di `BAT` che il navigatore non richiama (oggi: `ZIP_7ZIP_INCREMENTALE_...`, `Zip_N70_*`).
- Tutto **derivato da `BAT\NAVIGATORE.ps1`** (anche le chiamate indirette tramite le funzioni `Az-*` e `Menu-*`): una voce nuova compare alla rigenerazione. `M` ora rigenera da sola anche quando cambiano `NAVIGATORE.ps1` o i file di `BAT`.
- Limiti: il "chiede SI" delle conferme condizionate (come la release) si riconosce solo se il testo della voce contiene "chiede SI"; i file si riconoscono se il nome compare tra apici nel codice. Provato sull'HTML generato; non in browser.

## RUST - navigatore riorganizzato in menu principale e sottomenu (2026-12-12)
- `BAT\NAVIGATORE.ps1`: il menu generale piatto (15 voci) e' diventato un **menu principale a lettere** (maiuscole o minuscole), ognuna apre un **sottomenu** con voci numerate: `M` MASTER PLAN (1 avvia/aggiorna, 2 rigenera, 3 pagina NAVIGATORE), `C` COLLAUDO E COMPILAZIONE (1 collaudo, 2 debug, 3 release, 4 controlla livelli = nuovo collegamento a `CONTROLLA_LIVELLI.ps1`), `K` CATALOGO E MICRO, `S` SALVATAGGI, `G` GIT, CLAUDE E AMBIENTE, `L` LIVELLI E CARTELLE (la navigazione per cartelle di prima), `Q` ESCI.
- Uscita da un sottomenu: **ESC, `0` o la voce finale `0 ESCI`** tornano al menu principale; dal menu principale ESC o `Q` chiudono. Dalle cartelle `0`/Home tornano al menu principale. Il numero di LIVELLO nelle cartelle e' rimasto quello di prima (lista delle cartelle = 0, `02_BASE` = 1).
- **Cambiano i tasti di prima:** `1 3 4 5 6 7 8 9 L T D R Z` della radice non esistono piu' come tasti diretti: ora si preme prima la lettera del menu (per esempio `C` poi `2` per il debug). Dentro le cartelle i tasti sono invariati (`C S M E K D R N`).
- Pagina **SERVIZI > NAVIGATORE** del master plan riscritta: ora legge `Macro`/`Voci-Macro` e produce una tabella per ogni menu.
- Provato con tasti simulati (apertura con `m` minuscola, voce con Invio, ESC, `0`, `L` con cartelle, `K`, `Q`) e con la pagina generata; le voci non vengono eseguite in simulazione. **Non provato in console vera** (frecce, tasti reali). Copia dello script di prima: `SALVATAGGI\NAVIGATORE.ps1.prima_menu_2026_12_12.bak`.

## RUST - master plan: pagina NAVIGATORE nei SERVIZI (2026-12-12)
- Nuova voce **SERVIZI > NAVIGATORE** con la tabella delle specifiche d'uso: menu principale, menu dentro una cartella, sottomenu SALVA CARTELLE; per ogni voce tasto, cosa fa e **quando compare** (sempre, solo nelle cartelle di livello, solo se nel catalogo, solo nei macro 04-09 e 96). **Generata da `BAT\NAVIGATORE.ps1`** (nessuna copia a mano): una voce nuova nello script compare alla rigenerazione, e `M` rigenera da sola.
- Parole chiave in `parole_chiave.csv`: `navigatore`, `menu`, `tasti` -> la nuova pagina (`navigatore` ora porta li' per primo; il rimando a PROCESSO resta).
- Generatore: `pagina_navigatore()`; trovato e corretto il blocco di righe sbagliato (prendeva la prima `if ($rel -eq '')` del file). Provato leggendo l'HTML generato (29 voci in 3 tabelle: 15, 8, 6) e l'indice di ricerca; non provato in browser. Limite: le condizioni sono tradotte solo per i 3 casi noti, le altre compaiono come testo del codice. Aggiunto il rimando in `97_REGOLE\PROCESSO.md`.

## RUST - navigatore: avviso di rigenerazione, D debug, R release (2026-12-12)
- `M`: se rigenera, avvisa in giallo con il numero di file piu recenti e l'ultimo modificato (`>>> MASTER PLAN DA AGGIORNARE ...`).
- Nuove voci del menu generale: `D` = `cargo build --workspace` (debug; avvia `98_TARGET\debug\master.exe` se esiste), `R` = `cargo build --workspace --release` con conferma `SI`. Log in `LOG\COMPILA\CMP_<profilo>_<data>_LOG.txt`; a fine compilazione elenca gli `.exe` prodotti.
- Provato: avviso di `M` (con HTML datato di un giorno) e `D` reale (compilato OK, log scritto). **`R` non eseguita** (release completa). Per ora nessun `.exe`: il master (F8) non esiste, `D` e `R` compilano solo le librerie.

## RUST - voce M "AVVIO MASTER PLAN" nel navigatore principale (2026-12-12)
- Nel menu generale `BAT\NAVIGATORE.ps1` nuova voce `M` in cima: apre `MASTER_PLAN.html` (lo genera se manca). `T` resta per rigenerare e aprire. Dentro le cartelle `M` apre la pagina di quella cartella; tolta l'esclusione di `98_TARGET`, ora ha la sua pagina. `M` ora **si aggiorna da sola**: se un `.md` (esclusi `src`, `target`, `TEMPLATE_MICRO`, `98_TARGET` e il README personale), il catalogo, il generatore, il modello o le parole chiave sono piu recenti dell'HTML, lo rigenera prima di aprirlo; `T` forza la rigenerazione. Provata la funzione con `Start-Process` finto: HTML aggiornato -> apre senza rigenerare; HTML piu vecchio -> rigenera e apre (anche con `#04_CASA`). L'apertura vera del browser non e' stata eseguita.

## RUST - 98_TARGET nel master plan (2026-12-12)
- `98_TARGET` ora e' un nodo del master plan (generale e micro): scheda `RUOLO` con la spiegazione, scritta una sola volta in `97_REGOLE\PROCESSO.md` (sezione `98_TARGET`). Le sue sottocartelle non si navigano. Generatore: tolta da `ESCLUSE_TOP` e `NASCOSTE`, colore `98`. Rigenerato; non provato in browser.

## RUST - F5 crate base (2026-12-12)
- Creati in `02_BASE` `base_log` (un file per tipo e per giorno, `scaduti` elenca senza cancellare), `base_config` (`chiave = valore` con sezioni), `base_db` (trait `Database`, `con_transazione`, `ricollega_tutti`; nessun motore, D2 aperta), `base_catalogo` (lettura e controllo di `CODICI.csv`). Solo libreria standard. Aggiunti `CLAUDE.md`, `TODO.md`, `DONE.md` a `02_BASE`.
- Nuovo `BAT\CONTROLLA_LIVELLI.ps1`: confronta catalogo e cartelle su disco (sola lettura). Primo esito: 20_LOG fuori catalogo (errore), 4 micro di `05_COND` ancora da creare (avvisi).
- Collaudo: fmt OK, clippy OK, test OK (14 nuovi in 4 crate), check OK. **Provvisorio:** ora dei log in UTC; `base_catalogo` non e' provato sul csv reale (solo testi di prova, regola dei dati di test); `base_db` provato solo con un motore finto.

## RUST - menu S SALVA CARTELLE a sottomenu con selezione (2026-12-12)
- Voce `S` del generale apre il sottomenu: `T` tutti (ogni cartella e la radice), `U` tutto in un archivio, `R` radice, `C` console del bat, `V` SALVATAGGI, `L` ultimo log; lista delle cartelle con Spazio per spuntare e `G` per salvare le spuntate (un solo `SI`), `X` toglie le spunte; **Invio o ESC tornano al menu principale**.
- Il bat apriva il log in Notepad e, con il pipe verso `Out-Host`, bloccava il navigatore: ora il navigatore passa `NOOPEN`.
- Provato: sottomenu con tasti simulati (spunta 06_LLPP e 07_PRES, T, Invio); salvataggio multiplo reale di 50_SQLI e BAT: tutte OK. Non provati in console vera: frecce, Spazio, `C` e `V`.

## RUST - console salva cartelle nel navigatore (2026-12-12)
- Nel menu SALVA CARTELLE (voce `2`) nuova voce `C`: apre la console interattiva di `SALVATAGGIO_LOCALE_7ZIP.BAT` (il suo menu T/R/A/numeri). Provato solo il menu del bat con uscita simulata; la voce `C` dal navigatore non e' stata eseguita (solo analisi sintattica).

## RUST - AA_ARCHIVIO_ACCESS cancellata (2026-12-12)
- Su richiesta esplicita dell'utente (eccezione alla regola 7). Il Cestino non era disponibile, cancellazione diretta. Contenuto (21 file) nel salvataggio `SALVATAGGI\RADICE_Backup\RADICE_Backup_2026_12_12` (126 voci in `_LISTA.TXT`).

## RUST - crate vuoto 50_SQLI (2026-12-12)
- Creato `50_SQLI` (crate `sqli`, livello 50, stato PROPOSTO) con `NUOVO_MICRO.ps1`, esteso al livello 50. Riga nel catalogo (22 righe, `.mdb` ricreato e coincidente), raccordo, master plan (23 nodi, 14 progetti di primo livello), 16 profili WT. Collaudo: fmt OK, clippy OK, 36 "test result: ok", nessun fallito.

## RUST - proposta SQLITE (livello 50) (2026-12-12)
- Scritta `97_REGOLE\SQLITE.md` (PROPOSTA, non costruita): un solo database SQLite per tutti i micro, tabelle `<NN>_<MICRO>_TB<NN>_<NOME>`, vuoto all'inizio e popolato dai progetti Access; solo lo schema `.sql` va in git. Aggiunta al master plan come servizio `SQLITE` (parole chiave `sqlite`, `database`), a CLAUDE.md e a RUST.md.
- Correzioni da segnalare all'utente: il nome `50_MSQLITE` (7 lettere) viola la regola dei 4 caratteri dei livelli 10-95 -> proposto `50_SQLI`; la logica dei micro non va nel crate 50 (R2), l'accesso passa dal trait `base_db` di `02_BASE`.

## RUST - cartella ACCESS e SALVA CARTELLE nel navigatore (2026-12-12)
- `ACCESS` (creata dall'utente) e' una cartella libera fuori da git, solo nei salvataggi locali, per i progetti Access da costruire (`ACCESS\CLAUDE.md`). `.gitignore`, `Cargo.toml` (exclude), bat di salvataggio, navigatore, generatore del master plan e documenti aggiornati; il bat salva `ACCESS` con la voce `RADICE`.
- `AA_ARCHIVIO_ACCESS` **non cancellata** (regola 7: gli archivi si mandano nel cestino a mano): lo spostamento in `SALVATAGGI\ARCHIVIO_ACCESS_MSYS_2026-12-12` e' stato negato perche' Sublime tiene aperta la cartella; resta da fare a mano. Il suo contenuto e' nel salvataggio `RADICE_Backup_2026_12_12`. Finche' resta, `.gitignore` la esclude ancora.
- Navigatore: voce `2` = menu SALVA CARTELLE (collettivo `A`, `T` tutto, `R` radice con cartelle e file liberi; una cartella alla volta con l'ultimo salvataggio a fianco; `V` apre SALVATAGGI, `L` ultimo log). Usa `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT`, adattamento del bat originale `ZIP_7ZIP_INCREMENTALE_{CRIPTA+DECODIFICA_INTERNO}.BAT` (che resta intatto). Provata la voce di `97_REGOLE` con `SI` in ingresso (ESITO OK, log corretto); l'output dei comandi ora e' visibile (prima il navigatore lo catturava) e il nome tra virgolette non finisce piu' nei log.

## RUST - 96_LIB e crate di servizio 96-99 (2026-12-12)
- Su richiesta dell'utente `10_LIB` e' diventata `96_LIB`: i livelli 96-99 (`96_LIB` librerie, `97_REGOLE`, `98_TARGET`, `99_MASTER`) sono crate di servizio con una loro logica; spiegata in `CLAUDE.md` (sezione "Crate di servizio") e in `96_LIB\CLAUDE.md` (a cosa serve, quando si usa, come, dipendenze: **spiegazione provvisoria, da confermare**). 10-95 liberi per altri progetti.
- `96_LIB` e' nel master plan (non e' piu' nascosta), nel catalogo (riga `LIB`, livello 96, nome da 3 a 6 lettere ammesso ai livelli di servizio: regola in `NOMI.md`, `CODICI_SCHEMA.md` e `GENERA_RACCORDI.ps1`), crate `lib` scaffoldato, profilo `RUST 96_LIB`. Il profilo `RUST 10_LIB` e' stato tolto da Windows Terminal (lo script ora elimina i profili `RUST` non piu' generati). `NUOVO_MICRO.ps1` e navigatore accettano anche il livello 96.
- Primo errore trovato e corretto: `GENERA_RACCORDI` rifiutava il codice `LIB` (3 lettere); `CREA_CATALOGO_MDB` rilanciato (21 righe coincidono), vecchi `.mdb` in `SALVATAGGI\03_CODICI_Backup\`.

## RUST - master plan generale riprogettato (2026-12-12)
- Su idea dell'utente: master plan generale che racchiude i micro master plan di ogni progetto; albero a sinistra senza `BAT`, `LOG`, `SALVATAGGI`, `AA_ARCHIVIO_ACCESS`, `98_TARGET`, `10_LIB`; ultima voce **SERVIZI** (TODO, DONE, CLAUDE con tabella dei menu, README_RUST_PROJECT, PIANO, indici, catalogo, RIFERIMENTI); **README personale escluso**.
- Casella combinata con filtro per parte di parola (frecce, Invio, clic, pulsante elenco); l'albero si apre e scorre sul menu scelto. Tabella di riferimento con parole chiave dal disco e da `01_MASTER_PLAN\parole_chiave.csv` (`claude` -> SERVIZI > CLAUDE per primo).
- Generati: `01_MASTER_PLAN\MASTER_PLAN.html` (238 KB) e 10 micro master plan `NN_X\MASTER_PLAN_NN_X.html` (15-50 KB); `.gitignore`: `**/MASTER_PLAN*.html`.
- Collaudo in Edge senza interfaccia con eventi simulati: `01`, `regole` (97_REGOLE per primo), `claude`, `todo`, `assic`, `auto assic`, nessun risultato, scelta con Invio e voce evidenziata nell'albero, micro master plan di 04_CASA. Non provato con mouse e tastiera reali; voci `T` e `M` del navigatore non provate.

## RUST - F4b master plan (2026-12-12)
- Decisioni dell'utente: generatore in **Python** (piu' comprensibile), `MASTER_PLAN.html` **fuori da git**, **un unico file HTML**; i crate vi accedono con un link diretto alla propria pagina (D8 risolta).
- `01_MASTER_PLAN\genera_master_plan.py` + `master_plan_modello.html` (in git): 26 nodi (radice, livelli, micro, cartelle libere), albero con ricerca, schede SCHEDA/CLAUDE/TODO/DONE/README/CODICI per ogni nodo (97_REGOLE: una scheda per regola; radice: anche il piano), pannelli indice TODO, indice DONE, catalogo, salvataggi, log; pulsante Stampa; colori come le schede di Windows Terminal. File generato: ~200 KB.
- Collaudato in Edge senza interfaccia (`--dump-dom`): link diretti `#04_CASA/04_AUTO/04_ASSI`, `#04_CASA/04_TARI@TODO`, `#97_REGOLE@NOMI`, `#_todo`, `#_catalogo` aprono il nodo e la scheda giusti; screenshot controllato. Sintassi JS verificata. Non provato: apertura con doppio clic dal navigatore (voci `T` e `M`, che usano `Start-Process` su un URL `file:///...#id`).
- Il link alla pagina del micro e' nei raccordi `CODICI_<COD>.MD` (GENERA_RACCORDI) e nel modello `CLAUDE.md`; `.gitignore` esclude `MASTER_PLAN.html`. Navigatore: `T` rigenera e apre, `M` apre la pagina della cartella.

## RUST - navigatore a frecce e profili di Windows Terminal (2026-12-12)
- `BAT\NAVIGATORE.ps1` (+ `NAVIGATORE_RUST_PROJECT.bat`): titolo del livello, percorso completo, voci generali con numeri e lettere, cartelle e micro a frecce (letti dal disco), `ESC` su di un livello, `0`/Home al generale, `Q` esce. Voci: collaudo, salvataggio, controllo catalogo, raccordi, `.mdb`, nuovo micro, Claude, profili WT, git, log; `T` master plan e `Z` ricostruzione da GitHub annunciate come non costruite. Collaudato con tasti simulati (`-Tasti`) fino al livello 3; **non provato in una console interattiva reale** (frecce vere, esecuzione delle voci, apertura delle schede).
- `BAT\AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1` riscritto: 14 profili `RUST ...` generati dal disco (radice `RUST_PROJECT`, un livello ciascuno e `BAT`), scritti in `settings.json` con backup (`settings.json.bak-2026-12-12_13-24-17`). `AVVIA_CLAUDE_RUST_PROJECT.bat` accetta livello e cartella. Gli 7 profili `ACCESS ...` non sono stati toccati. Le due versioni precedenti dei file dell'utente sono sostituite.

## RUST - F4 modelli e scaffold (2026-12-12)
- `02_BASE\TEMPLATE_MICRO` (escluso dal workspace): modelli `.tpl` di `CLAUDE.md`, `TODO.md`, `DONE.md`, `Cargo.toml`, `src\lib.rs`, `Project_<COD>.sublime-project` e `README_<COD>.MD` (solo con `-ConReadme`: il README ufficiale e' uno solo, alla radice).
- `BAT\NUOVO_MICRO.ps1`: completa un micro del catalogo o ne crea uno nuovo (riga in `CODICI.csv`, cartella, crate nei members, raccordi, `cargo check -p`). Senza `-Esegui` mostra soltanto cosa farebbe; non sovrascrive mai. Provato: prova e esecuzione su TARI, seconda esecuzione senza modifiche, errori su dati mancanti e codice non valido.
- Applicato ai 14 progetti e micro con cartella sul disco (CASA, AUTO, ASSI, BOLL, LIBR, IMUU, SPES, TARI, COND, LLPP, MANU, PATR, PRES, LOTT, ALTR): ognuno e' un crate vuoto e `cargo check` passa. `COND` non ha ancora i micro `ANAG`, `BILA`, `MILL`, `DF01` (cartelle da creare con lo script).
- `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` salva anche un micro annidato (`04_CASA\04_AUTO` -> `SALVATAGGI\04_AUTO_Backup\...`). Provati `02`, il micro, `TUTTO` e `A` (13 salvataggi, esito OK); il menu senza parametri non e' stato provato.
- Navigatore: la voce `Z` (ricostruzione da GitHub) e' annotata nelle regole; il salvataggio collettivo e' pronto nel bat.

## RUST - F3 catalogo codici (2026-12-12)
- `BAT\CREA_CATALOGO_MDB.ps1`: crea `03_CODICI\03_CODICI.mdb` con DAO dallo schema (5 tabelle `CODICI`, `TABELLE`, `COLLEGAMENTI`, `OGGETTI`, `MENU_VOCI`, indici unici, relazioni, Description), importa `CODICI.csv` e confronta csv e mdb riga per riga: 20 righe coincidono. Con `-Ricrea` il vecchio `.mdb` va in `SALVATAGGI\03_CODICI_Backup\`, non si cancella.
- Limiti trovati: `NOTE` e' parola riservata di Access (campo `[NOTE]`); la relazione `IdPadre` -> `Codice` e' rifiutata con padre vuoto, quindi il padre si controlla nello script, non nel `.mdb`.
- `BAT\GENERA_RACCORDI.ps1`: controlli del catalogo (livello/codice e crate unici, padre esistente nello stesso livello, profondita, cartella, cicli) e generazione dei `CODICI_<COD>.MD`: 16 scritti, 4 avvisi (micro di `05_COND` ancora senza cartella). Un raccordo scritto a mano non si tocca.
- Nei raccordi le tabelle e gli oggetti restano da riempire con lo scanner (F6). Non provato il caso di errore (catalogo con duplicati). I vecchi `.mdb` parziali dei primi tentativi sono in `SALVATAGGI\03_CODICI_Backup\`.
- README ufficiale: albero rigenerato; file personale `README_APPUNTI_PERSONALI.md` separato.

## RUST - servizi fuori livello e livelli 97/98 (2026-12-12)
- `REGOLE` -> `97_REGOLE`; `target` -> `98_TARGET` (`.cargo\config.toml` con `target-dir`; `cargo fmt/clippy/test` passano); `23_BAT` -> `BAT`, `24_LOG` -> `LOG`, `AA_SALVATAGGI` -> `SALVATAGGI` (rinominati dall'utente), senza numero perche' sono servizi fuori livello.
- `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` riscritto: salvataggio per crate con menu; destinazione `SALVATAGGI\<NOME>_Backup\<NOME>_Backup_<AAAA_MM_GG>\`; scelte `RADICE`, `TUTTO`, `A`. Provato su `02` e `RADICE`: ESITO OK, `7z t` ok. Il vecchio archivio unico del 2026-12-12 resta in `SALVATAGGI\`.
- `.gitignore`, `CLAUDE.md`, README, piano e `97_REGOLE\*` aggiornati ai nuovi nomi. README: `MASTER_PLAN.html` come pagina principale.

## RUST - rinumerazione top-down dei livelli (2026-12-12)
- Richiesta dell'utente: il livello 00 non si usa piu'. Nuovo ordine: `01_MASTER_PLAN`, `02_BASE`, `03_CODICI`, poi i progetti `04_CASA`, `05_COND`, `06_LLPP`, `07_PRES`, `08_LOTT`, `09_ALTR`, `10_LIB` (riservata); restano `23_BAT`, `24_LOG`, `99_MASTER`.
- Corrispondenza vecchio -> nuovo: 00_MASTER_PLAN -> 01, 00_BASE -> 02, 00_CODICI -> 03, 01_CASA -> 04, 02_COND -> 05, 03_LLPP -> 06, 04_PRES -> 07, 05_LOTT -> 08, 06_ALTR -> 09, 07_LIB -> 10. I micro ripetono il livello del loro progetto (`04_CASA\04_AUTO\04_ASSI`).
- Rinominate le cartelle; aggiornati `Cargo.toml` (`02_BASE/*`), catalogo (`CODICI.csv`, livelli e cartelle), `CLAUDE.md`, `REGOLE\*`, piano, README, `CODICI_SCHEMA.md`. Gli oggetti Access cambiano prefisso: `P04_AUTO_TB01_...`, `P05_DF01_...`; le definizioni comuni sono `P02_DF01_...`.
- Errore dello script di sostituzione corretto: `TB01_CODICI` era stato letto come cartella `01_CODICI` e trasformato in `TB03_CODICI`.
- Le voci precedenti di questo file usano i vecchi numeri: sono storia e non si riscrivono.

## RUST - fase F2: regole (2026-12-12)
- `CLAUDE.md` della radice ridotto da 893 righe (75 KB) a un indice di circa 80 righe: regole d'oro, dove si trova ogni regola, collaudo, stato di attuazione, decisioni aperte. L'originale Access è intero in `AA_ARCHIVIO_ACCESS\MSYS_ACCESS_2026-12-12\CLAUDE_MSYS_ACCESS.md` (copia verificata identica prima della sostituzione).
- Regole in `REGOLE\`, cinque file: `NOMI.md`, `DIPENDENZE.md` (R1-R9 adattate), `RUST.md`, `ACCESS.md`, `PROCESSO.md` (git, salvataggi, log, navigatore, consegna, master plan).
- `TODO.md` e `DONE.md` della radice contengono solo le attività Rust; le liste Access sono archiviate nella stessa cartella.
- Albero delle cartelle aggiunto a `README_RUST_PROJECT.MD`.

## RUST - README unico (2026-12-12)
- `README_RUST_PROJECT.MD` (ex `REAME_MSYS_PROJECT.MD`) riscritto: finalita', tre file per livello, consegna con il master a livello 99, tabella dei livelli, catalogo completo, regola dei nomi, flusso di lavoro. Tolto l'incarico a Claude (ora nel piano), corretti percorso e refusi. Il file e' stato rinominato `README_RUST_PROJECT.MD` (README unico, richiesta dell'utente): il vecchio `REAME_MSYS_PROJECT.MD` non esiste piu'.

## RUST - livelli 99 e 00_MASTER_PLAN nel piano (2026-12-12)
- `10_MASTER` rinominata `99_MASTER` (ultimo livello, consegna); creata la cartella vuota `00_MASTER_PLAN`; piano aggiornato: sez. 3, 5, 9.2, nuova fase F4b, decisione D8.

## RUST - salvataggio locale (2026-12-12)
- `23_BAT\SALVATAGGIO_LOCALE_7ZIP.BAT`: archivio 7z incrementale giornaliero in `AA_SALVATAGGI` (fuori da git), `.zip` rinominato `.GE614` e viceversa, log per esecuzione in `24_LOG\SALVATAGGI_LOCALI`, righe STATO ed ESITO, codice di uscita 0/1/2. Il modello Access resta in `23_BAT` com'e'.
- Provato due volte (creazione, poi aggiornamento incrementale): esito OK, `7z t` sull'archivio `.GE614` rinominato: tutto a posto.
- Errore trovato e corretto durante la prova: nei messaggi `->` era letto da cmd come reindirizzamento e aveva sovrascritto l'archivio di prova e creato due file sparsi (`.zip)`, `.GE614)`); rimossi (erano miei, contenevano solo righe di log). Il log del primo giro (12:07:00) resta in `24_LOG`.

## RUST - fase F1 (2026-12-12): scheletro e pulizia
- `23_BAT` (bat Access, con il suo `.git`) spostata in `AA_ARCHIVIO_ACCESS\23_BAT_ACCESS`: `git fsck` pulito, stato pulito, nulla cancellato. `23_BAT` ricreata vuota.
- Cartelle rinominate secondo il catalogo (vuote): `02_COND`, `05_LOTT`, `01_CASA\01_AUTO` (con `01_ASSI`, `01_BOLL`, `01_LIBR`), `01_IMUU`, `01_SPES`, `01_TARI`; create `03_LLPP\03_MANU`, `03_PATR`, `00_BASE`, `99_MASTER`, `07_LIB`, `REGOLE`.
- `Cargo.toml` di workspace (edition 2024, resolver 3, lint comuni), primo crate `00_BASE\base_err` con un test.
- `.gitignore` nuovo (vecchio copiato in `AA_ARCHIVIO_ACCESS`), `.gitattributes`, `README_RUST_PROJECT.MD`, `git init -b main` (nessun commit, nessun remote).
- Verifica: `cargo check`, `fmt --check`, `clippy -D warnings`, `test`: tutto verde.


Elenco delle attivita' gia' completate. Le attivita' in corso e da fare sono in `TODO.md`. La stessa lista e' in `CLAUDE.md`, sezione 4: i file devono restare uguali.

Aggiornato: 2026-12-11
