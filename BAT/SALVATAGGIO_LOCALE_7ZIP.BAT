@ECHO OFF
REM ======================================================================================
REM  SALVATAGGIO_LOCALE_7ZIP.BAT  -  salvataggio locale incrementale, per crate
REM  Adattato da ZIP_7ZIP_INCREMENTALE_{CRIPTA+DECODIFICA_INTERNO}.BAT (modello Access).
REM
REM  USO
REM   SALVATAGGIO_LOCALE_7ZIP.BAT                 menu: scegli cosa salvare
REM   SALVATAGGIO_LOCALE_7ZIP.BAT 02_BASE         un crate (anche solo "02")
REM   SALVATAGGIO_LOCALE_7ZIP.BAT 04_CASA\04_AUTO   un micro annidato (archivio 04_AUTO_Backup...)
REM   SALVATAGGIO_LOCALE_7ZIP.BAT RADICE          file liberi, .git, BAT, .cargo
REM   SALVATAGGIO_LOCALE_7ZIP.BAT TUTTO           tutto il progetto in un solo archivio (senza le cartelle MDB)
REM   SALVATAGGIO_LOCALE_7ZIP.BAT 04_CASA\04_SPES\MDB   i database Access di un micro (archivio 04_SPES_MDB_Backup...)
REM   SALVATAGGIO_LOCALE_7ZIP.BAT A               tutti i crate uno per uno, piu' la radice
REM   SALVATAGGIO_LOCALE_7ZIP.BAT 02_BASE 04_CASA   piu' cartelle nello stesso giro (selezione del navigatore)
REM   opzioni: NOPAUSE (niente pausa finale), NOOPEN (non apre SALVATAGGIO_<LUOGO>_LOG.MD alla fine),
REM            HASH0 / HASH1 / HASH2 (esito dell'impronta fatta prima dal navigatore: va nel riepilogo e nell'esito del giro)
REM
REM  DOVE SALVA (fuori da git)
REM   SALVATAGGI\<NOME>_Backup\<NOME>_Backup_<AAAA_MM_GG>\<NOME>_Backup_<AAAA_MM_GG>.GE614
REM   piu' l'elenco del contenuto (_LISTA.TXT). Un archivio al giorno per ogni NOME:
REM   se esiste lo aggiorna (incrementale), non lo ricrea. Non cancella e non sovrascrive
REM   gli archivi dei giorni precedenti.
REM   .zip e .GE614: all'avvio decodifica (.GE614 a .zip), alla fine cripta (.zip a .GE614).
REM
REM  COSA ESCLUDE: 98_TARGET, target, SALVATAGGI, LOG, BACKUP_*, *.ldb, *.laccdb
REM  Le cartelle MDB (database Access di un macro o micro) hanno salvataggi loro, solo quando
REM  si sceglie (database grandi: decisione dell'utente 2026-12-13, 97_REGOLE\REGOLE.md, capitolo 5 ACCESS):
REM  i salvataggi dei crate, TUTTO e A non le includono.
REM  Il crate NN_XXXX contiene i suoi micro annidati. La radice contiene anche .git; ogni cartella con una repository propria porta con se' il suo .git.
REM
REM  LOG: LOG\SALVATAGGI_LOCALI\SALV_<NOME>_<data>_<ora>_LOG.txt, uno per esecuzione;
REM  riga INIZIO/FINE in LOG\NAVIGATORE_<LUOGO>_LOG.MD (registro di tutte le attivita', sempre in aggiunta).
REM  GIRO: ogni chiamata del bat e' un giro (una cartella, A o un elenco). Il giro riscrive da zero
REM   LOG\SALVATAGGI_LOCALI\SALVATAGGIO_<LUOGO>_LOG.MD: attivita' del giro (le stesse righe INIZIO/FINE
REM   del registro), poi in fondo il riepilogo (una riga per cartella) e l'ESITO DEL GIRO; alla fine lo
REM   apre con il Blocco note. Ogni cartella si salva richiamando il bat su se' stesso (SALV_FIGLIO=1).
REM   I log SALV_*_LOG.txt e il registro restano tutti (regola d'oro 7): sono lo storico.
REM  CODICE DI USCITA: 0 OK, 1 OK con avvisi, 2 ERRORE
REM ======================================================================================
SETLOCAL DISABLEDELAYEDEXPANSION

SET "VERSIONE=2026.12.14-b"
SET "ZIPEXE=C:\Program Files\7-Zip\7z.exe"
SET "NOPAUSE=0"
SET "NOOPEN=0"
SET "ELENCO="
REM HASH0/HASH1/HASH2: esito dell'impronta fatta dal navigatore prima del giro (tasto T), da scrivere nel riepilogo
SET "HASHRC="
FOR %%A IN (%*) DO (
    IF /I "%%~A"=="NOPAUSE" (SET "NOPAUSE=1") ELSE IF /I "%%~A"=="NOOPEN" (SET "NOOPEN=1") ELSE IF /I "%%~A"=="HASH0" (SET "HASHRC=0") ELSE IF /I "%%~A"=="HASH1" (SET "HASHRC=1") ELSE IF /I "%%~A"=="HASH2" (SET "HASHRC=2") ELSE CALL :AGGIUNGI "%%~A"
)
FOR %%I IN ("%~dp0..") DO SET "RADICE=%%~fI"
SET "LOGDIR=%RADICE%\LOG\SALVATAGGI_LOCALI"
REM registro del luogo (LOG\NAVIGATORE_<LUOGO>_LOG.MD): il nome lo da BAT\LUOGO_LOG.ps1, un solo posto
SET "NAVLOG=%RADICE%\LOG\NAVIGATORE_%COMPUTERNAME%_LOG.MD"
FOR /F "delims=" %%I IN ('powershell -NoProfile -ExecutionPolicy Bypass -File "%RADICE%\BAT\LUOGO_LOG.ps1" -Radice "%RADICE%"') DO SET "NAVLOG=%%I"
REM il luogo (CASA, UFFICIO, ...) si ricava dal nome del registro: NAVIGATORE_<LUOGO>_LOG
FOR %%F IN ("%NAVLOG%") DO SET "LUOGO=%%~nF"
SET "LUOGO=%LUOGO:~11,-4%"
SET "RIEP=%LOGDIR%\SALVATAGGIO_%LUOGO%_LOG.MD"
REM righe del riepilogo raccolte durante il giro e scritte in fondo al .MD (file di lavoro, riscritto a ogni giro)
SET "RIGHE=%LOGDIR%\SALVATAGGIO_%LUOGO%_RIGHE.tmp"

REM il bat richiamato dal giro salva una cartella sola; chiamato da fuori apre un giro
IF NOT DEFINED SALV_FIGLIO GOTO :GIRO
SET "SCELTA=%ELENCO:~1%"
IF /I "%SCELTA:~-4%"=="\MDB" GOTO :MDBSALVA

REM --- risolvo NOME ---
SET "NOME="
IF /I "%SCELTA%"=="TUTTO" SET "NOME=TUTTO"
IF /I "%SCELTA%"=="RADICE" SET "NOME=RADICE"
IF NOT DEFINED NOME IF EXIST "%RADICE%\%SCELTA%\" SET "NOME=%SCELTA%"
IF NOT DEFINED NOME FOR /D %%D IN ("%RADICE%\%SCELTA%_*") DO IF NOT DEFINED NOME SET "NOME=%%~nxD"
IF NOT DEFINED NOME (
    CALL :ERRPRIMA "%SCELTA%" "non e' un crate, ne' TUTTO, RADICE o A"
    EXIT /B 2
)
IF /I "%NOME%"=="TUTTO" GOTO :PARTI
IF /I "%NOME%"=="RADICE" GOTO :PARTI
CALL :ISCRATE "%NOME%"
IF ERRORLEVEL 1 (
    CALL :ERRPRIMA "%NOME%" "non si salva come crate"
    EXIT /B 2
)
REM un micro annidato (es. 04_CASA\04_AUTO): SRC e' il percorso, NOME l'ultima parte
SET "SRC=%NOME%"
IF NOT "%NOME:\=%"=="%NOME%" FOR %%F IN ("%NOME%") DO SET "NOME=%%~nxF"
GOTO :PARTI2

:PARTI
SET "SRC=%NOME%"
GOTO :PARTI2

REM --- cartella MDB di un macro o micro (04_CASA\04_SPES\MDB): archivio 04_SPES_MDB ---
:MDBSALVA
SET "SRC=%SCELTA%"
IF NOT EXIST "%RADICE%\%SRC%\" (
    CALL :ERRPRIMA "%SRC%" "la cartella non esiste"
    EXIT /B 2
)
FOR %%F IN ("%SRC:~0,-4%") DO SET "NOME=%%~nxF_MDB"
SET "ISMDB=1"

:PARTI2

SET "STAMP="
FOR /F "delims=" %%X IN ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HH-mm-ss"') DO SET "STAMP=%%X"
IF "%STAMP%"=="" (
    CALL :ERRPRIMA "%NOME%" "impossibile leggere la data con PowerShell"
    EXIT /B 2
)
SET "TODAY=%STAMP:~0,10%"
SET "TODAY=%TODAY:-=_%"

SET "DEST=%RADICE%\SALVATAGGI\%NOME%_Backup\%NOME%_Backup_%TODAY%"
SET "OUT=%DEST%\%NOME%_Backup_%TODAY%"
SET "LOG=%LOGDIR%\SALV_%NOME%_%STAMP%_LOG.txt"
SET "ESCLM=-x!98_TARGET\* -x!SALVATAGGI\* -x!LOG\* -xr!target -xr!BACKUP_* -xr!*.ldb -xr!*.laccdb"
SET "ESCL=%ESCLM% -xr!MDB"
SET "AVVISI=0"
SET "ERRORI=0"
SET "PASSI_OK=0"

CALL :LOG "=============== SALVATAGGIO LOCALE 7-ZIP ==============="
CALL :LOG "Versione bat : %VERSIONE%"
CALL :LOG "PC           : %COMPUTERNAME%   Utente: %USERNAME%"
CALL :LOG "Radice       : %RADICE%"
CALL :LOG "Salvo        : %NOME%"
CALL :LOG "Cartella     : %DEST%"
CALL :LOG "Archivio     : %OUT%.zip  (poi .GE614)"
CALL :LOG "Log          : %LOG%"
CALL :NAV "INIZIO %NOME%"

REM ---------------------------------------------------------------- passo 1
CALL :STATO "passo 1: controllo 7-Zip e cartelle"
IF NOT EXIST "%ZIPEXE%" (
    CALL :LOG "ERRORE: 7-Zip non trovato in %ZIPEXE%"
    SET /A ERRORI+=1
    GOTO :FINE
)
IF NOT EXIST "%DEST%\" MKDIR "%DEST%"
IF NOT EXIST "%DEST%\" (
    CALL :LOG "ERRORE: impossibile creare %DEST%"
    SET /A ERRORI+=1
    GOTO :FINE
)
CALL :LOG "passo 1 terminato: OK"
SET /A PASSI_OK+=1

