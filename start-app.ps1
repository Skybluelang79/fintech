# Fintech SmartCard - Run Script
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

$projectRoot = Split-Path -Parent $PSScriptRoot
$frontendDir = Join-Path $projectRoot "frontend"
$backendDir = Join-Path $projectRoot "backend"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Fintech SmartCard - Starting Application" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

if (-not (Test-Path (Join-Path $frontendDir "node_modules"))) {
    Write-Host "[1/3] Installing frontend dependencies..." -ForegroundColor Yellow
    Push-Location $frontendDir
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: npm install failed!" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
    Pop-Location
}

Write-Host "[2/3] Starting frontend server..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$frontendDir'; npm run dev"

Write-Host "[3/3] Starting backend server..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$backendDir'; php artisan serve --host=127.0.0.1 --port=8000"

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Servers starting..." -ForegroundColor Green
Write-Host "Frontend: http://localhost:5173" -ForegroundColor Cyan
Write-Host "Backend:  http://localhost:8000" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Green

Start-Sleep -Seconds 5
Start-Process "http://localhost:5173"

Read-Host "Press Enter to exit"
