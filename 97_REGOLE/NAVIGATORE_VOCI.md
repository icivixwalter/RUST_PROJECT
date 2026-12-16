# NAVIGATORE - voci in uso (GENERATO)

> **File generato** da `01_MASTER_PLAN\genera_master_plan.py` leggendo `BAT\NAVIGATORE.ps1`: **non si modifica a mano**. Si rigenera con il master plan (menu `P`, voce 2). Le regole del navigatore sono in `97_REGOLE\NAVIGATORE.md`.

Ingresso unico: `NAVIGATORE_RUST.bat` nella cartella madre. Conferma `SI`: disattivata (`$ConfermaSI = $false`).

## Menu principale

| Lettera | Menu |
|---|---|
| `P` | MASTER PLAN: altre voci, rigenerazione forzata, specifiche del navigatore |
| `R` | RUST: avvia il master in DEBUG (controllo errori) o in RELEASE (versione definitiva) |
| `C` | COLLAUDO E CONTROLLI: fmt, clippy, test e controllo livelli |
| `K` | CATALOGO E MICRO: catalogo dei codici, raccordi, nuovo micro |
| `S` | SALVATAGGI: salva cartelle, apri SALVATAGGI |
| `G` | CLAUDE E AMBIENTE: Claude, profili, log, finestra ATTIVITA |
| `H` | GIT: SALVA = commit + push di un progetto (con i suoi micro) o T = tutti, pull, report, GitHub |
| `T` | SUBLIME TEXT: riordina gli appunti personali (sezione IDEE), apri in Sublime |
| `L` | LIVELLI E CARTELLE: naviga 01, 02, 03... e i loro micro |
| `Q` | ESCI dal navigatore |

## Tutte le voci

La colonna **Voce** dice dove si trova: `R 1` = menu `R`, voce 1; `rapida M` = azione a una lettera del menu principale; `L > cartella` = dentro una cartella del menu `L`.