REM ---------------------------------------------------------------- passo 2
CALL :STATO "passo 2: stato di git (solo scrittura nel log)"
WHERE git >NUL 2>&1
IF ERRORLEVEL 1 (
    CALL :LOG "git non trovato: stato non registrato"
    SET /A AVVISI+=1
) ELSE (
    IF EXIST "%RADICE%\.git\" (
        CALL :LOG "repository RUST_PROJECT (radice): stato"
        git -C "%RADICE%" status --short >>"%LOG%" 2>&1
    ) ELSE (
        CALL :LOG "nessun repository git alla radice"
        SET /A AVVISI+=1
    )
    IF /I NOT "%NOME%"=="TUTTO" IF /I NOT "%NOME%"=="RADICE" IF EXIST "%RADICE%\%SRC%\.git\" (
        CALL :LOG "repository della cartella %NOME% (RUST_...): stato"
        git -C "%RADICE%\%SRC%" status --short >>"%LOG%" 2>&1
    )
    CALL :LOG "git status scritto nel log (vuoto = pulito; le modifiche non committate vanno dichiarate; ogni cartella ha la sua repository)"
)
CALL :LOG "passo 2 terminato: OK"
SET /A PASSI_OK+=1

REM ---------------------------------------------------------------- passo 3
CALL :STATO "passo 3: decodifica dell'archivio di oggi (da .GE614 a .zip)"
IF EXIST "%OUT%.GE614" (
    IF EXIST "%OUT%.zip" (
        CALL :LOG "ERRORE: esistono sia .zip sia .GE614 di oggi: controlla a mano, non tocco nulla"
        SET /A ERRORI+=1
        GOTO :FINE
    )
    REN "%OUT%.GE614" "%NOME%_Backup_%TODAY%.zip"
    IF ERRORLEVEL 1 (
        CALL :LOG "ERRORE: rinomina da .GE614 a .zip non riuscita"
        SET /A ERRORI+=1
        GOTO :FINE
    )
    CALL :LOG "archivio di oggi gia' presente: decodificato, sara' aggiornato"
) ELSE (
    CALL :LOG "nessun archivio di oggi per %NOME%: ne creo uno nuovo"
)
CALL :LOG "passo 3 terminato: OK"
SET /A PASSI_OK+=1

