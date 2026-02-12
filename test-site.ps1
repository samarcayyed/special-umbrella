# test-site.ps1 - Verify Intel Website
Write-Host "🔍 Testing Intel Website Deployment" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan

$siteUrl = "https://web-projects-486505.web.app"

Write-Host "Testing: $siteUrl" -ForegroundColor Yellow

try {
    # Test 1: Basic connectivity
    $response = Invoke-WebRequest -Uri $siteUrl -TimeoutSec 15
    Write-Host "✅ Connection successful! Status: $($response.StatusCode)" -ForegroundColor Green
    
    # Test 2: Check content
    if ($response.Content -match "Intel Corporation") {
        Write-Host "✅ Intel content found on page" -ForegroundColor Green
    } else {
        Write-Host "⚠️  Intel content not found" -ForegroundColor Yellow
    }
    
    # Test 3: Check response headers
    Write-Host "`n📊 Response Headers:" -ForegroundColor Cyan
    $response.Headers | ForEach-Object {
        Write-Host "  $_: $($response.Headers[$_])" -ForegroundColor White
    }
    
    # Open in browser
    Write-Host "`n🌐 Opening in browser..." -ForegroundColor Yellow
    Start-Process $siteUrl
    
} catch {
    Write-Host "❌ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    
    # Check alternative troubleshooting
    Write-Host "`n🔧 Troubleshooting steps:" -ForegroundColor Yellow
    Write-Host "1. Check GitHub Actions: https://github.com/anal87/intel-website/actions" -ForegroundColor White
    Write-Host "2. Check Firebase Console: https://console.firebase.google.com/project/web-projects-486505/overview" -ForegroundColor White
    Write-Host "3. Deploy manually: firebase deploy --only hosting" -ForegroundColor White
}
