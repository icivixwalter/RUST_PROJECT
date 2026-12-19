# ELENCO DEI FILE .html (MAPPE) E .exe (PROGRAMMI)

File generato da `01_MAPPE\genera_mappe.py` a ogni rigenerazione delle mappe: non si modifica a mano.
Ci si riferisce a mappe e programmi **solo con questi nomi**. Un nome nuovo si sceglie con la regola 4.6 di `97_REGOLE\REGOLE.md` (`MAPPA_<NN_COD>.html`, `programma_<nn>_<cod>.exe`).

## ELENCO DEI FILE .html (MAPPE)

Chiave di ricerca: **`apri elenco .html`**; in Sublime: `$Elenco$Html`.

Pagine HTML generate: si aprono nel browser e si leggono, non lavorano sui dati.

| Nome del file | Attività (in breve) | Dove sta | Come si apre |
|---|---|---|---|
| **`MAPPA_GENERALE.html`** | consultare tutto il progetto: livelli e micro con README, TODO e DONE; SERVIZI (regole, indice per argomento, git, documentazione del codice) | `01_MAPPE\` | navigatore `M` |
| **`MAPPA_02_BASE.html`** | consultare il livello 02_BASE, Livello comune: librerie e definizioni condivise: i suoi micro con README, TODO e DONE | `02_BASE\` | navigatore `P` 9, poi il livello |
| **`MAPPA_03_CODICI.html`** | consultare il livello 03_CODICI, catalogo dei codici: i suoi micro con README, TODO e DONE | `03_CODICI\` | navigatore `P` 9, poi il livello |
| **`MAPPA_04_CASA.html`** | consultare il livello 04_CASA, Spese di casa: i suoi micro con README, TODO e DONE | `04_CASA\` | navigatore `P` 9, poi il livello |
| **`MAPPA_05_COND.html`** | consultare il livello 05_COND, Condominio multigestione: i suoi micro con README, TODO e DONE | `05_COND\` | navigatore `P` 9, poi il livello |
| **`MAPPA_06_LLPP.html`** | consultare il livello 06_LLPP, Lavori pubblici: i suoi micro con README, TODO e DONE | `06_LLPP\` | navigatore `P` 9, poi il livello |
| **`MAPPA_07_PRES.html`** | consultare il livello 07_PRES, Presenze in ufficio: i suoi micro con README, TODO e DONE | `07_PRES\` | navigatore `P` 9, poi il livello |
| **`MAPPA_08_LOTT.html`** | consultare il livello 08_LOTT, Lotto (programma di gioco): i suoi micro con README, TODO e DONE | `08_LOTT\` | navigatore `P` 9, poi il livello |
| **`MAPPA_09_ALTR.html`** | consultare il livello 09_ALTR, Altri progetti: i suoi micro con README, TODO e DONE | `09_ALTR\` | navigatore `P` 9, poi il livello |
| **`MAPPA_50_SQLI.html`** | consultare il livello 50_SQLI, Database SQLite dei micro Rust (proposta): i suoi micro con README, TODO e DONE | `50_SQLI\` | navigatore `P` 9, poi il livello |
| **`MAPPA_95_HASH.html`** | consultare il livello 95_HASH, file hash di controllo (impronta del progetto): i suoi micro con README, TODO e DONE | `95_HASH\` | navigatore `P` 9, poi il livello |
| **`MAPPA_96_LIB.html`** | consultare il livello 96_LIB, Librerie di servizio: wrapper di librerie esterne e DLL: i suoi micro con README, TODO e DONE | `96_LIB\` | navigatore `P` 9, poi il livello |
| **`MAPPA_97_REGOLE.html`** | consultare il livello 97_REGOLE, regole in dettaglio: i suoi micro con README, TODO e DONE | `97_REGOLE\` | navigatore `P` 9, poi il livello |
| **`MAPPA_98_TARGET.html`** | consultare il livello 98_TARGET, build di Cargo (fuori da git): i suoi micro con README, TODO e DONE | `98_TARGET\` | navigatore `P` 9, poi il livello |
| **`MAPPA_99_PROG.html`** | consultare il livello 99_PROG, PROGRAMMA GENERALE e consegna al cliente: i suoi micro con README, TODO e DONE | `99_PROG\` | navigatore `P` 9, poi il livello |

**Per aprire questa tabella:** `apri elenco .html` · `apri file .html` · `apri elenco file .html`

## ELENCO DEI FILE .exe (PROGRAMMI)

Chiave di ricerca: **`apri elenco rust.exe`**; in Sublime: `$Elenco$Rust_exe`.

Eseguibili Rust: si compilano e si avviano, lavorano sui dati. Si trovano in `98_TARGET\debug\` (prova, con la finestra dei log) e `98_TARGET\release\` (definitivo).

| Nome del file | Attività (in breve) | Crate (cartella) | Compilato | Come si avvia |
|---|---|---|---|---|
| **`programma_generale.exe`** | aprire e usare tutti i micro da una finestra: menu ad albero dei livelli (come la mappa), schede, barra dei comandi modificabile | `programma_generale` (`99_PROG\programma_generale\`) | no | navigatore `R` 1 (debug), `R` 2 (release) |
| **`programma_04_tari.exe`** | gestire la TARI: rate annuali, scadenze e pagamenti (micro pilota F7, prova da solo) | `casa_tari` (`04_CASA\04_TARI\`) | debug | `cargo run -p casa_tari --bin programma_04_tari` |

I micro senza `.exe` sono librerie: si usano dentro `programma_generale.exe`.

**Per aprire questa tabella:** `apri elenco rust.exe` · `apri file rust.exe` · `apri elenco file rust.exe`
