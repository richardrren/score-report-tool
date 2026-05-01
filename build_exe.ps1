param(
    [switch]$OneFile
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path ".venv")) {
    python -m venv .venv
}

.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\python.exe -m pip install -r requirements.txt

$mode = @()
if ($OneFile) {
    $mode += "--onefile"
}

.\.venv\Scripts\pyinstaller.exe `
    --noconfirm `
    --windowed `
    --name "ScoreReportTool" `
    @mode `
    main.py
