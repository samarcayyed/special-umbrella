# deploy.ps1 - Intel Website Deployment Script
Write-Host "🚀 Intel Website Deployment" -ForegroundColor Cyan
Write-Host "===========================" -ForegroundColor Cyan

# Set variables
$SiteURL = "https://web-projects-486505.web.app"
$ActionsURL = "https://github.com/anal87/intel-website/actions"

# 1. Update timestamp in HTML
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$html = Get-Content "public\index.html" -Raw
$html = $html -replace 'id="timestamp">.*?</span>', "id=`"timestamp`">$timestamp</span>"
$html | Out-File "public\index.html" -Encoding UTF8
Write-Host "✅ Updated timestamp: $timestamp" -ForegroundColor Green

# 2. Add to git
git add .
git commit -m "deploy: Update site - $timestamp"

# 3. Push to trigger GitHub Actions
Write-Host "`n📤 Pushing to GitHub..." -ForegroundColor Yellow
git push

# 4. Show status
Write-Host "`n✅ Deployment triggered!" -ForegroundColor Green
Write-Host "🔗 GitHub Actions: $ActionsURL" -ForegroundColor Cyan
Write-Host "🌐 Live Site: $SiteURL" -ForegroundColor Cyan
Write-Host "`n⏳ The deployment will complete in 1-2 minutes." -ForegroundColor Yellow
