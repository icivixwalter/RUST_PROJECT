<#
 RIORDINA_APPUNTI.ps1 - rinumera la sezione "## IDEE" di README_APPUNTI_PERSONALI.md (radice). Il resto del file non si tocca.
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\RIORDINA_APPUNTI.ps1 [-Prova] [-File <percorso>]
       dal navigatore: menu G, voce 6.
 Forma della sezione (titoli Markdown: in Sublime si chiudono e si aprono con la freccia accanto al numero di riga):
   ## IDEE                          <- inizio; la sezione finisce al primo titolo "# " (livello 1) o alla fine del file
   (testo libero di introduzione)
   ## NN - ARGOMENTO (k)            <- argomento: NN progressivo, k = numero di idee (li scrive lo script)
   ### NN.MM_TITOLO DELL'IDEA        <- idea: NN.MM = argomento.idea (lo scrive lo script)
 Cosa fa:
   - rinumera argomenti (01, 02, ...) e idee dentro ogni argomento (01.01, 01.02, ...) nell'ordine in cui sono scritti;
   - idea nuova: basta "### TITOLO" in fondo al suo argomento (o dove si vuole dentro l'argomento);
   - argomento nuovo: basta "## NOME";
   - un'idea scritta prima del primo argomento (subito sotto l'introduzione) va nell'argomento "DA SMISTARE", in fondo;
   - spostare un'idea: cambia il suo prefisso in "NN.xx_" con il numero dell'argomento di destinazione (quello scritto ora):
     l'idea va in fondo a quell'argomento.
   Il testo delle idee non cambia; tra un blocco e l'altro resta una sola riga vuota. Dentro i blocchi ``` i "#" non sono titoli.
 Sicurezza: controlla che nessuna riga di testo vada persa; prima di scrivere salva una copia in
   SALVATAGGI\RADICE_Backup\README_APPUNTI_PERSONALI_<data_ora>.md (non si cancella nulla). Con -Prova non scrive il file:
   mette il risultato nel log. Log: LOG\APPUNTI\APP_<data_ora>_LOG.txt e riga in LOG\NAVIGATORE_<LUOGO>_LOG.MD.
 Uscita: 0 riordinato o gia' in ordine, 2 errore (file non toccato).
