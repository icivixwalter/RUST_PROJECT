# ATTIVITA_CLAUDE.ps1 - finestra a parte che mostra cosa sta facendo Claude, aggiornata ogni secondo.
#   ATTIVITA_CLAUDE.ps1            mostra le attivita' (resta aperta; Ctrl+C per chiudere)
#   ATTIVITA_CLAUDE.ps1 -Apri      apre la finestra in una finestra di Windows Terminal tutta sua (ATTIVITA), ridimensionabile
#                                   (se e' gia' aperta non ne apre una seconda)
# Le righe le scrive BAT\attivita_claude.py, chiamato dagli hook di Claude (.claude\settings.local.json),
# nel log del giorno LOG\CLAUDE_ATTIVITA\CLAUDE_ATTIVITA_<AAAA_MM_GG>.log.
# Stato in alto: LAVORO (un comando e' in corso), RAGIONO (tra un comando e l'altro: Claude pensa o scrive),
# ATTESA (Claude aspetta un tuo permesso o una risposta), FERMO (ha finito). L'orologio dice da quanto dura lo stato.
# Sotto lo stato le attivita', dalla piu' recente (in alto) alla precedente; senza log di oggi un avviso dice che mancano gli hook.
param([switch]$Apri)

$Radice = Split-Path $PSScriptRoot -Parent
$CartellaLog = Join-Path $Radice 'LOG\CLAUDE_ATTIVITA'
$FilePid = Join-Path $CartellaLog 'FINESTRA_APERTA.pid'

function Finestra-Aperta {
    if (-not (Test-Path $FilePid)) { return $false }
    $id = 0
    if (-not [int]::TryParse((Get-Content $FilePid -ErrorAction SilentlyContinue | Select-Object -First 1), [ref]$id)) { return $false }
    $p = Get-Process -Id $id -ErrorAction SilentlyContinue
    return ($null -ne $p -and $p.ProcessName -match 'powershell')
}

if ($Apri) {
    if (Finestra-Aperta) { Write-Output 'Finestra delle attivita di Claude gia aperta.'; exit 0 }
    $script = Join-Path $PSScriptRoot 'ATTIVITA_CLAUDE.ps1'
    # finestra propria (non un pannello diviso accanto a Claude): si ingrandisce e si sposta da sola (richiesta dell'utente, 2026-12-17)
    & wt.exe -w ATTIVITA new-tab --title 'ATTIVITA CLAUDE' powershell.exe -NoProfile -ExecutionPolicy Bypass -File $script
    exit 0
}

New-Item -ItemType Directory -Force $CartellaLog | Out-Null
Set-Content -Path $FilePid -Value $PID -Encoding ascii
$Host.UI.RawUI.WindowTitle = 'ATTIVITA CLAUDE'
try { [Console]::CursorVisible = $false } catch {}
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$Colori = @{ RICHIESTA = 'Cyan'; LAVORO = 'Yellow'; FATTO = 'Green'; ERRORE = 'Red'; ATTESA = 'Magenta'; FERMO = 'Gray'; AVVIO = 'DarkCyan'; ALTRO = 'DarkGray' }
$Righe = New-Object System.Collections.Generic.List[object]
$FileLetto = ''; $Posizione = 0
$Stato = 'FERMO'; $Dal = Get-Date; $Dettaglio = 'nessuna attivita registrata oggi'
$Giri = '|', '/', '-', '\'; $Giro = 0

