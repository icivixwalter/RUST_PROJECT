# 97_REGOLE - Codice Rust

## Toolchain e workspace
- Un solo workspace alla radice (`Cargo.toml`, un solo `Cargo.lock`). Edition 2024, resolver 3. Target `x86_64-pc-windows-msvc`, solo 64 bit (il compilatore lo garantisce: non servono le regole `PtrSafe`/`LongPtr` di Access).
- I membri si aggiungono a `members` quando il crate viene creato. Un crate nuovo eredita da `[workspace.package]` e da `[workspace.lints]`.
- Ogni `Cargo.toml` ha `description` e, per i micro, `[package.metadata.msys] livello = "NN"`.

## Qualità (collaudo)
Dopo ogni modifica, nell'ordine:
```
cargo fmt --all --check
cargo clippy --workspace -- -D warnings
cargo test --workspace
cargo check --workspace
```
Sono il sostituto del "collaudo" di Access. Un crate con test rossi non si consegna.

## Lint del workspace
- `unsafe_code = "forbid"`: niente `unsafe`. Un'eccezione (per esempio COM/DAO) sta in un crate dedicato, con la motivazione nel `README_<COD>.MD` di quel crate.
- `missing_docs = "warn"`: ogni elemento pubblico ha un commento `///` (è la "Description" del codice).
- `clippy::unwrap_used` e `expect_used`: solo nei test.

## Commenti: la spiegazione del codice
I commenti si scrivono **chiari e completi, in italiano**, perché da loro si genera la **documentazione del codice** (master plan > SERVIZI > DOCUMENTAZIONE CODICE RUST): chi la legge deve capire cosa fa ogni parte senza aprire il sorgente.
- **`//!` in cima a ogni file:** a cosa serve il modulo, come si usa, le scelte importanti.
- **`///` su ogni elemento, anche privato:** funzioni, struct e i loro campi, enum e le loro varianti, costanti. Si scrive **cosa fa** e **perché**, non come è scritto riga per riga: cosa riceve, cosa restituisce, quando dà errore, i casi particolari. Per un difetto corretto, il motivo (per esempio la costante `BORDO_CASELLA` del master).
- **`//` dentro le funzioni:** per spiegare un passaggio non ovvio. Dentro una funzione `///` non si usa (Rust lo segnala).
- **Clippy lo controlla:** `missing_docs_in_private_items` nel `Cargo.toml` della radice, oltre a `missing_docs` per gli elementi pubblici. Un elemento senza `///` fa fallire il collaudo.

## Clippy: a cosa serve
Clippy è il **controllore ufficiale del codice Rust**: un programma che si installa con il compilatore, legge il codice senza eseguirlo e segnala i problemi prima che diventino errori veri. È un revisore automatico che rilegge ogni riga.
- **Errori probabili:** codice che compila ma rischia di sbagliare o di fermarsi (un `unwrap()` su un file che può mancare, un confronto sempre vero, un ciclo senza fine).
- **Codice complicato:** suggerisce la forma più semplice (`if x == true` diventa `if x`, una copia inutile di una variabile si toglie).
- **Lentezze evitabili:** per esempio una stringa ricostruita a ogni giro di un ciclo.
- **Le regole del progetto:** quelle di `97_REGOLE\RUST.md` (sezione Lint del workspace), tradotte per la macchina nel `Cargo.toml` della radice (`[workspace.lints.rust]` e `[workspace.lints.clippy]`): niente `unsafe`, documentazione `///` di ogni elemento pubblico, niente `unwrap`/`expect` fuori dai test. Oltre a queste, clippy ha centinaia di controlli suoi già attivi.

| Chi | Cosa controlla |
|---|---|
| compilatore (`cargo build`) | che il codice sia **corretto**: si può trasformare in un programma |
| `cargo fmt` | che il testo sia **in ordine** (rientri, spazi, a capo) |
| `cargo clippy` | che il codice sia **scritto bene** e rispetti le regole |
| `cargo test` | che il programma **si comporti** come previsto |

Nel collaudo si lancia con `cargo clippy --workspace -- -D warnings` (navigatore: menu `C`, voce 1): `-D warnings` trasforma ogni avviso in errore, quindi basta un avviso perché l'ESITO sia ERRORE e il codice non si consegni. Gli avvisi di librerie esterne in sola lettura (per esempio `egui_custom`) compaiono ma non bloccano.

## Errori e log
- Ogni funzione che può fallire restituisce `base_err::Risultato<T>`; il punto di chiamata entra nell'errore.
- Il log passa da `base_log` (R4). Un `println!` non è un log.

## Organizzazione del codice
- Un file ha una responsabilità. Un modulo sopra le 500 righe si divide.
- Nessuna funzione duplicata tra tipi: una funzione parametrica (lezione di TB30: sei funzioni quasi uguali per sei tipi di oggetto).
- Percorsi sempre relativi alla cartella del programma o alla radice del workspace.
- Dati di test in `tests\` del crate, mai dati reali.

## Dati Access
- Lettura/scrittura dei dati normali: SQLite, un file per micro; i micro con interfaccia usano SeaORM di `egui_custom` (`97_REGOLE\SQLITE.md`, sezione Accesso dai micro).
- Lettura dell'inventario degli oggetti (`MSysObjects`): solo via **DAO**, non via ODBC (permesso negato). Vedi `97_REGOLE\ACCESS.md`.

## Database SQLite
Il database dei micro (livello 50, proposta) è descritto in `97_REGOLE\SQLITE.md`.
