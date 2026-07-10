# PowerShell Start Script for TeamPulse
# Run this from the weekly-report-app folder

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  TeamPulse - Starting Development Servers" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Start Backend in new window
Write-Host "Starting backend (port 5000)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\backend'; npm run dev" -WindowStyle Normal

Start-Sleep -Seconds 2

# Start Frontend in new window  
Write-Host "Starting frontend (port 5173)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\frontend'; npm run dev" -WindowStyle Normal

Start-Sleep -Seconds 3

Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  Both servers launched!" -ForegroundColor Green
Write-Host ""
Write-Host "  Frontend -> http://localhost:5173" -ForegroundColor White
Write-Host "  Backend  -> http://localhost:5000" -ForegroundColor White
Write-Host "  API Health -> http://localhost:5000/api/health" -ForegroundColor White
Write-Host ""
Write-Host "  Demo Login:" -ForegroundColor Cyan
Write-Host "    Manager: manager@demo.com / password123" -ForegroundColor White
Write-Host "    Member:  alex@demo.com    / password123" -ForegroundColor White
Write-Host "============================================" -ForegroundColor Green
Write-Host ""
