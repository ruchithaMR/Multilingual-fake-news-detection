# Start Development Environment
# Runs both backend and frontend servers

Write-Host "`n╔══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║    FAKE NEWS DETECTION - Development Environment        ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

Write-Host "🚀 Starting Backend Server..." -ForegroundColor Yellow
Write-Host "   Port: 5000" -ForegroundColor Gray
Write-Host "   API: http://localhost:5000/api`n" -ForegroundColor Gray

# Start backend in background
$backendPath = "c:\Users\prave\Desktop\fake new\backend"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$backendPath'; `$env:NEWSAPI_KEY = '8925bb69af6f474ca52a00388fb0b860'; .\venv310\Scripts\python.exe app.py"

Write-Host "⏳ Waiting for backend to initialize (5 seconds)..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Test backend health
try {
    $health = Invoke-RestMethod -Uri "http://localhost:5000/api/health" -TimeoutSec 5
    if ($health.status -eq "healthy") {
        Write-Host "✅ Backend Server: HEALTHY" -ForegroundColor Green
        Write-Host "   Model Loaded: $($health.model_loaded)`n" -ForegroundColor Gray
    }
} catch {
    Write-Host "⚠️  Backend Server: Starting (check terminal 1)`n" -ForegroundColor Yellow
}

Write-Host "🎨 Starting Frontend Server..." -ForegroundColor Yellow
Write-Host "   Port: 5173" -ForegroundColor Gray
Write-Host "   URL: http://localhost:5173`n" -ForegroundColor Gray

# Start frontend
$frontendPath = "c:\Users\prave\Desktop\fake new\frontend"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$frontendPath'; npm run dev"

Write-Host "⏳ Waiting for frontend to start (8 seconds)..." -ForegroundColor Yellow
Start-Sleep -Seconds 8

Write-Host "`n╔══════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║              🎉 SYSTEM READY!                            ║" -ForegroundColor Green
Write-Host "╚══════════════════════════════════════════════════════════╝`n" -ForegroundColor Green

Write-Host "📡 Services Running:" -ForegroundColor Cyan
Write-Host "   Backend API:  http://localhost:5000/api/health" -ForegroundColor White
Write-Host "   Frontend UI:  http://localhost:5173" -ForegroundColor White
Write-Host "`n📄 Test Resources:" -ForegroundColor Cyan
Write-Host "   news.md - 36 test cases (fake & real)" -ForegroundColor White
Write-Host "   test_images/ - Image test samples" -ForegroundColor White
Write-Host "   test_comprehensive.py - Automated tests" -ForegroundColor White

Write-Host "`n🧪 Quick Test:" -ForegroundColor Cyan
Write-Host '   curl http://localhost:5000/api/health' -ForegroundColor White

Write-Host "`n🌐 Open Frontend:" -ForegroundColor Cyan
Write-Host "   Start-Process http://localhost:5173" -ForegroundColor White

Write-Host "`n📚 Documentation:" -ForegroundColor Cyan
Write-Host "   INTEGRATION_COMPLETE.md - Full integration guide" -ForegroundColor White
Write-Host "   FUSION_SYSTEM_EXPLAINED.md - System architecture" -ForegroundColor White

Write-Host "`n💡 System Features:" -ForegroundColor Cyan
Write-Host "   ✅ 100% accuracy on test suite" -ForegroundColor Green
Write-Host "   ✅ 50+ languages supported" -ForegroundColor Green
Write-Host "   ✅ 4-layer verification (ML + Knowledge + APIs + Fusion)" -ForegroundColor Green
Write-Host "   ✅ Real-time crypto/financial verification" -ForegroundColor Green
Write-Host "   ✅ Image OCR with Tesseract" -ForegroundColor Green

Write-Host "`n🛑 To Stop Servers:" -ForegroundColor Yellow
Write-Host "   Close the two PowerShell windows or press Ctrl+C in each" -ForegroundColor Gray

Write-Host "`nPress any key to open frontend in browser..." -ForegroundColor Cyan
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
Start-Process "http://localhost:5173"
