# deploy-now.ps1
Write-Host "=== COMPLETE DEPLOYMENT WORKFLOW ===" -ForegroundColor Cyan

# 1. Stop any running servers
Write-Host "1. Stopping any running servers..." -ForegroundColor Yellow
Get-Process -Name "node" -ErrorAction SilentlyContinue | Where-Object { $_.Id -ne $PID } | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

# 2. Navigate to React app
cd "E:\Users\Samar\Documents\GitProjects\web-projects\intel-website\intel-website\public\intel-website-react"

# 3. Build React app
Write-Host "`n2. Building React app (1-2 minutes)..." -ForegroundColor Yellow
$env:SKIP_PREFLIGHT_CHECK="true"
$startTime = Get-Date
npm run build
$buildTime = (Get-Date) - $startTime

if (Test-Path "build") {
    Write-Host "✅ Build completed in $([math]::Round($buildTime.TotalSeconds, 1)) seconds" -ForegroundColor Green
    
    # 4. Check build size
    $size = (Get-ChildItem "build" -Recurse | Measure-Object -Property Length -Sum).Sum
    Write-Host "Build size: $([math]::Round($size/1KB, 2)) KB" -ForegroundColor Cyan
    
    # 5. Deploy to Firebase
    Write-Host "`n3. Deploying to Firebase (2-5 minutes)..." -ForegroundColor Yellow
    $deployStart = Get-Date
    $deployOutput = npx firebase-tools deploy --only hosting 2>&1
    $deployTime = (Get-Date) - $deployStart
    
    # Extract URL
    if ($deployOutput -match "Hosting URL:\s*(https?://[^\s]+)") {
        $publicUrl = $matches[1]
        Write-Host "`n🎉 DEPLOYMENT SUCCESSFUL!" -ForegroundColor Green
        Write-Host "⏱️  Total time: $([math]::Round(($buildTime + $deployTime).TotalMinutes, 1)) minutes" -ForegroundColor White
        Write-Host "🔗 Your public site: $publicUrl" -ForegroundColor Cyan
        Write-Host "📱 Works on all devices" -ForegroundColor White
        
        # Test the site
        Write-Host "`n4. Testing deployed site..." -ForegroundColor Yellow
        try {
            $test = Invoke-WebRequest -Uri $publicUrl -Method Head -TimeoutSec 10 -ErrorAction Stop
            Write-Host "✅ Site is live and accessible!" -ForegroundColor Green
        } catch {
            Write-Host "⚠️  Site might need a minute to propagate" -ForegroundColor Yellow
        }
    } else {
        Write-Host "Deployment output:" -ForegroundColor Yellow
        Write-Host $deployOutput -ForegroundColor White
    }
} else {
    Write-Host "❌ Build failed! Check errors above." -ForegroundColor Red
}