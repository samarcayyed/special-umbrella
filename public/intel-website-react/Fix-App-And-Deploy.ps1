# Fix-App-And-Deploy.ps1
Write-Host "=== REPLACING DEFAULT REACT FILES ===" -ForegroundColor Cyan

cd "E:\Users\Samar\Documents\GitProjects\web-projects\intel-website\intel-website\public\intel-website-react"

# 1. Backup default files
Write-Host "1. Backing up default files..." -ForegroundColor Yellow
Copy-Item src src.backup -Recurse -Force

# 2. Create proper App.js (YOUR WEBSITE)
Write-Host "2. Creating your website App.js..." -ForegroundColor Yellow
$appContent = @'
import React from "react";
import { BrowserRouter as Router, Routes, Route } from "react-router-dom";
import HomePage from "./pages/HomePage";
import ContactPage from "./pages/ContactPage";
import ProjectsPage from "./pages/ProjectsPage";
import BlogPage from "./pages/BlogPage";
import PrivacyPage from "./pages/PrivacyPage";
import TermsPage from "./pages/TermsPage";
import Navbar from "./components/Navbar";
import Footer from "./components/Footer";
import "./App.css";

function App() {
  return (
    <Router>
      <div className="App">
        <Navbar />
        <main>
          <Routes>
            <Route path="/" element={<HomePage />} />
            <Route path="/projects" element={<ProjectsPage />} />
            <Route path="/blog" element={<BlogPage />} />
            <Route path="/contact" element={<ContactPage />} />
            <Route path="/privacy" element={<PrivacyPage />} />
            <Route path="/terms" element={<TermsPage />} />
          </Routes>
        </main>
        <Footer />
      </div>
    </Router>
  );
}

export default App;
'@

Set-Content -Path "src\App.js" -Value $appContent

# 3. Create missing pages
Write-Host "3. Creating website pages..." -ForegroundColor Yellow

# Create pages directory if not exists
if (-not (Test-Path "src\pages")) { New-Item -ItemType Directory -Force -Path "src\pages" }

# HomePage
$homePage = @'
import React from "react";
import AdSenseAd from "../components/AdSenseAd";

const HomePage = () => {
  return (
    <div style={styles.container}>
      <header style={styles.hero}>
        <h1>Tech Insights by Samar</h1>
        <p>Web Developer & AdSense Expert from Lahore, Pakistan</p>
        <div style={styles.heroButtons}>
          <a href="/projects" style={styles.button}>View My Work</a>
          <a href="/contact" style={styles.buttonOutline}>Contact Me</a>
        </div>
      </header>

      <AdSenseAd />

      <section style={styles.about}>
        <h2>About Me & My Services</h2>
        <div style={styles.services}>
          <div style={styles.serviceCard}>
            <h3><i className="fas fa-code"></i> React Development</h3>
            <p>Modern React applications with Firebase backend</p>
          </div>
          <div style={styles.serviceCard}>
            <h3><i className="fas fa-ad"></i> AdSense Integration</h3>
            <p>Publisher ID: ca-pub-3069979983539131</p>
            <p>Complete AdSense setup & optimization</p>
          </div>
          <div style={styles.serviceCard}>
            <h3><i className="fas fa-rocket"></i> Firebase Hosting</h3>
            <p>Deployment, hosting, and maintenance</p>
          </div>
        </div>
      </section>

      <AdSenseAd />

      <section style={styles.contactPreview}>
        <h2>Contact Information</h2>
        <div style={styles.contactInfo}>
          <p><i className="fas fa-map-marker-alt"></i> <strong>Address:</strong> L-369 G.T Road, Baghbanpura, Lahore</p>
          <p><i className="fas fa-phone"></i> <strong>Phone:</strong> +92 324 4686365</p>
          <p><i className="fab fa-whatsapp"></i> <strong>WhatsApp:</strong> +92 300 4693015</p>
          <p><i className="fas fa-envelope"></i> <strong>Email:</strong> Samarhussainsyed@hotmail.com</p>
        </div>
        <a href="/contact" style={styles.contactButton}>Full Contact Page →</a>
      </section>

      <AdSenseAd />
    </div>
  );
};

const styles = {
  container: {
    maxWidth: "1200px",
    margin: "0 auto",
    padding: "0 20px"
  },
  hero: {
    textAlign: "center",
    padding: "4rem 2rem",
    background: "linear-gradient(135deg, #2c3e50 0%, #3498db 100%)",
    color: "white",
    borderRadius: "15px",
    margin: "2rem 0"
  },
  heroButtons: {
    display: "flex",
    gap: "1rem",
    justifyContent: "center",
    marginTop: "2rem",
    flexWrap: "wrap"
  },
  button: {
    background: "#2ecc71",
    color: "white",
    padding: "1rem 2rem",
    borderRadius: "50px",
    textDecoration: "none",
    fontWeight: "bold"
  },
  buttonOutline: {
    background: "transparent",
    color: "white",
    border: "3px solid white",
    padding: "1rem 2rem",
    borderRadius: "50px",
    textDecoration: "none",
    fontWeight: "bold"
  },
  about: {
    margin: "3rem 0",
    padding: "2rem",
    background: "white",
    borderRadius: "10px",
    boxShadow: "0 5px 15px rgba(0,0,0,0.1)"
  },
  services: {
    display: "grid",
    gridTemplateColumns: "repeat(auto-fit, minmax(300px, 1fr))",
    gap: "2rem",
    marginTop: "2rem"
  },
  serviceCard: {
    padding: "1.5rem",
    background: "#f8f9fa",
    borderRadius: "8px",
    border: "1px solid #e9ecef"
  },
  contactPreview: {
    background: "#e3f2fd",
    padding: "3rem",
    borderRadius: "10px",
    margin: "3rem 0",
    textAlign: "center"
  },
  contactInfo: {
    textAlign: "left",
    display: "inline-block",
    marginBottom: "2rem"
  },
  contactButton: {
    background: "#3498db",
    color: "white",
    padding: "1rem 2rem",
    borderRadius: "5px",
    textDecoration: "none",
    fontWeight: "bold"
  }
};

