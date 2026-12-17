# 97_REGOLE - Nomi, codici e livelli

Fonte dei codici: `03_CODICI\CODICI.csv` (schema in `03_CODICI\CODICI_SCHEMA.md`). Se un codice cambia, si cambia prima lì. Motivazioni e storia: `PIANO_PROGETTO_RUST.md`, sezione 4.

## 1. Identità di un progetto e di un micro

- **Progetto (macro)**: livello a 2 cifre + codice di **3 o 4 lettere** (`04_CASA`). È il crate madre.
- **Lunghezza del codice: 3 o 4 caratteri** (decisione dell'utente, 2026-12-13: un po' di flessibilità; prima solo 4). Si preferiscono 4 lettere; 3 quando la sigla naturale è di 3 (`IMU`). Il resto della regola non cambia: maiuscole o cifre, unico dentro il macro.
- **Micro** (anche annidato): codice di 3 o 4 caratteri, con il livello del macro ripetuto (`04_CASA\04_AUTO\04_ASSI`).
- **Identità completa = (livello, codice).** Il codice è unico dentro il macro, a qualsiasi profondità: `DF01` può esistere in `05_COND` e in `08_LOTT`, perché cambia il livello.
- Due famiglie di codici micro: **descrittivi** di 3 o 4 lettere (`AUTO`, `ASSI`, `ANAG`, `MILL`, `IMU`) e **di tipo** con 2 lettere + 2 cifre: `DFnn` definizioni, `TBnn` archivi, `UTnn` utilità.
- **Livelli di servizio 96-99** (`96_LIB`, `97_REGOLE`, `98_TARGET`, `99_MASTER`): il nome può avere da 3 a 6 lettere. Sono crate di servizio con una loro logica (vedi `CLAUDE.md`).
- Il livello `02` (`02_BASE`) è il comune: ciò che serve a più macro sale in `02_BASE` (R2).
- La parentela (chi è figlio di chi) sta nel catalogo, non nel nome.

## 2. Schema dei nomi

| Cosa | Schema | Esempio |
|---|---|---|
| Cartella macro | `NN_MACR` | `04_CASA` |
| Cartella micro | `NN_MICR` | `04_CASA\04_AUTO\04_ASSI` |
| Crate macro | `macr` minuscolo | `casa` |
| Crate micro | `macr_micr[_sotto]` | `casa_auto`, `casa_auto_assi` |
| Crate base | `base_<nome>` | `base_log` |
| Database Access | `<NN>_<MICR>_<NOME>.mdb` (o `.accdb`) | `04_ASSI_ASSICURAZIONE.mdb`, `05_MAST_DATI.accdb` |
| Tabella | `P<NN>_<MICR>_TB<NN>_<NOME>` | `P04_AUTO_TB01_ARCHIVIO` |
| Oggetto di servizio | `P<NN>_<MICR>_TB<NN>_<TIPO>_<NN>_<NOME>` | `P04_AUTO_TB01_QrySlc_01_ELENCO` |
| File Rust | `snake_case` | `bolli.rs` |

- **Il prefisso dice il proprietario, non dove l'oggetto si trova.** Una tabella collegata mantiene il nome che ha nel database di origine.
- `P` davanti al livello: i moduli e le classi VBA non possono iniziare con una cifra. Una regola per tutti gli oggetti. Le cartelle restano `NN_...`.
- Nei crate il livello non entra nel nome (Cargo non accetta nomi che iniziano con una cifra): sta nella cartella e in `[package.metadata.msys] livello = "04"`.
- Tipi di oggetto (elenco chiuso; uno nuovo si aggiunge qui prima di usarlo): `QrySlc`, `QryUpd`, `QryIns`, `QryDlt`, `Frm`, `Rpt`, `Mcr` (macro, aggiunto il 2026-12-15), `Mdl`, `Cls`, `Srv`.
- **`TB<NN>` di un oggetto di servizio** = la tabella di cui l'oggetto lavora i dati: per le query che scrivono, la tabella in cui scrivono. **`TB00`** = oggetto non legato a una tabella (moduli, macro, maschere di menu). Provvisorio (2026-12-15, primo `.mdb` rinominato: `04_SPES`): in un `.mdb` esistente le tabelle di definizione interne al micro prendono `TB51`-`TB59` con il nome che inizia per `DEF_` (`P04_SPES_TB55_DEF_ANNI`), finché non diventano `DFnn` del catalogo (sezione 4). Access non distingue le maiuscole: i codici differiscono per le lettere.
- **Massimo 64 caratteri** per il nome completo (limite Access). Parte fissa massima 24 (con un codice di 4 lettere; 23 con uno di 3), restano 40 per il nome.
- **Vietati**: spazi, accenti, `- . ! [ ]`, separatori decorativi (`}---@`, `{@@}`), date e `_OLD` in oggetti in uso (le versioni stanno in git), oggetti `Copia di ...`. Oggetti di prova: prefisso `ZZ_`, mai nella versione consegnata.

## 3. Filtri di estrazione

| Estrae | Filtro |
|---|---|
| tutto il progetto 04 | `P04_*` |
| un micro | `P04_AUTO_*` |
| un sotto-micro | `P04_ASSI_*` |
| tutto ciò che deriva da una tabella 1 | `*_TB01_*` |
| le select di un micro sulla tabella 1 | `P04_ASSI_TB01_QrySlc_*` |
| tutte le `DF01` di tutti i macro | `P*_DF01_*` |

Per risalire ai figli (tutta la discendenza di AUTO) serve il catalogo: il nome non basta.

**Repository su GitHub:** tutte iniziano con `RUST_` (filtro di estrazione `RUST_`): regola e nomi in `PROCESSO.md`, sezione Git.

## 4. Definizioni `DFnn`, archivi `TBnn`, utilità `UTnn`

- Appartengono a un macro e prendono il suo livello (`P05_DF01_TB01_CODICI`).
- Il numero `DFnn`/`TBnn` è unico **dentro il macro**, anche tra micro diversi: il catalogo assegna il successivo libero.
- Usati da più macro: salgono al livello 02 (`02_BASE`; `P02_DF01_...`, crate `base_df01`).
- Sono un crate (`cond_df01`) solo se hanno codice Rust; se sono solo una tabella, sono una riga del catalogo e un oggetto nel `.mdb`.

## 5. Ogni oggetto Access ha la Description

Nome esteso e attività. Senza Description l'oggetto non è accettato dal collaudo.
