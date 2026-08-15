@echo off
echo ========================================
echo   Fintech SmartCard - Starting App
echo ========================================

set ROOT=%~dp0..

echo.
echo [1/3] Installing frontend dependencies...
cd /d "%ROOT%\frontend"
npm install

if %ERRORLEVEL% NEQ 0 (
    echo ERROR: npm install failed
    pause
    exit /b 1
)

echo.
echo [2/3] Starting frontend server...
start "Fintech Frontend" cmd /k "cd /d %ROOT%\frontend && npm run dev"

echo.
echo [3/3] Starting backend server...
start "Fintech Backend" cmd /k "cd /d %ROOT%\backend && php artisan serve --host=127.0.0.1 --port=8000"

echo.
echo ========================================
echo   DONE! Opening browser...
echo ========================================
timeout /t 5 /nobreak >nul
start http://localhost:5173

pause
