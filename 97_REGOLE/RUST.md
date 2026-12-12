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
- `unsafe_code = "forbid"`: niente `unsafe`. Un'eccezione (per esempio COM/DAO) sta in un crate dedicato, con la motivazione in `CLAUDE.md` di quel crate.
- `missing_docs = "warn"`: ogni elemento pubblico ha un commento `///` (è la "Description" del codice).
- `clippy::unwrap_used` e `expect_used`: solo nei test.

## Errori e log
- Ogni funzione che può fallire restituisce `base_err::Risultato<T>`; il punto di chiamata entra nell'errore.
- Il log passa da `base_log` (R4). Un `println!` non è un log.

## Organizzazione del codice
- Un file ha una responsabilità. Un modulo sopra le 500 righe si divide.
- Nessuna funzione duplicata tra tipi: una funzione parametrica (lezione di TB30: sei funzioni quasi uguali per sei tipi di oggetto).
- Percorsi sempre relativi alla cartella del programma o alla radice del workspace.
- Dati di test in `tests\` del crate, mai dati reali.

## Dati Access
- Lettura/scrittura dei dati normali: `base_db` dietro un `trait` (decisione D2 del piano: motore SQLite o Access/ODBC, i micro non lo sanno).
- Lettura dell'inventario degli oggetti (`MSysObjects`): solo via **DAO**, non via ODBC (permesso negato). Vedi `97_REGOLE\ACCESS.md`.

## Database SQLite
Il database dei micro (livello 50, proposta) è descritto in `97_REGOLE\SQLITE.md`.
