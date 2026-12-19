<#
 GITHUB_PIANO.ps1 - piano dei repository GitHub separati (RUST_<NN>_<CODICE>) e controllo dei prerequisiti. SOLA LETTURA.
 Uso:  powershell -NoProfile -ExecutionPolicy Bypass -File BAT\GITHUB_PIANO.ps1
 Non crea repository, non fa commit, non fa push: mostra soltanto che cosa servirebbe e che cosa manca.
 Nome: RUST_<livello>_<codice> dal catalogo (03_CODICI\CODICI.csv), solo per i macro (RUST_04_CASA, RUST_05_COND).
 Decisione D3 rivista dall'utente il 2026-12-16: una repository per ogni macro, con dentro i suoi micro, piu' RUST_PROJECT per la radice
 e i servizi (97_REGOLE\REGOLE.md, regola 2.1 Git). Un micro con un suo .git (vecchia regola) va unito: GIT_REPOSITORY.ps1 -Azione Unisci.
 Log: LOG\GITHUB\GHB_<data_ora>_LOG.txt e una riga in LOG\NAVIGATORE_<LUOGO>_LOG.MD. Uscita: 0 pronto, 1 mancano prerequisiti, 2 errore.
#>
$ErrorActionPreference = 'Stop'
$Radice = Split-Path -Parent $PSScriptRoot
$Stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$LogDir = Join-Path $Radice 'LOG\GITHUB'
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$Log    = Join-Path $LogDir "GHB_${Stamp}_LOG.txt"
$NavLog = & (Join-Path $Radice 'BAT\LUOGO_LOG.ps1') -Radice $Radice   # registro del luogo: LOG\NAVIGATORE_<LUOGO>_LOG.MD
function Log($m) { $l = '[{0}] {1}' -f (Get-Date -Format 'HH:mm:ss'), $m; Write-Host $l; Add-Content -Path $Log -Value $l -Encoding UTF8 }
function Chiudi($rc, $esito) {
    Log "ESITO: $esito"
    Add-Content -Path $NavLog -Value ('{0} GITHUB_PIANO esito={1} log={2}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $rc, $Log) -Encoding UTF8
    exit $rc
}
Log '=============== GITHUB PIANO (sola lettura) ==============='
try {
    $csv = Join-Path $Radice '03_CODICI\CODICI.csv'
    $righe = @(Import-Csv -Path $csv -Delimiter ';' -Encoding UTF8)
    $mancano = 0

    Log 'passo 1: prerequisiti'
    $git = Get-Command git -ErrorAction SilentlyContinue
    if ($git) { Log "OK     git: $((& git --version))" } else { Log 'MANCA  git non trovato'; $mancano++ }
    $gh = Get-Command gh -ErrorAction SilentlyContinue
    if ($gh) { Log "OK     gh (GitHub CLI): $((& gh --version | Select-Object -First 1))" } else { Log 'MANCA  gh (GitHub CLI) non installato: serve per creare le repository da riga di comando (oppure si creano a mano su github.com)'; $mancano++ }
    Push-Location $Radice
    $ErrorActionPreference = 'Continue'   # git scrive su stderr quando non ci sono commit: non e' un errore dello script
    $remoti = @(& git remote 2>$null)
    if ($remoti.Count -gt 0) { Log "OK     remote: $($remoti -join ', ')" } else { Log 'MANCA  nessun remote: RUST_PROJECT (la radice) non e'' ancora collegata a GitHub'; $mancano++ }
    $commit = (& cmd /c 'git rev-list --count HEAD 2>nul')
    if ($LASTEXITCODE -eq 0 -and [int]$commit -gt 0) { Log "OK     commit nella repository: $commit" } else { Log 'MANCA  nessun commit: git subtree split lavora sui commit'; $mancano++ }
    Pop-Location
    $ErrorActionPreference = 'Stop'

    Log 'passo 2: repository previste (RUST_PROJECT per la radice e una per ogni macro del catalogo, micro dentro)'
    Log ('{0,-16} {1,-7} {2,-13} {3,-9} {4,-9} {5}' -f 'REPOSITORY', 'TIPO', 'STATO', 'CARTELLA', 'GIT', 'CARTELLA / MICRO DENTRO')
    $ora = @(Get-ChildItem -LiteralPath $Radice -Directory | Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName '.git') })
    $propri = @($righe | Where-Object { $_.Profondita -eq '1' } | ForEach-Object { Split-Path $_.Cartella -Leaf })
    $gitRadice = if (Test-Path -LiteralPath (Join-Path $Radice '.git')) { 'si' } else { 'no' }
    Log ('{0,-16} {1,-7} {2,-13} {3,-9} {4,-9} {5}' -f 'RUST_PROJECT', 'radice', '-', 'presente', $gitRadice, ('. | ignora: ' + ($propri -join ', ')))
    $n = 1; $conGit = 0
    $macro = @($righe | Where-Object { [string]::IsNullOrEmpty($_.IdPadre) })
    foreach ($r in $macro) {
        $nome = 'RUST_{0}_{1}' -f $r.Livello, $r.Codice
        $dir = Join-Path $Radice $r.Cartella
        $esiste = if (Test-Path -LiteralPath $dir -PathType Container) { 'presente' } else { 'da creare' }
        $g = if (Test-Path -LiteralPath (Join-Path $dir '.git')) { 'si' } else { 'no' }
        if ($g -eq 'si') { $conGit++ }
        $dentro = @($righe | Where-Object { $_.Cartella -like ($r.Cartella + '\*') } | ForEach-Object { $_.Codice })
        $mic = if ($dentro.Count -gt 0) { ' | micro: ' + ($dentro -join ', ') } else { '' }
        Log ('{0,-16} {1,-7} {2,-13} {3,-9} {4,-9} {5}' -f $nome, 'macro', $r.Stato, $esiste, $g, ($r.Cartella + $mic))
        $n++
    }
    # un micro con un suo .git e' della vecchia regola: va unito al macro
    foreach ($r in @($righe | Where-Object { -not [string]::IsNullOrEmpty($_.IdPadre) })) {
        if (Test-Path -LiteralPath (Join-Path (Join-Path $Radice $r.Cartella) '.git')) { Log "DA UNIRE  $($r.Cartella) ha ancora un suo .git: menu H, voce U (Unisci)"; $mancano++ }
    }
    Log "repository previste: $n (RUST_PROJECT + $($macro.Count) macro del catalogo, piu' i servizi); con una repository locale (.git) gia' creata: $conGit piu' la radice ($gitRadice)"
    Log 'nota: le repository NON sono state create: ne' + ' locali (git init per cartella) ne'' su GitHub. Si creano su richiesta; il push solo con SI.'
    Log 'nota: il codice compila solo con l''albero completo (dipendenze per percorso, Cargo.lock unico in RUST_PROJECT): una repository di macro da sola serve a consultare e a salvare.'
    if ($mancano -gt 0) { Chiudi 1 "PRONTO NO: mancano $mancano prerequisiti" }
    Chiudi 0 'OK: prerequisiti presenti'
} catch {
    Log ('ERRORE: ' + $_.Exception.Message)
    Chiudi 2 'ERRORE'
}
