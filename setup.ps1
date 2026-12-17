# DigitalBooks - Windows Environment Setup

$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

Write-Host "Setting up DigitalBooks..." -ForegroundColor Cyan

# Check Python
if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    throw "Python is missing. Install Python before continuing."
}

python --version

# Check Poppler
if (
    -not (Get-Command pdftoppm -ErrorAction SilentlyContinue) -or
    -not (Get-Command pdfinfo -ErrorAction SilentlyContinue)
) {
    Write-Host "Poppler is missing from PATH." -ForegroundColor Yellow
    Write-Host "Install Poppler using:"
    Write-Host "winget install --id oschwartz10612.Poppler -e"
    Write-Host "Restart VS Code and run this script again."
    exit 1
}

# Create virtual environment
if (-not (Test-Path ".venv\Scripts\python.exe")) {
    python -m venv .venv

    if ($LASTEXITCODE -ne 0) {
        throw "Virtual environment creation failed."
    }
}

# Install Python dependencies
& ".\.venv\Scripts\python.exe" -m pip install -r requirements.txt

if ($LASTEXITCODE -ne 0) {
    throw "Dependency installation failed."
}

# Verify Poppler
pdftoppm -v
pdfinfo -v

Write-Host ""
Write-Host "Setup completed successfully!" -ForegroundColor Green
Write-Host "Start the website using:"
Write-Host ".\.venv\Scripts\python.exe -m http.server 8000"
Write-Host "Open http://localhost:8000"
