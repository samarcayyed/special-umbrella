# Fix-Text-Visibility.ps1
Write-Host "=== FIXING TEXT VISIBILITY ===" -ForegroundColor Cyan

# Navigate correctly
cd "E:\Users\Samar\Documents\GitProjects\web-projects\intel-website\intel-website\public\intel-website-react"

# 1. Fix App.css
if (Test-Path "src\App.css") {
    $css = Get-Content "src\App.css" -Raw
    if ($css -notmatch "background-color.*!important") {
        $css = $css -replace 'body \{', 'body {
  background-color: #f5f7fa !important;
  color: #333 !important;'
        Set-Content -Path "src\App.css" -Value $css
        Write-Host "✅ Fixed App.css" -ForegroundColor Green
    }
} else {
    # Create App.css if missing
    @'
/* Fix white text issue */
body {
  margin: 0;
  padding: 0;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background-color: #f5f7fa !important;
  color: #333 !important;
  min-height: 100vh;
}

.App {
  min-height: 100vh;
}

* {
  box-sizing: border-box;
}
'@ | Set-Content "src\App.css"
    Write-Host "✅ Created App.css" -ForegroundColor Green
}

# 2. Fix index.html
if (Test-Path "public\index.html") {
    $html = Get-Content "public\index.html" -Raw
    if ($html -notmatch 'body style="background') {
        $html = $html -replace '<body>', '<body style="background-color: #f5f7fa; color: #333;">'
        Set-Content -Path "public\index.html" -Value $html
        Write-Host "✅ Fixed index.html" -ForegroundColor Green
    }
}

# 3. Check if HomePage.jsx exists in correct location
if (Test-Path "src\pages\HomePage.jsx") {
    Write-Host "✅ HomePage.jsx exists" -ForegroundColor Green
} elseif (Test-Path "src\pages") {
    # Create basic HomePage
    @'
import React from "react";

const HomePage = () => {
  return (
    <div style={{
      maxWidth: "1200px",
      margin: "0 auto",
      padding: "20px",
      color: "#333",
      background: "white",
      minHeight: "80vh",
      borderRadius: "10px",
      boxShadow: "0 5px 15px rgba(0,0,0,0.1)"
    }}>
      <h1 style={{ color: "#2c3e50" }}>Tech Insights by Samar</h1>
      <p style={{ color: "#555" }}>Welcome to my website! Text is now visible.</p>
      
      <div style={{ marginTop: "2rem" }}>
        <h2 style={{ color: "#2c3e50" }}>Contact Information</h2>
        <ul style={{ color: "#555" }}>
          <li><strong>Name:</strong> Samar Hussain Syed</li>
          <li><strong>Address:</strong> L-369 G.T Road, Baghbanpura, Lahore</li>
          <li><strong>Phone:</strong> +92 324 4686365</li>
          <li><strong>WhatsApp:</strong> +92 300 4693015</li>
          <li><strong>Email:</strong> Samarhussainsyed@hotmail.com</li>
          <li><strong>AdSense:</strong> ca-pub-3069979983539131</li>
        </ul>
      </div>
    </div>
  );
};

export default HomePage;
'@ | Set-Content "src\pages\HomePage.jsx"
    Write-Host "✅ Created HomePage.jsx" -ForegroundColor Green
}

# 4. Build
Write-Host "Building React app..." -ForegroundColor Yellow
$env:SKIP_PREFLIGHT_CHECK="true"
npm run build

# 5. Deploy
Write-Host "Deploying to Firebase..." -ForegroundColor Yellow
cd "..\..\"
Copy-Item "public\intel-website-react\build\*" "public\" -Recurse -Force
firebase deploy --only hosting

Write-Host "`n✅ TEXT VISIBILITY FIXED AND DEPLOYED!" -ForegroundColor Green
Write-Host "Visit: https://web-projects-486505.web.app" -ForegroundColor Cyan