#>
param([switch]$Prova, [string]$File = '')
$ErrorActionPreference = 'Stop'
$Radice = Split-Path -Parent $PSScriptRoot
if (-not $File) { $File = Join-Path $Radice 'README_APPUNTI_PERSONALI.md' }
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\APPUNTI'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "APP_${Stamp}_LOG.txt"
$NavLog = & (Join-Path $Radice 'BAT\LUOGO_LOG.ps1') -Radice $Radice   # registro del luogo: LOG\NAVIGATORE_<LUOGO>_LOG.MD
$Utf8   = New-Object System.Text.UTF8Encoding($false)
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }
function Chiudi($rc, $esito) {
    Log "ESITO: $esito"
    Add-Content -Path $NavLog -Value ('{0} RIORDINA_APPUNTI esito={1} log={2}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $rc, $Log) -Encoding UTF8
    exit $rc
}
function Togli-Vuote($righe) {   # toglie le righe vuote in cima e in fondo a un blocco
    $a = [string[]]$righe; if ($null -eq $a) { $a = @() }
    while ($a.Count -gt 0 -and $a[0].Trim() -eq '') { $a = @($a | Select-Object -Skip 1) }
    while ($a.Count -gt 0 -and $a[-1].Trim() -eq '') { $a = @($a | Select-Object -First ($a.Count - 1)) }
    return ,$a
}

Log '=============== RIORDINA APPUNTI ==============='
Log "file: $File"
if ($Prova) { Log 'modo PROVA: il file non viene scritto' }
if (-not (Test-Path $File)) { Log 'ERRORE: file non trovato'; Chiudi 2 'ERRORE' }
$testo = [IO.File]::ReadAllText($File, $Utf8)
$a_capo = "`n"; if ($testo.Contains("`r`n")) { $a_capo = "`r`n" }
$righe = $testo -split "`r?`n"

# ---- confini della sezione IDEE
$inizio = -1
for ($i = 0; $i -lt $righe.Count; $i++) { if ($righe[$i] -match '^##\s+IDEE\s*$') { $inizio = $i; break } }
if ($inizio -lt 0) { Log 'ERRORE: titolo "## IDEE" non trovato'; Chiudi 2 'ERRORE' }
$fine = $righe.Count; $recinto = $false
for ($i = $inizio + 1; $i -lt $righe.Count; $i++) {
    if ($righe[$i] -match '^\s*```') { $recinto = -not $recinto; continue }
    if (-not $recinto -and $righe[$i] -match '^#\s') { $fine = $i; break }
}
Log ("sezione IDEE: righe {0}-{1}" -f ($inizio + 1), $fine)

# ---- lettura: introduzione, argomenti, idee
$intro = New-Object System.Collections.Generic.List[string]
$sciolte = New-Object System.Collections.Generic.List[object]   # idee prima del primo argomento
$argomenti = New-Object System.Collections.Generic.List[object]
$arg = $null; $idea = $null; $recinto = $false
for ($i = $inizio + 1; $i -lt $fine; $i++) {
    $r = $righe[$i]
    if ($r -match '^\s*```') { $recinto = -not $recinto }
    if (-not $recinto -and $r -match '^##\s+(.*)$' -and $r -notmatch '^###') {
        $nome = $Matches[1].Trim()
        $num = -1; if ($nome -match '^(\d+)\s*[-.]\s*') { $num = [int]$Matches[1]; $nome = $nome.Substring($Matches[0].Length) }
        $nome = ($nome -replace '\s*\(\d+\)\s*$', '').Trim()
        $arg = [pscustomobject]@{ Nome = $nome; Num = $num; Testa = (New-Object System.Collections.Generic.List[string]); Idee = (New-Object System.Collections.Generic.List[object]) }
        $argomenti.Add($arg); $idea = $null; continue
    }
    if (-not $recinto -and $r -match '^###\s+(.*)$') {
        $tit = $Matches[1].Trim(); $dest = -1
        if ($tit -match '^(\d+)\.(\d+)[_ ]\s*') { $dest = [int]$Matches[1]; $tit = $tit.Substring($Matches[0].Length) }
        $idea = [pscustomobject]@{ Titolo = $tit; Dest = $dest; Corpo = (New-Object System.Collections.Generic.List[string]) }
        if ($arg) { $arg.Idee.Add($idea) } else { $sciolte.Add($idea) }
        continue
    }
    if ($idea) { $idea.Corpo.Add($r) } elseif ($arg) { $arg.Testa.Add($r) } else { $intro.Add($r) }
}
if ($recinto) { Log 'ERRORE: un blocco ``` non e'' chiuso nella sezione IDEE'; Chiudi 2 'ERRORE' }

# ---- spostamenti: prefisso NN.xx_ che punta a un altro argomento
$perNum = @{}; foreach ($g in $argomenti) { if ($g.Num -ge 0 -and -not $perNum.ContainsKey($g.Num)) { $perNum[$g.Num] = $g } }
$spostate = 0
foreach ($g in $argomenti.ToArray()) {
    foreach ($d in $g.Idee.ToArray()) {
        if ($d.Dest -ge 0 -and $d.Dest -ne $g.Num -and $perNum.ContainsKey($d.Dest)) {
            [void]$g.Idee.Remove($d); $perNum[$d.Dest].Idee.Add($d); $spostate++
            Log ("spostata in '{0}': {1}" -f $perNum[$d.Dest].Nome, $d.Titolo)
        }
    }
}
if ($sciolte.Count -gt 0) {
    $ds = $argomenti | Where-Object { $_.Nome -eq 'DA SMISTARE' } | Select-Object -First 1
    if (-not $ds) { $ds = [pscustomobject]@{ Nome = 'DA SMISTARE'; Num = -1; Testa = (New-Object System.Collections.Generic.List[string]); Idee = (New-Object System.Collections.Generic.List[object]) }; $argomenti.Add($ds) }
    foreach ($d in $sciolte) { $ds.Idee.Add($d); Log "idea fuori argomento -> DA SMISTARE: $($d.Titolo)" }
}

# ---- scrittura della sezione
$nuova = New-Object System.Collections.Generic.List[string]
$nuova.Add($righe[$inizio]); $nuova.Add('')
$t = Togli-Vuote $intro; if ($t.Count -gt 0) { $nuova.AddRange([string[]]$t); $nuova.Add('') }
$n = 0
foreach ($g in $argomenti) {
    $n++
    $nuova.Add(('## {0:D2} - {1} ({2})' -f $n, $g.Nome, $g.Idee.Count)); $nuova.Add('')
    $t = Togli-Vuote $g.Testa; if ($t.Count -gt 0) { $nuova.AddRange([string[]]$t); $nuova.Add('') }
    $m = 0
    foreach ($d in $g.Idee) {
        $m++
        $nuova.Add(('### {0:D2}.{1:D2}_{2}' -f $n, $m, $d.Titolo))
        $t = Togli-Vuote $d.Corpo; if ($t.Count -gt 0) { $nuova.AddRange([string[]]$t) }
        $nuova.Add('')
    }
}
# dopo la sezione: se c'e' altro, una riga vuota resta come separatore
$dopo = @(); if ($fine -lt $righe.Count) { $dopo = $righe[$fine..($righe.Count - 1)] } else { while ($nuova.Count -gt 0 -and $nuova[-1] -eq '') { $nuova.RemoveAt($nuova.Count - 1) }; $nuova.Add('') }
$prima = @(); if ($inizio -gt 0) { $prima = $righe[0..($inizio - 1)] }

# ---- controllo: nessuna riga di testo persa o aggiunta (titoli e righe vuote esclusi)
function Contenuto($lista) { @($lista | Where-Object { $_.Trim() -ne '' -and $_ -notmatch '^#{2,3}\s' }) | Sort-Object }
$vecchio = Contenuto ($righe[($inizio + 1)..($fine - 1)])
$nuovoC  = Contenuto ($nuova | Select-Object -Skip 1)
if ((Compare-Object @($vecchio) @($nuovoC) -CaseSensitive -SyncWindow 100000) ) { Log 'ERRORE: il controllo del contenuto non torna (righe di testo diverse); file non toccato'; Chiudi 2 'ERRORE' }
$titoliPrima = @($righe[($inizio + 1)..($fine - 1)] | Where-Object { $_ -match '^###\s' }).Count
if ($titoliPrima -ne (@($argomenti | ForEach-Object { $_.Idee.Count }) | Measure-Object -Sum).Sum) { Log 'ERRORE: numero di idee diverso; file non toccato'; Chiudi 2 'ERRORE' }

$risultato = (@($prima) + @($nuova) + @($dopo)) -join $a_capo
Log ("argomenti: {0}, idee: {1}, spostate: {2}, da smistare: {3}" -f $argomenti.Count, $titoliPrima, $spostate, $sciolte.Count)
foreach ($g in $argomenti) { Log ('  {0} ({1})' -f $g.Nome, $g.Idee.Count) }
if ($risultato -eq $testo) { Log 'gia'' in ordine: nessuna modifica'; Chiudi 0 'OK' }
if ($Prova) {
    Add-Content -Path $Log -Value '----- risultato (PROVA) -----' -Encoding UTF8
    Add-Content -Path $Log -Value ($nuova -join $a_capo) -Encoding UTF8
    Log "risultato nel log: $Log"; Chiudi 0 'OK (PROVA)'
}
$bakDir = Join-Path $Radice 'SALVATAGGI\RADICE_Backup'
New-Item -ItemType Directory -Force -Path $bakDir | Out-Null
$bak = Join-Path $bakDir ("{0}_{1}.md" -f [IO.Path]::GetFileNameWithoutExtension($File), $Stamp)
Copy-Item -LiteralPath $File -Destination $bak
Log "copia di sicurezza: $bak"
[IO.File]::WriteAllText($File, $risultato, $Utf8)
Log 'file riordinato'
Chiudi 0 'OK'
