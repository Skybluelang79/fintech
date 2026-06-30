# Fintech SmartCard - Run Script
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Fintech SmartCard - Starting Application" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Install frontend dependencies
Write-Host "[1/2] Installing frontend dependencies..." -ForegroundColor Yellow
Set-Location "C:\Users\HP\Desktop\fintech\frontend"
npm install

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: npm install failed!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Start frontend
Write-Host "[2/2] Starting frontend server..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location 'C:\Users\HP\Desktop\fintech\frontend'; npm run dev"

# Start backend in new window
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location 'C:\Users\HP\Desktop\fintech\backend'; php artisan serve"

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Servers starting..." -ForegroundColor Green
Write-Host "Frontend: http://localhost:5173" -ForegroundColor Cyan
Write-Host "Backend:  http://localhost:8000" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Green

# Open browser
Start-Sleep -Seconds 5
Start-Process "http://localhost:5173"

Read-Host "Press Enter to exit"