REM ---------------------------------------------------------------- passo 4
CALL :STATO "passo 4: 7z u (incrementale)"
PUSHD "%RADICE%"
SET "RC7Z=0"
REM il codice di 7-Zip si legge con CALL :MAXRC (dentro un blocco %ERRORLEVEL% sarebbe quello di prima)
IF /I "%NOME%"=="TUTTO" (
    "%ZIPEXE%" u -tzip -r "%OUT%.zip" * %ESCL% >>"%LOG%" 2>&1
    CALL :MAXRC
) ELSE IF /I "%NOME%"=="RADICE" (
    "%ZIPEXE%" u -tzip "%OUT%.zip" "*.*" -r- >>"%LOG%" 2>&1
    CALL :MAXRC
    "%ZIPEXE%" u -tzip "%OUT%.zip" .git .cargo BAT %ESCL% >>"%LOG%" 2>&1
    CALL :MAXRC
) ELSE IF DEFINED ISMDB (
    "%ZIPEXE%" u -tzip "%OUT%.zip" "%SRC%" %ESCLM% >>"%LOG%" 2>&1
    CALL :MAXRC
) ELSE (
    "%ZIPEXE%" u -tzip "%OUT%.zip" "%SRC%" %ESCL% >>"%LOG%" 2>&1
    CALL :MAXRC
)
POPD
IF %RC7Z% GEQ 2 (
    CALL :LOG "passo 4 terminato: ERRORE 7-Zip, codice %RC7Z%"
    SET /A ERRORI+=1
    GOTO :CRIPTA
)
IF %RC7Z% EQU 1 (
    CALL :LOG "passo 4 terminato: OK con AVVISO (codice 1: di solito un file bloccato, per esempio aperto in Sublime)"
    SET /A AVVISI+=1
) ELSE (
    CALL :LOG "passo 4 terminato: OK"
)
SET /A PASSI_OK+=1