| Voce | Cosa fa | Quando compare | File | Programmi | SI | Log |
|---|---|---|---|---|---|---|
| `rapida M` | AVVIO MASTER PLAN: lo aggiorna se serve e lo apre nel browser | sempre | `01_MASTER_PLAN\genera_master_plan.py` | python, browser | - | - |
| `rapida Z` | RICOSTRUZIONE DA GITHUB: crea o completa C:\CASA\RUST_PROJECT_NUOVA (la copia in uso non si tocca); chiede SI | sempre | `BAT\RICOSTRUISCI_DA_GITHUB.ps1` | - | - | - |
| `P 1` | Avvia il master plan: lo aggiorna se serve e lo apre nel browser | sempre | `01_MASTER_PLAN\genera_master_plan.py` | python, browser | - | - |
| `P 2` | Rigenera il master plan (forzato, dopo modifiche a TODO, DONE, regole, catalogo) e aprilo | sempre | `01_MASTER_PLAN\genera_master_plan.py` | python, browser | - | - |
| `P 3` | Apri la pagina NAVIGATORE (specifiche dei menu) | sempre | `01_MASTER_PLAN\genera_master_plan.py` | python, browser | - | - |
| `P 4` | Apri TODO generale (attivita da fare) | sempre | `01_MASTER_PLAN\genera_master_plan.py` | python, browser | - | - |
| `P 5` | Apri DONE generale (cosa e fatto) | sempre | `01_MASTER_PLAN\genera_master_plan.py` | python, browser | - | - |
| `P 6` | Apri CLAUDE: regole di programmazione e tabella dei menu | sempre | `01_MASTER_PLAN\genera_master_plan.py` | python, browser | - | - |
| `P 7` | Apri il PIANO di progetto e le decisioni | sempre | `01_MASTER_PLAN\genera_master_plan.py` | python, browser | - | - |
| `P 8` | Apri il CATALOGO CODICI (tutti i progetti e i micro) | sempre | `01_MASTER_PLAN\genera_master_plan.py` | python, browser | - | - |
| `P 9` | Apri il master plan di UN livello (04_CASA, 05_COND, ...): chiede il livello | sempre | - | - | - | - |
| `R 1` | MASTER DEBUG: per controllare gli errori. Compila le ultime modifiche e avvia il master (con la finestra dei log) | sempre | - | cargo | - | `LOG\COMPILA` |
| `R 2` | MASTER RELEASE: versione definitiva. Se ci sono modifiche le compila in release, poi avvia il master | sempre | - | cargo | - | `LOG\COMPILA` |
| `C 1` | Collaudo: fmt, clippy, test | sempre | - | cargo | - | `LOG\COLLAUDO` |
| `C 2` | Controlla i livelli: catalogo contro cartelle su disco | sempre | `BAT\CONTROLLA_LIVELLI.ps1` | - | - | - |
| `K 1` | Controlla il catalogo dei codici | sempre | `BAT\GENERA_RACCORDI.ps1` | - | - | - |
| `K 2` | Genera i raccordi CODICI_<COD>.MD | sempre | `BAT\GENERA_RACCORDI.ps1` | - | sì | - |
| `K 3` | Ricrea 03_CODICI.mdb dal csv (il vecchio va in SALVATAGGI) | sempre | `BAT\CREA_CATALOGO_MDB.ps1` | - | sì | - |
| `K 4` | Nuovo micro | sempre | `BAT\NUOVO_MICRO.ps1` | - | sì | - |
| `K 5` | Scanner Access: inventario e controllo nomi di un .mdb (lavora su una copia) | sempre | `BAT\SCANNER_MDB.ps1` | - | - | - |
| `S 1` | SALVA CARTELLE: menu di salvataggio (T tutti, selezione di piu cartelle, console) | sempre | `95_HASH\HASH_RUST.ps1`, `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | Esplora risorse | sì | - |
| `S 2` | Apri la cartella SALVATAGGI | sempre | - | Esplora risorse | - | - |
| `G 1` | Apri Claude in una nuova scheda (RUST_PROJECT) | sempre | `BAT\AVVIA_CLAUDE_RUST_PROJECT.bat` | - | - | - |
| `G 2` | Aggiorna i profili di Windows Terminal | sempre | `BAT\AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1` | - | sì | - |
| `G 3` | Stato di git della sola radice RUST_PROJECT (tutte le repository: menu H, voce 3) | sempre | - | - | - | - |
| `G 4` | Apri la cartella dei log | sempre | - | Esplora risorse | - | - |
| `G 5` | ATTIVITA DI CLAUDE: apre a destra la finestra con stato, orologio e ultime attivita (si apre da sola all'avvio di Claude) | sempre | `BAT\ATTIVITA_CLAUDE.ps1` | - | - | - |
| `H 1` | SALVA SU GIT = COMMIT + PUSH (T = collettivo, oppure un progetto: il macro con i suoi micro dentro): messaggio, commit, poi push con SI | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H 2` | PULL: di un progetto o T = tutti; solo --ff-only e solo senza commit da inviare | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H 3` | STATO in dettaglio: i file modificati di ogni repository (sola lettura) | sempre | - | git | - | - |
| `H 4` | REPORT COMMIT: i salvataggi, collettivi e singoli, con le repository e i codici dei commit | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H 5` | REPORT PUSH: gli invii a GitHub, collettivi e singoli, con quanti commit per repository | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H 6` | Piano delle repository RUST_<NN>_<COD> (una per macro, micro dentro) e controllo dei prerequisiti: sola lettura | sempre | `BAT\GITHUB_PIANO.ps1` | - | - | - |
| `H 7` | Inizializza le repository: git init per cartella e blocco .gitignore dal catalogo (una o T = tutte; nessun commit) | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H U` | UNISCI I MICRO AL MACRO: il .git di un micro (vecchia regola) va in SALVATAGGI\GIT_MICRO_Backup, poi .gitignore del macro (nessun commit) | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H 8` | Collega origin su GitHub (una o T = tutte): dopo aver creato la repository sul sito; chiede l'account | sempre | `BAT\GIT_REPOSITORY.ps1` | - | - | - |
| `H B` | BAT GIT DELLE CARTELLE: rigenera in ogni cartella i GIT_<COD>_*.BAT (si usano da Esplora risorse o, dentro la cartella, con la voce G) | sempre | `BAT\GENERA_BAT_GIT.ps1` | - | - | - |
| `H 9` | HASH: crea il file hash dell'originale (CASA); si crea anche a ogni commit collettivo e a ogni salvataggio collettivo | sempre | `95_HASH\HASH_RUST.ps1` | - | - | - |
| `H A` | HASH: verifica questa copia contro l'originale (dopo il pull su un altro PC: ufficio, San Giorno) | sempre | `95_HASH\HASH_RUST.ps1` | - | - | - |
| `T 1` | RIORDINA le idee: rinumera argomenti (##) e idee (###), sposta le idee fuori argomento in DA SMISTARE; il resto del file non cambia | sempre | `BAT\RIORDINA_APPUNTI.ps1` | - | sì | - |
| `T 2` | PROVA del riordino: mostra cosa cambierebbe, senza scrivere il file (risultato nel log LOG\APPUNTI) | sempre | `BAT\RIORDINA_APPUNTI.ps1` | - | sì | `LOG\APPUNTI` |
| `T 3` | Apri README_APPUNTI_PERSONALI.md in Sublime Text | sempre | - | - | - | - |
| `S 1 > T` | TUTTI: ogni cartella 01-99 una per una e la radice (le cartelle MDB no: si spuntano a parte) | sempre | `95_HASH\HASH_RUST.ps1`, `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | - | sì | - |
| `S 1 > U` | tutto il progetto in un archivio (no MDB) | sempre | `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | - | sì | - |
| `S 1 > R` | solo la radice (cartelle e file liberi) | sempre | `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | - | sì | - |
| `S 1 > C` | console del bat (scegli tu) | sempre | `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | - | - | - |
| `S 1 > V` | apri SALVATAGGI | sempre | - | Esplora risorse | - | - |
| `S 1 > L` | ultimo salvataggio | sempre | - | - | - | - |
| `L > cartella C` | Apri Claude qui (scheda con il profilo del livello) | sempre | `BAT\AVVIA_CLAUDE_RUST_PROJECT.bat` | - | - | - |
| `L > cartella S` | Salva questa cartella | solo nelle cartelle di livello (NN_...) | `BAT\SALVATAGGIO_LOCALE_7ZIP.BAT` | - | sì | - |
| `L > cartella M` | Apri la pagina di questa cartella nel master plan | sempre | `01_MASTER_PLAN\genera_master_plan.py` | python, browser | - | - |
| `L > cartella G` | GIT di questa cartella: i bat GIT_*.BAT (stato, salva, pull, report, apri o crea su GitHub) | Get-ChildItem -LiteralPath $path -File -Filter 'GIT_*.BAT' -ErrorAction SilentlyContinue | - | - | - | - |
| `L > cartella E` | Apri in Esplora risorse | sempre | - | Esplora risorse | - | - |
| `L > cartella D` | Mostra TODO_<cartella>.md | sempre | - | - | - | - |
| `L > cartella R` | Mostra il raccordo CODICI_<COD>.MD | solo se la cartella è nel catalogo | - | - | - | - |
| `L > cartella N` | Nuovo micro dentro <COD> | solo nei macro 04-09 e nel livello 96 | `BAT\NUOVO_MICRO.ps1` | - | sì | - |

File di `BAT` che il navigatore non richiama: `LUOGO_LOG.ps1`, `ZIP_7ZIP_INCREMENTALE_{CRIPTA+DECODIFICA_INTERNO}.BAT`, `Zip_N70_CREA_ElencoFile.bat`, `Zip_N70_CRIPTA.bat`, `Zip_N70_DECODIFICA.bat`.
