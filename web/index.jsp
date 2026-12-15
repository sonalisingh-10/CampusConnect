<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>CollegeConnect | Smart Placement Platform</title>

<style>
:root{
  --primary:#6366f1;
  --secondary:#22c55e;
  --bg:#020617;
  --glass:rgba(255,255,255,0.12);
  --border:rgba(255,255,255,0.25);
}

*{
  margin:0;
  padding:0;
  box-sizing:border-box;
  font-family:'Segoe UI',Arial,sans-serif;
}

body{
  min-height:auto;
  background:
    linear-gradient(rgba(2,6,23,0.85), rgba(2,6,23,0.85)),
    url('images/college.png');
  background-size:cover;
  background-position:center;
  background-repeat:no-repeat;
  color:white;
}

/* ================= NAVBAR ================= */
nav{
  position:sticky;
  top:0;
  z-index:100;
  background:rgba(2,6,23,0.9);
  border-bottom:1px solid var(--border);
}

.navbar{
  max-width:1200px;
  margin:auto;
  padding:16px 30px;
  display:flex;
  justify-content:space-between;
  align-items:center;
}

.logo{
  font-size:24px;
  font-weight:800;
}

.logo span{ color:#818cf8; }

.menu a{
  margin-left:25px;
  color:#e5e7eb;
  text-decoration:none;
}

.menu a:hover{ color:white; }

/* ================= HERO ================= */
.hero{
  max-width:1200px;
  margin:auto;
  padding:70px 30px 60px;
  display:grid;
  grid-template-columns:1fr 1fr;
  gap:50px;
  align-items:center;
}

.hero h1{
  font-size:64px;
  font-weight:900;
  margin-bottom:20px;
}

.hero h1 span{
  background:linear-gradient(90deg,#818cf8,#22c55e);
  -webkit-background-clip:text;
  -webkit-text-fill-color:transparent;
}

.hero p{
  font-size:20px;
  color:#d1d5db;
  line-height:1.6;
  margin-bottom:35px;
}

.actions{
  display:flex;
  gap:18px;
  flex-wrap:wrap;
}

.btn{
  padding:14px 30px;
  border-radius:14px;
  border:none;
  font-size:16px;
  font-weight:600;
  cursor:pointer;
}

.primary{
  background:#6366f1;
  color:white;
}

.secondary{
  background:#22c55e;
  color:white;
}

/* ================= INFO CARD ================= */
.info-card{
  background:var(--glass);
  border:1px solid var(--border);
  padding:30px;
  border-radius:18px;
}

.info-card h3{
  margin-bottom:10px;
}

/* ================= FEATURES ================= */
.features{
  max-width:1200px;
  margin:30px auto;
  padding:0 30px 80px;
  display:grid;
  grid-template-columns:repeat(3,1fr);
  gap:25px;
}

.card{
  background : var(--glass);
  border:1px solid var(--border);
  border-radius:18px;
  padding:30px;
}

/* ================= FOOTER ================= */
footer{
  text-align:center;
  padding:35px;
  color:#cbd5f5;
  font-size:14px;
}

/* ================= RESPONSIVE ================= */
@media(max-width:900px){
  .hero{
    grid-template-columns:1fr;
    text-align:center;
  }

  .hero h1{ font-size:46px; }

  .actions{ justify-content:center; }

  .features{
    grid-template-columns:1fr;
  }
}
</style>
</head>

<body>

<nav>
  <div class="navbar">
    <div class="logo">College<span>Connect</span></div>
    <div class="menu">
      <a href="#">Home</a>
      <a href="#features">Features</a>
      <a href="college_home.jsp">College</a>
      <a href="company_home.jsp">Recruiter</a>
    </div>
  </div>
</nav>

<section class="hero">
  <div>
    <h1>College<span>Connect</span></h1>
    <p>
      A modern, unified platform connecting colleges,
      recruiters and students through a transparent
      placement system.
    </p>

    <div class="actions">
      <a href="college_home.jsp"><button class="btn primary">College Portal</button></a>
      <a href="company_home.jsp"><button class="btn secondary">Recruiter Portal</button></a>
    </div>
  </div>

  <div class="info-card">
    <h3>100% Digital</h3>
    <p>End-to-end placement workflow automation.</p>
  </div>
</section>

<section id="features" class="features">
  <div class="card">
    <h3>Centralized Platform</h3>
    <p>All placement activities managed in one system.</p>
  </div>

  <div class="card">
    <h3>Live Job Tracking</h3>
    <p>Track applications and hiring status in real time.</p>
  </div>

  <div class="card">
    <h3>Secure Access</h3>
    <p>Role-based login for colleges and recruiters.</p>
  </div>
</section>

<footer>
  © 2025 CollegeConnect | Smart Placement Management System
</footer>

</body>
</html>
