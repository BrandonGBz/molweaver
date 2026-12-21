param(
    [string]$HostName = $(if ($env:PYMOL_API_HOST) { $env:PYMOL_API_HOST } else { "127.0.0.1" }),
    [int]$Port = $(if ($env:PYMOL_API_PORT) { [int]$env:PYMOL_API_PORT } else { 8010 })
)

$ErrorActionPreference = "Stop"

$ApiDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Python = Join-Path $ApiDir ".venv\Scripts\python.exe"

if (!(Test-Path -LiteralPath $Python)) {
    py -3 -m venv (Join-Path $ApiDir ".venv")
    if ($LASTEXITCODE -ne 0) { throw "Could not create the API virtual environment." }
    & $Python -m pip install --upgrade pip
    if ($LASTEXITCODE -ne 0) { throw "Could not upgrade pip." }
    & $Python -m pip install -r (Join-Path $ApiDir "requirements.txt")
    if ($LASTEXITCODE -ne 0) { throw "Could not install the API dependencies." }
}

Set-Location $ApiDir
& $Python -m uvicorn app:app --host $HostName --port $Port