REM ---------------------------------------------------------------- passo 5
CALL :STATO "passo 5: verifica dell'archivio (7z t)"
"%ZIPEXE%" t "%OUT%.zip" >>"%LOG%" 2>&1
IF ERRORLEVEL 1 (
    CALL :LOG "passo 5 terminato: ERRORE, l'archivio non supera la verifica"
    SET /A ERRORI+=1
) ELSE (
    CALL :LOG "passo 5 terminato: OK"
    SET /A PASSI_OK+=1
)

REM ---------------------------------------------------------------- passo 6
CALL :STATO "passo 6: elenco del contenuto (7z l)"
"%ZIPEXE%" l "%OUT%.zip" >"%OUT%_LISTA.TXT" 2>>"%LOG%"
IF ERRORLEVEL 2 (
    CALL :LOG "passo 6 terminato: ERRORE"
    SET /A ERRORI+=1
) ELSE (
    CALL :LOG "passo 6 terminato: OK, elenco in %OUT%_LISTA.TXT"
    SET /A PASSI_OK+=1
)

REM ---------------------------------------------------------------- passo 7
:CRIPTA
CALL :STATO "passo 7: cripta (da .zip a .GE614)"
IF EXIST "%OUT%.zip" (
    REN "%OUT%.zip" "%NOME%_Backup_%TODAY%.GE614"
    IF ERRORLEVEL 1 (
        CALL :LOG "passo 7 terminato: ERRORE, rinomina non riuscita: l'archivio resta come .zip"
        SET /A ERRORI+=1
    ) ELSE (
        CALL :LOG "passo 7 terminato: OK, archivio %OUT%.GE614"
        SET /A PASSI_OK+=1
    )
) ELSE (
    CALL :LOG "passo 7 saltato: nessun .zip da rinominare"
)

