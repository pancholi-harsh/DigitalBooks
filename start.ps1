# DigitalBooks - Start Application

Set-Location $PSScriptRoot

if (-not (Test-Path ".venv\Scripts\python.exe")) {
    Write-Host "Run setup.ps1 first." -ForegroundColor Red
    exit 1
}

Write-Host "Starting DigitalBooks..." -ForegroundColor Cyan
Write-Host "Website: http://localhost:8000"
Write-Host "Press Ctrl+C to stop the server."

& ".\.venv\Scripts\python.exe" -m http.server 8000 --bind 127.0.0.1
