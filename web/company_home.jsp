<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Recruitment & Internship Portal | CollegeConnect</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <style>
        body {
            background-color: #ffffff;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .navbar {
            padding: 5px 0;
            background: #ffffff !important;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .navbar-brand {
            color: #28a745 !important;
            font-size: 1.6rem;
            font-weight: 800;
        }

        .hero-section {
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)),
            url('https://images.unsplash.com/photo-1521737711867-e3b97375f902');
            background-size: cover;
            background-position: center;
            padding: 110px 0;
            color: white;
            text-align: center;
        }

        .search-container {
            max-width: 850px;
            margin: 0 auto;
            background: white;
            padding: 8px;
            border-radius: 8px;
            display: flex;
            box-shadow: 0 10px 30px rgba(0,0,0,0.4);
        }

        .search-input {
            border: none;
            padding: 15px 25px;
            flex-grow: 1;
            outline: none;
            font-size: 1.15rem;
            color: #333;
        }

        .search-btn {
            padding: 0 40px;
            font-weight: bold;
            background-color: #28a745;
            border: none;
            border-radius: 5px;
            color: #fff;
        }

        .portal-feature {
            background: #f8f9fa;
            padding: 60px 0;
        }

        .action-card {
            background: white;
            border: 1px solid #eee;
            padding: 40px;
            border-radius: 15px;
            transition: 0.4s;
            height: 100%;
        }

        .action-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }

        .icon-circle {
            width: 80px;
            height: 80px;
            background: #eafaf1;
            color: #28a745;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
        }

        /* ===== JOB CARD FIX (SIZE ISSUE SOLVED) ===== */
        .job-card {
            height: 100%;
            max-width: 100%;
            display: flex;
            flex-direction: column;
        }

        .job-card .btn {
            margin-top: auto;
        }
    </style>
</head>

<body>

<!-- ================= NAVBAR ================= -->
<nav class="navbar navbar-expand-lg navbar-light fixed-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">CollegeConnect</a>

        <div class="ml-auto d-flex align-items-center">
            <a href="login.jsp"
               class="btn btn-link text-dark font-weight-bold mr-3"
               style="text-decoration:none;">Login</a>

            <a href="signup.jsp"
               class="btn btn-success px-4 font-weight-bold"
               style="border-radius: 20px;">Join Portal</a>
        </div>
    </div>
</nav>

<!-- ================= HERO ================= -->
<div class="hero-section mt-5">
    <div class="container-fluid">
        <h1 class="display-4 font-weight-bold mb-3">
            Jobs, Internship & Talent Sourcing
        </h1>

        <p class="lead mb-5" style="opacity: 0.9;">
            The ultimate destination for Students to find careers and Companies to find talent.
        </p>

        <!-- SEARCH (SCROLL ONLY, NO LOGIN) -->
        <form class="search-container" action="#jobs" method="get">
            <input type="text" class="search-input"
                   placeholder="Search for Jobs, Internships, or Company names...">
            <button class="search-btn" type="submit">Find Now</button>
        </form>

        <div class="mt-4">
            <a href="#jobs" class="badge badge-pill badge-light p-2 px-3">Full-time Jobs</a>
            <a href="#jobs" class="badge badge-pill badge-light p-2 px-3">Part-Time Jobs</a>
            <a href="#jobs" class="badge badge-pill badge-light p-2 px-3">Internship</a>
            <a href="#jobs" class="badge badge-pill badge-light p-2 px-3">Work from Home</a>
        </div>
    </div>
</div>

<!-- ================= STUDENT / COMPANY ================= -->
<div class="portal-feature">
    <div class="container-fluid">
        <div class="row text-center">

            <div class="col-md-6 mb-4">
                <div class="action-card">
                    <div class="icon-circle">
                        <i class="fas fa-user-graduate fa-2x"></i>
                    </div>
                    <h3 class="font-weight-bold">For Students</h3>
                    <p class="text-muted">
                        Browse job openings and internships. Login only when applying.
                    </p>
                    <a href="#jobs" class="btn btn-outline-success btn-lg px-5">
                        Find a Job
                    </a>
                </div>
            </div>

            <div class="col-md-6 mb-4">
                <div class="action-card">
                    <div class="icon-circle">
                        <i class="fas fa-building fa-2x"></i>
                    </div>
                    <h3 class="font-weight-bold">For Companies</h3>
                    <p class="text-muted">
                        Post jobs and hire talent from colleges.
                    </p>
                    <a href="CompanyJobs" class="btn btn-success btn-lg px-5">
                        Post a Job
                    </a>
                </div>
            </div>

        </div>
    </div>