:FINE
CALL :LOG "-----------------------------------------------------------"
CALL :LOG "RIEPILOGO: passi riusciti %PASSI_OK%, avvisi %AVVISI%, errori %ERRORI%"
SET "RC=0"
SET "ESITOTXT=OK"
IF %AVVISI% GTR 0 SET "RC=1"
IF %AVVISI% GTR 0 SET "ESITOTXT=OK CON AVVISI"
IF %ERRORI% GTR 0 SET "RC=2"
IF %ERRORI% GTR 0 SET "ESITOTXT=ERRORE"
CALL :LOG "ESITO: %ESITOTXT%"
CALL :NAV "FINE %NOME% esito=%RC%"
REM la riga del riepilogo va in fondo al .MD del giro, che la scrive dopo tutte le attivita'
>>"%RIGHE%" ECHO %NOME%   ESITO: %ESITOTXT%   avvisi %AVVISI%, errori %ERRORI%   log: %LOG%
ENDLOCAL & EXIT /B %RC%

REM ---------------------------------------------------------------- il giro
:GIRO
SET "SCELTA="
IF NOT DEFINED ELENCO CALL :MENU
IF DEFINED SCELTA SET "ELENCO= %SCELTA%"
IF NOT DEFINED ELENCO (
    ECHO Nessuna scelta: esco.
    EXIT /B 0
)
IF NOT EXIST "%LOGDIR%\" MKDIR "%LOGDIR%"
REM data e ora del giro nel formato 2026 12 14  22:40:01
SET "G="
FOR /F "delims=" %%X IN ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HH-mm-ss"') DO SET "G=%%X"
SET "QUANDO=%G:~0,4% %G:~5,2% %G:~8,2%  %G:~11,2%:%G:~14,2%:%G:~17,2%"
REM cartelle del giro come si leggono nel separatore (A = tutte)
SET "CTXT=%ELENCO%"
IF /I "%ELENCO%"==" A" SET "CTXT= A (tutte le cartelle 01-99 una per una e la radice)"
REM separatore del giro nel registro (sempre in aggiunta) e nuovo .MD del giro (riscritto da zero)
CALL :SEPARATORE "%NAVLOG%"
>"%RIEP%" ECHO # SALVATAGGIO - ultimo giro (%LUOGO%)
>>"%RIEP%" ECHO.
>>"%RIEP%" ECHO Riscritto da zero a ogni salvataggio. Lo storico resta nei log SALV_*_LOG.txt e in LOG\NAVIGATORE_%LUOGO%_LOG.MD (97_REGOLE\REGOLE.md, regola 2.4 Log).
>>"%RIEP%" ECHO.
>>"%RIEP%" ECHO ## Attivita'
>>"%RIEP%" ECHO.
>>"%RIEP%" ECHO ```text
CALL :SEPARATORE "%RIEP%"
TYPE NUL >"%RIGHE%"
SET "RCMAX=0"
IF DEFINED HASHRC CALL :RIGAHASH
SET "SALV_FIGLIO=1"
FOR %%N IN (%ELENCO%) DO CALL :UNO "%%~N"
SET "ESITOTXT=OK: nessun avviso e nessun errore"
IF "%RCMAX%"=="1" SET "ESITOTXT=OK CON AVVISI: guarda le righe con ESITO OK CON AVVISI"
IF "%RCMAX%"=="2" SET "ESITOTXT=ERRORE: guarda le righe con ESITO ERRORE"
REM in fondo al .MD: il riepilogo, una riga per cartella, e l'esito del giro (anche nel registro)
>>"%RIEP%" ECHO ```
>>"%RIEP%" ECHO.
>>"%RIEP%" ECHO ## Riepilogo
>>"%RIEP%" ECHO.
>>"%RIEP%" ECHO ```text
TYPE "%RIGHE%" >>"%RIEP%"
>>"%RIEP%" ECHO -----------------------------------------------------------------------
>>"%RIEP%" ECHO ESITO DEL GIRO: %ESITOTXT%
>>"%RIEP%" ECHO ```
>>"%NAVLOG%" ECHO %QUANDO%  SALVATAGGIO ESITO DEL GIRO: %ESITOTXT%  riepilogo=%RIEP%
ECHO.
ECHO ESITO DEL GIRO: %ESITOTXT%
ECHO Riepilogo: %RIEP%
IF "%NOOPEN%"=="0" START "" notepad.exe "%RIEP%"
IF "%NOPAUSE%"=="0" PAUSE
ENDLOCAL & EXIT /B %RCMAX%

