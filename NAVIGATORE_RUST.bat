@echo off
rem NAVIGATORE di RUST_PROJECT: unico ingresso, nella cartella madre (menu a frecce, motore in BAT\NAVIGATORE.ps1).
rem Si lancia da Windows Terminal o con il doppio clic. Regole: 97_REGOLE\NAVIGATORE.md, sezione "Avvio su un PC nuovo".
rem Se il bat sta in una cartella qualunque (per esempio scaricato in Download, in ufficio):
rem   1. crea C:\CASA\RUST_PROJECT\BAT se manca;
rem   2. scarica da GitHub in quella cartella i file del navigatore (NAVIGATORE.ps1, LUOGO_LOG.ps1, RICOSTRUISCI_DA_GITHUB.ps1);
rem      se C:\CASA\RUST_PROJECT e' una copia git (casa) non scarica niente: i file si aggiornano solo con git;
rem      se lo scarico non riesce e il file c'e' gia', si usa quello che c'e';
rem   3. avvia il navigatore di C:\CASA\RUST_PROJECT. Da li' la voce Z ricostruisce tutto il progetto da GitHub.
setlocal
set "PS1=%~dp0BAT\NAVIGATORE.ps1"
if exist "%PS1%" goto avvia

set "RADICE=C:\CASA\RUST_PROJECT"
set "RAW=https://raw.githubusercontent.com/icivixwalter/RUST_PROJECT/main/BAT"
set "PS1=%RADICE%\BAT\NAVIGATORE.ps1"
echo NAVIGATORE_RUST: il bat non e' nella cartella madre, uso %RADICE%
if not exist "%RADICE%\BAT\" (
    echo STATO: creo %RADICE%\BAT
    mkdir "%RADICE%\BAT"
)
if not exist "%RADICE%\BAT\" (
    echo ERRORE: non riesco a creare %RADICE%\BAT
    pause
    exit /b 2
)
if exist "%RADICE%\.git\" (
    echo STATO: %RADICE% e' una copia git: non scarico niente, i file si aggiornano con git
    goto controlla
)
for %%F in (NAVIGATORE.ps1 LUOGO_LOG.ps1 RICOSTRUISCI_DA_GITHUB.ps1) do call :scarica %%F

:controlla
if exist "%PS1%" goto avvia
echo ERRORE: manca %PS1% e non sono riuscito a scaricarlo da GitHub (rete? indirizzo %RAW%)
pause
exit /b 2

:avvia
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" %*
exit /b %errorlevel%

:scarica
rem un file da GitHub: prima in .nuovo, poi al posto del vecchio solo se lo scarico e' riuscito (il vecchio non si perde mai)
echo STATO: scarico %1
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { Invoke-WebRequest -UseBasicParsing -Uri '%RAW%/%1' -OutFile '%RADICE%\BAT\%1.nuovo'; exit 0 } catch { Write-Host ('  non riuscito: ' + $_.Exception.Message); exit 1 }"
if errorlevel 1 (
    if exist "%RADICE%\BAT\%1.nuovo" del "%RADICE%\BAT\%1.nuovo"
    echo AVVISO: %1 non scaricato
    exit /b 1
)
move /y "%RADICE%\BAT\%1.nuovo" "%RADICE%\BAT\%1" >nul
echo   %1 aggiornato
exit /b 0