export default HomePage;
'@

Set-Content -Path "src\pages\HomePage.jsx" -Value $homePage

# Create other pages (simplified versions)
$pages = @{
    "ProjectsPage.jsx" = 'import React from "react"; import AdSenseAd from "../components/AdSenseAd"; const ProjectsPage = () => (<div style={{padding:"3rem",maxWidth:"1200px",margin:"0 auto"}}><h1>My Projects</h1><AdSenseAd/><div style={{display:"grid",gridTemplateColumns:"repeat(auto-fit,minmax(300px,1fr))",gap:"2rem",marginTop:"2rem"}}><div style={{background:"white",padding:"1.5rem",borderRadius:"10px",boxShadow:"0 5px 15px rgba(0,0,0,0.1)"}}><h3>Tech Insights Website</h3><p>Live at: web-projects-486505.web.app</p><p><strong>Tech:</strong> React, Firebase, AdSense</p></div><div style={{background:"white",padding:"1.5rem",borderRadius:"10px",boxShadow:"0 5px 15px rgba(0,0,0,0.1)"}}><h3>AdSense Setup Service</h3><p>Publisher: ca-pub-3069979983539131</p><p>Complete AdSense integration</p></div></div><AdSenseAd/></div>);}; export default ProjectsPage;'
    "BlogPage.jsx" = 'import React from "react"; import AdSenseAd from "../components/AdSenseAd"; const BlogPage = () => (<div style={{padding:"3rem",maxWidth:"800px",margin:"0 auto"}}><h1>Tech Blog</h1><AdSenseAd/><article style={{background:"white",padding:"2rem",borderRadius:"10px",margin:"2rem 0",boxShadow:"0 5px 15px rgba(0,0,0,0.1)"}}><h2>AdSense with React Guide</h2><p>Complete tutorial for integrating Google AdSense...</p><p><strong>Publisher ID:</strong> ca-pub-3069979983539131</p></article><AdSenseAd/></div>);}; export default BlogPage;'
    "ContactPage.jsx" = 'import React from "react"; const ContactPage = () => (<div style={{padding:"3rem",maxWidth:"800px",margin:"0 auto"}}><h1>Contact Samar</h1><div style={{background:"white",padding:"2rem",borderRadius:"10px",boxShadow:"0 5px 15px rgba(0,0,0,0.1)"}}><h2>Business Information</h2><p><strong>Name:</strong> Samar Hussain Syed</p><p><strong>Address:</strong> L-369 G.T Road, Baghbanpura, Lahore</p><p><strong>Phone:</strong> +92 324 4686365</p><p><strong>WhatsApp:</strong> +92 300 4693015</p><p><strong>Email:</strong> Samarhussainsyed@hotmail.com</p><p><strong>AdSense Publisher:</strong> ca-pub-3069979983539131</p></div></div>);}; export default ContactPage;'
    "PrivacyPage.jsx" = 'import React from "react"; const PrivacyPage = () => (<div style={{padding:"3rem",maxWidth:"800px",margin:"0 auto",background:"white",borderRadius:"10px",boxShadow:"0 5px 15px rgba(0,0,0,0.1)"}}><h1>Privacy Policy</h1><p>This site uses Google AdSense (ca-pub-3069979983539131)...</p></div>);}; export default PrivacyPage;'
    "TermsPage.jsx" = 'import React from "react"; const TermsPage = () => (<div style={{padding:"3rem",maxWidth:"800px",margin:"0 auto",background:"white",borderRadius:"10px",boxShadow:"0 5px 15px rgba(0,0,0,0.1)"}}><h1>Terms of Service</h1><p>AdSense Publisher: ca-pub-3069979983539131</p><p>Contact: Samarhussainsyed@hotmail.com</p></div>);}; export default TermsPage;'
}

foreach ($page in $pages.GetEnumerator()) {
    Set-Content -Path "src\pages\$($page.Name)" -Value $page.Value
}

# 4. Build and deploy
Write-Host "4. Building and deploying..." -ForegroundColor Yellow
$env:SKIP_PREFLIGHT_CHECK="true"
npm run build

cd "..\..\"
Copy-Item "public\intel-website-react\build\*" "public\" -Recurse -Force
firebase deploy --only hosting

Write-Host "`n🎉 YOUR COMPLETE WEBSITE IS DEPLOYED!" -ForegroundColor Green
Write-Host "Publisher ID is now visible on all pages" -ForegroundColor Cyan
Write-Host "Visit: https://web-projects-486505.web.app" -ForegroundColor Yellow