REM una voce dell'elenco: A = tutte le cartelle 01-99 una per una e la radice
:UNO
IF /I NOT "%~1"=="A" (
    CALL :UNACARTELLA "%~1"
    EXIT /B 0
)
FOR /D %%D IN ("%RADICE%\??_*") DO CALL :UNACARTELLA "%%~nxD"
CALL :UNACARTELLA RADICE
EXIT /B 0

REM salva una cartella richiamando il bat su se' stesso (SALV_FIGLIO=1) e tiene il codice piu' alto
:UNACARTELLA
CALL :ISCRATE "%~1"
IF ERRORLEVEL 1 EXIT /B 0
CALL "%~f0" "%~1" NOPAUSE NOOPEN
SET "RCX=%ERRORLEVEL%"
IF %RCX% GTR %RCMAX% SET "RCMAX=%RCX%"
EXIT /B 0

REM ---------------------------------------------------------------- subroutine
:AGGIUNGI
REM aggiunge una cartella all'elenco del giro
SET "ELENCO=%ELENCO% %~1"
EXIT /B 0

:SEPARATORE
REM inizio di un giro: separatore, data e cartelle (nel registro e nel .MD del giro)
>>"%~1" ECHO =======================================================================
>>"%~1" ECHO %QUANDO%  SALVATAGGIO  PC %COMPUTERNAME%  cartelle:%CTXT%
>>"%~1" ECHO =======================================================================
EXIT /B 0

:RIGAHASH
REM esito dell'impronta (HASH Genera, fatta dal navigatore prima del giro): attivita', riepilogo ed esito del giro
SET "HASHLOG="
FOR /F "delims=" %%F IN ('DIR /B /O:D "%RADICE%\LOG\HASH\HASH_Genera_*_LOG.txt" 2^>NUL') DO SET "HASHLOG=%RADICE%\LOG\HASH\%%F"
SET "HT=OK"
IF "%HASHRC%"=="1" SET "HT=OK CON AVVISI"
IF "%HASHRC%"=="2" SET "HT=ERRORE"
REM numero di file controllati, dalla riga "file nel perimetro: N ..." del log di HASH (il percorso del log resta nel registro)
SET "HL="
SET "NFILE=?"
IF DEFINED HASHLOG FOR /F "delims=" %%L IN ('findstr /C:"perimetro:" "%HASHLOG%" 2^>NUL') DO SET "HL=%%L"
IF DEFINED HL CALL :FILEHASH
REM blocco breve staccato con i separatori, uguale nelle attivita' e in cima al riepilogo
CALL :BLOCCOHASH "%RIEP%"
CALL :BLOCCOHASH "%RIGHE%"
>>"%NAVLOG%" ECHO %QUANDO%  HASH prima del giro: esito=%HASHRC%  log=%HASHLOG%
IF %HASHRC% GTR %RCMAX% SET "RCMAX=%HASHRC%"
EXIT /B 0

:FILEHASH
SET "NFILE=%HL:*perimetro: =%"
FOR /F "tokens=1" %%N IN ("%NFILE%") DO SET "NFILE=%%N"
EXIT /B 0

