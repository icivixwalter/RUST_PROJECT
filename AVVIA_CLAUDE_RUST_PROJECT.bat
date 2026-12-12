@echo off
rem Apre una scheda Windows Terminal col profilo di RUST_PROJECT e avvia Claude.
rem   AVVIA_CLAUDE_RUST_PROJECT.bat                       radice, etichetta RUST_PROJECT
rem   AVVIA_CLAUDE_RUST_PROJECT.bat 04_CASA               livello 04_CASA (profilo "RUST 04_CASA")
rem   AVVIA_CLAUDE_RUST_PROJECT.bat 04_CASA "C:\...\04_AUTO"   stesso profilo, ma in un'altra cartella (micro)
rem Sta nella cartella madre (avvio diretto); lo usa anche il navigatore (voci G-1 e C).
rem Cartella, colore ed etichetta sono nel profilo: si aggiornano con BAT\AVVIA_CLAUDE_AGGIORNA_PROFILI_WT.ps1
if "%~1"=="" (
    wt -p "RUST_PROJECT"
) else if "%~2"=="" (
    wt -p "RUST %~1"
) else (
    wt -p "RUST %~1" -d "%~2"
)