</div>

<!-- ================= JOB LIST ================= -->
<a id="jobs"></a>
<div class="container-fluid my-5">
    <h3 class="text-center mb-4">Top Hiring Companies</h3>

    <div class="row">
        <!-- old cards here -->
    </div>
</div>

       <!-- Engineering -->
<div class="col-md-12 mb-3">
    <div class="card p-3 job-card">
        <h5>TCS</h5>
        <p><b>Role:</b> Software Engineer</p>
        <p><b>Course:</b> B.Tech (CS / IT)</p>
        <p><b>Skills:</b> Java, SQL, Web Basics</p>
        <p><b>Location:</b> PAN India</p>
        <p><b>Package:</b> 3.5 – 4.5 LPA</p>

        <a href="StudentJobs?job=TCS Software Engineer"
           class="btn btn-sm btn-success">View Job</a>
    </div>
</div>

<!-- Management -->
<div class="col-md-12 mb-3">
    <div class="card p-3 job-card">
        <h5>Deloitte</h5>
        <p><b>Role:</b> Business Analyst</p>
        <p><b>Course:</b> MBA / BBA</p>
        <p><b>Skills:</b> Excel, Analysis, Communication</p>
        <p><b>Location:</b> Mumbai / Bangalore</p>
        <p><b>Package:</b> 6 – 8 LPA</p>

        <a href="StudentJobs?job=Deloitte Business Analyst"
           class="btn btn-sm btn-success">View Job</a>
    </div>
</div>

<!-- Medical -->
<div class="col-md-12 mb-3">
    <div class="card p-3 job-card">
        <h5>Apollo Hospitals</h5>
        <p><b>Role:</b> Medical Officer (Intern)</p>
        <p><b>Course:</b> MBBS / BDS</p>
        <p><b>Skills:</b> Patient Care, Clinical Knowledge</p>
        <p><b>Location:</b> Delhi</p>
        <p><b>Stipend:</b> ₹20,000 / month</p>

        <a href="StudentJobs?job=Apollo Medical Intern"
           class="btn btn-sm btn-success">View Job</a>
    </div>
</div>

<!-- Science -->
<div class="col-md-12 mb-3">
    <div class="card p-3 job-card">
        <h5>Biocon</h5>
        <p><b>Role:</b> Research Associate</p>
        <p><b>Course:</b> B.Sc / M.Sc (Biotech)</p>
        <p><b>Skills:</b> Lab Research, Documentation</p>
        <p><b>Location:</b> Bangalore</p>
        <p><b>Package:</b> 4 – 6 LPA</p>

        <a href="StudentJobs?job=Biocon Research Associate"
           class="btn btn-sm btn-success">View Job</a>
    </div>
</div>

<!-- Arts & Commerce -->
<div class="col-md-12 mb-3">
    <div class="card p-3 job-card">
        <h5>Hindustan Unilever (HUL)</h5>
        <p><b>Role:</b> Marketing Executive</p>
        <p><b>Course:</b> B.Com / BA / BBA</p>
        <p><b>Skills:</b> Marketing, Sales, Communication</p>
        <p><b>Location:</b> Kolkata</p>
        <p><b>Package:</b> 3 – 5 LPA</p>

        <a href="StudentJobs?job=HUL Marketing Executive"
           class="btn btn-sm btn-success">View Job</a>
    </div>
</div>
    </div>
</div>

<!-- ================= FOOTER ================= -->
<footer class="bg-dark text-white py-4">
    <div class="container text-center">
        <p class="mb-0 small text-secondary">
            © 2025 CollegeConnect Recruitment | Bridging Talent with Industry
        </p>
    </div>
</footer>

</body>
</html>