:BLOCCOHASH
>>"%~1" ECHO _______________________________________________________________________
>>"%~1" ECHO HASH = %HT%   (impronta prima del giro, %NFILE% file)
>>"%~1" ECHO _______________________________________________________________________
EXIT /B 0

:ERRPRIMA
REM errore prima di cominciare il salvataggio di una cartella: a video e nel riepilogo del giro
ECHO ERRORE: %~1: %~2
>>"%RIGHE%" ECHO %~1   ESITO: ERRORE   %~2
EXIT /B 0

:MAXRC
IF %ERRORLEVEL% GTR %RC7Z% SET "RC7Z=%ERRORLEVEL%"
EXIT /B 0

:ISCRATE
SETLOCAL ENABLEDELAYEDEXPANSION
SET "X=%~1"
SET "ESCL2=;98_TARGET;"
IF /I NOT "!ESCL2:;%X%;=!"=="!ESCL2!" (
    ENDLOCAL & EXIT /B 1
)
ENDLOCAL & EXIT /B 0

:MENU
SETLOCAL ENABLEDELAYEDEXPANSION
SET "N=0"
ECHO.
ECHO ======== SALVATAGGIO LOCALE: scegli cosa salvare ========
ECHO   [T] tutto il progetto, un solo archivio (senza le cartelle MDB)
ECHO   [R] radice: file liberi, .git, BAT, .cargo
ECHO   [A] tutti i crate uno per uno, piu' la radice
FOR /D %%D IN ("%RADICE%\??_*") DO (
    SET "NM=%%~nxD"
    CALL :ISCRATE "!NM!"
    IF NOT ERRORLEVEL 1 (
        SET /A N+=1
        SET "C!N!=!NM!"
        ECHO   [!N!] !NM!
    )
)
REM cartelle MDB dei macro, dei micro e dei sotto-micro
FOR /D %%A IN ("%RADICE%\??_*") DO (
    IF EXIST "%%A\MDB\" CALL :MDBVOCE "%%~nxA\MDB"
    FOR /D %%B IN ("%%A\??_*") DO (
        IF EXIST "%%B\MDB\" CALL :MDBVOCE "%%~nxA\%%~nxB\MDB"
        FOR /D %%C IN ("%%B\??_*") DO IF EXIST "%%C\MDB\" CALL :MDBVOCE "%%~nxA\%%~nxB\%%~nxC\MDB"
    )
)
ECHO   [0] esci
SET "R="
SET /P "R=Scelta: "
SET "SEL="
IF /I "!R!"=="T" SET "SEL=TUTTO"
IF /I "!R!"=="R" SET "SEL=RADICE"
IF /I "!R!"=="A" SET "SEL=A"
IF NOT DEFINED SEL IF DEFINED C%R% SET "SEL=!C%R%!"
ENDLOCAL & SET "SCELTA=%SEL%"
EXIT /B 0

:MDBVOCE
SET /A N+=1
SET "C!N!=%~1"
ECHO   [!N!] %~1   ^(database Access^)
EXIT /B 0

:LOG
SETLOCAL ENABLEDELAYEDEXPANSION
SET "T=%TIME:~0,8%"
SET "T=!T: =0!"
SET "M=%~1"
ECHO [!T!] !M!
>>"%LOG%" ECHO [!T!] !M!
ENDLOCAL
EXIT /B 0

:STATO
SETLOCAL ENABLEDELAYEDEXPANSION
SET "T=%TIME:~0,8%"
SET "T=!T: =0!"
SET "M=%~1"
ECHO STATO  !T!  [SALV]  !M!
>>"%LOG%" ECHO [!T!] STATO !M!
ENDLOCAL
EXIT /B 0

:NAV
SETLOCAL ENABLEDELAYEDEXPANSION
SET "T=%TIME:~0,8%"
SET "T=!T: =0!"
SET "M=%~1"
>>"%NAVLOG%" ECHO %STAMP:~0,10% !T! SALVATAGGIO_LOCALE_7ZIP !M!  log=%LOG%
REM le stesse righe nelle attivita' del .MD del giro
>>"%RIEP%" ECHO %STAMP:~0,10% !T! SALVATAGGIO_LOCALE_7ZIP !M!  log=%LOG%
ENDLOCAL
EXIT /B 0