function Leggi-Nuove {
    $f = Join-Path $CartellaLog ('CLAUDE_ATTIVITA_{0}.log' -f (Get-Date -Format 'yyyy_MM_dd'))
    if ($f -ne $script:FileLetto) { $script:FileLetto = $f; $script:Posizione = 0; $script:Righe.Clear() }
    if (-not (Test-Path $f)) { return }
    $fs = $null
    try {
        $fs = [System.IO.File]::Open($f, 'Open', 'Read', 'ReadWrite')
        if ($fs.Length -lt $script:Posizione) { $script:Posizione = 0 }
        $null = $fs.Seek($script:Posizione, 'Begin')
        $sr = New-Object System.IO.StreamReader($fs, [System.Text.Encoding]::UTF8)
        $testo = $sr.ReadToEnd()
        $script:Posizione = $fs.Position
    } catch { return } finally { if ($fs) { $fs.Dispose() } }
    foreach ($r in ($testo -split "`n")) {
        $r = $r.TrimEnd("`r")
        if ($r -eq '') { continue }
        $p = $r.Split('|', 3)
        if ($p.Count -lt 3) { continue }
        $script:Righe.Add([pscustomobject]@{ Ora = $p[0]; Stato = $p[1]; Testo = $p[2] })
        $nuovo = switch ($p[1]) { 'LAVORO' { 'LAVORO' } 'ATTESA' { 'ATTESA' } 'FERMO' { 'FERMO' } 'AVVIO' { 'FERMO' } default { 'RAGIONO' } }
        $script:Stato = $nuovo
        $script:Dettaglio = $p[2]
        try { $script:Dal = [datetime]::ParseExact($p[0], 'HH:mm:ss', $null) } catch { $script:Dal = Get-Date }
    }
    while ($script:Righe.Count -gt 500) { $script:Righe.RemoveAt(0) }
}

function Scrivi($testo, $colore, $larghezza) {
    if ($testo.Length -gt $larghezza) { $testo = $testo.Substring(0, $larghezza) }
    Write-Host ($testo.PadRight($larghezza)) -ForegroundColor $colore -NoNewline
    Write-Host ''
}

$UltimaDim = ''
while ($true) {
    Leggi-Nuove
    $l = [Math]::Max(20, [Console]::WindowWidth - 1)
    $h = [Math]::Max(8, [Console]::WindowHeight - 1)
    $dim = "$l x $h"
    if ($dim -ne $UltimaDim) { Clear-Host; $UltimaDim = $dim }
    [Console]::SetCursorPosition(0, 0)
    $durata = (Get-Date) - $Dal
    if ($durata.TotalSeconds -lt 0) { $durata = [timespan]::Zero }
    $orologio = '{0:00}:{1:00}' -f [Math]::Floor($durata.TotalMinutes), $durata.Seconds
    $Giro = ($Giro + 1) % 4
    switch ($Stato) {
        'LAVORO'  { $titolo = " $($Giri[$Giro]) LAVORO da $orologio";  $col = 'Yellow';  $sotto = "   $Dettaglio" }
        'RAGIONO' { $titolo = " $($Giri[$Giro]) RAGIONO da $orologio"; $col = 'Cyan';    $sotto = '   penso o scrivo la risposta (dopo: ' + $Dettaglio + ')' }
        'ATTESA'  { $titolo = " !! ASPETTO TE da $orologio";           $col = 'Magenta'; $sotto = "   $Dettaglio" }
        default   { $titolo = " -- FERMO da $orologio";                $col = 'Gray';    $sotto = '   aspetto la tua prossima richiesta' }
    }
    Scrivi (' ATTIVITA DI CLAUDE  ' + (Get-Date -Format 'HH:mm:ss')) 'White' $l
    Scrivi $titolo $col $l
    Scrivi $sotto $col $l
    Scrivi ('-' * $l) 'DarkGray' $l
    $spazio = $h - 4
    if ($Righe.Count -eq 0) {
        # nessuna riga oggi: quasi sempre mancano gli hook (.claude\settings.local.json, fuori da git): lo si dice invece di restare vuoti
        Scrivi ' NESSUNA ATTIVITA REGISTRATA OGGI' 'Yellow' $l
        Scrivi (' log atteso: ' + $FileLetto) 'Yellow' $l
        Scrivi ' se Claude lavora e qui non compare nulla, mancano gli hook:' 'Yellow' $l
        Scrivi ' .claude\settings.local.json (97_REGOLE\REGOLE.md, regola 2.5 Schede)' 'Yellow' $l
        $spazio = $spazio - 4
    }
    # dalla piu' recente (in alto) alla precedente (richiesta dell'utente, 2026-12-17)
    $ultime = @($Righe | Select-Object -Last $spazio)
    [array]::Reverse($ultime)
    foreach ($r in $ultime) {
        $c = $Colori[$r.Stato]; if (-not $c) { $c = 'White' }
        Scrivi ('{0} {1,-9} {2}' -f $r.Ora, $r.Stato, $r.Testo) $c $l
    }
    for ($i = $ultime.Count; $i -lt $spazio; $i++) { Scrivi '' 'White' $l }
    Start-Sleep -Milliseconds 1000
}
