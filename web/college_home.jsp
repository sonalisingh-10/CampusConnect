<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>College Directory | COLLEGE CONNECT</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <style>
        body { background-color: #ffffff; }

        .navbar {
            padding: 15px 0;
            background: #ffffff !important;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .navbar-brand {
            color: #2c3e50 !important;
            font-size: 1.6rem;
            font-weight: 800;
        }

        .hero-section {
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)),
            url('https://images.unsplash.com/photo-1562774053-701939374585?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            padding: 120px 0;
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
        }

        .search-btn {
            padding: 0 45px;
            font-weight: bold;
            background-color: #ffc107;
            border: none;
            border-radius: 5px;
        }

        .goal-card {
            border: 1px solid #f0f0f0;
            padding: 35px 20px;
            border-radius: 12px;
            transition: 0.4s;
            cursor: pointer;
            background: #fff;
        }
        .goal-card:hover {
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
            transform: translateY(-8px);
            border-color: #007bff;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">COLLEGE CONNECT</a>
        <div class="ml-auto d-flex align-items-center">
            <!-- ONLY FIX: role specific -->
            <a href="login.jsp" class="btn btn-link text-dark font-weight-bold mr-3">Log In</a>
            <a href="signup.jsp" class="btn btn-primary px-4 font-weight-bold" style="border-radius:20px;">
                Sign Up for Free
            </a>
        </div>
    </div>
</nav>

<!-- HERO -->
<div class="hero-section">
    <div class="container">
        <h1 class="display-4 font-weight-bold mb-3">Find Your Ideal College</h1>
        <p class="lead mb-5">Explore detailed information on 25,000+ Colleges, Courses and Exams</p>

        <!-- ONLY FIX: form added -->
        <form class="search-container" action="#" method="get">
            <input type="text" name="query" class="search-input"
                   placeholder="Search for colleges, universities, or courses...">
            <button class="search-btn" type="submit">Search</button>
        </form>

        <div class="mt-4">
            <span class="badge badge-pill badge-light p-2 px-3">Trending: B.Tech 2025</span>
            <span class="badge badge-pill badge-light p-2 px-3">MBA Admissions</span>
            <span class="badge badge-pill badge-light p-2 px-3">Medical Entrance</span>
        </div>
    </div>
</div>

<!-- ===== SELECT GOAL ===== -->
<div class="container-fluid my-5 pt-4 text-center">
    <h3 class="font-weight-bold mb-5">Select Your Educational Goal</h3>
    <div class="row justify-content-center px-md-5">
        
<a href="engineering.jsp">...</a>
<a href="science.jsp">...</a>
<a href="commerce.jsp">...</a>
<a href="arts.jsp">...</a>

       <div class="col-md-2 col-sm-4 col-6 mb-4">
    <a href="engineering.jsp" style="text-decoration:none; color:inherit;">
        <div class="goal-card h-100 py-3">
            <h6 class="font-weight-bold">Engineering</h6>
            <p class="small text-muted">B.Tech, M.Tech, IITs</p>
        </div>
    </a>
</div>

        <div class="col-md-2 col-sm-4 col-6 mb-4">
    <a href="management.jsp" style="text-decoration:none; color:inherit;">
        <div class="goal-card h-100 py-3">
            <h6 class="font-weight-bold">Management</h6>
            <p class="small text-muted">MBA, PGDM, IIMs</p>
        </div>
    </a>
</div>
        <div class="col-md-2 col-sm-4 col-6 mb-4">
    <a href="medical.jsp" style="text-decoration:none; color:inherit;">
        <div class="goal-card h-100 py-3">
            <h6 class="font-weight-bold">Medical</h6>
            <p class="small text-muted">MBBS, BDS, NEET</p>
        </div>
    </a>
</div>
<div class="col-md-2 col-sm-4 col-6 mb-4">
    <a href="science.jsp" style="text-decoration:none; color:inherit;">
        <div class="goal-card h-100 py-3 text-center">
            <h6 class="font-weight-bold">Science</h6>
            <p class="small text-muted">B.Sc, M.Sc, Research</p>
        </div>
    </a>
</div>
        <div class="col-md-2 col-sm-4 col-6 mb-4">
    <a href="commerce.jsp" style="text-decoration:none; color:inherit;">
        <div class="goal-card h-100 py-3 text-center">
            <h6 class="font-weight-bold">Commerce</h6>
            <p class="small text-muted">B.Com, CA, Finance</p>
        </div>
    </a>
</div>
        <div class="col-md-2 col-sm-4 col-6 mb-4">
    <a href="arts.jsp" style="text-decoration:none; color:inherit;">
        <div class="goal-card h-100 py-3 text-center">
            <h6 class="font-weight-bold">Arts</h6>
            <p class="small text-muted">BA, MA, Design</p>
        </div>
    </a>
</div>
    </div>
</div>

<!-- TOP COLLEGES -->
<div class="container-fluid px-md-5 my-5">
    <h4 class="font-weight-bold mb-4">Top Colleges in India</h4>
    <!-- ===== TOP COLLEGES IN INDIA ===== -->
<ul class="list-group mb-4">

    <li class="list-group-item d-flex justify-content-between align-items-center">
        <a href="engineering.jsp?search=IIT"
           style="text-decoration:none; color:#000;">
            IIT Bombay – Engineering
        </a>
        <span class="badge badge-primary">Rank #1</span>
    </li>

    <li class="list-group-item d-flex justify-content-between align-items-center">
        <a href="management.jsp?search=IIM"
           style="text-decoration:none; color:#000;">
            IIM Ahmedabad – Management
        </a>
        <span class="badge badge-primary">Rank #1</span>
    </li>

    <li class="list-group-item d-flex justify-content-between align-items-center">
        <a href="medical.jsp?search=AIIMS"
           style="text-decoration:none; color:#000;">
            AIIMS Delhi – Medical
        </a>
        <span class="badge badge-primary">Rank #1</span>
    </li>

    <li class="list-group-item d-flex justify-content-between align-items-center">
        <a href="commerce.jsp?search=SRCC"
           style="text-decoration:none; color:#000;">
            SRCC Delhi – Commerce
        </a>
        <span class="badge badge-primary">Rank #2</span>
    </li>

    <li class="list-group-item d-flex justify-content-between align-items-center">
        <a href="arts.jsp?search=NID"
           style="text-decoration:none; color:#000;">
            NID Ahmedabad – Arts & Design
        </a>
        <span class="badge badge-primary">Rank #1</span>
    </li>

</ul>

    <div class="list-group">
        <div class="list-group-item d-flex justify-content-between">IIT Bombay - Engineering <span class="badge badge-primary">Rank #1</span></div>
        <div class="list-group-item d-flex justify-content-between">IIM Ahmedabad - Management <span class="badge badge-primary">Rank #1</span></div>
        <div class="list-group-item d-flex justify-content-between">AIIMS Delhi - Medical <span class="badge badge-primary">Rank #1</span></div>
        <div class="list-group-item d-flex justify-content-between">SRCC Delhi - Commerce <span class="badge badge-primary">Rank #2</span></div>
        <div class="list-group-item d-flex justify-content-between">NID Ahmedabad - Arts & Design <span class="badge badge-primary">Rank #1</span></div>
        <div class="list-group-item d-flex justify-content-between">Techno Main Salt Lake - Engineering <span class="badge badge-primary">Rank #36</span></div>
    </div>
</div>
<div class="container-fluid px-md-5 my-5">
    <h4 class="font-weight-bold mb-4">
        <i class="fas fa-map-marker-alt mr-2 text-danger"></i>Top Study Places
    </h4>
<!-- ===== TOP STUDY PLACES ===== -->
<div class="mb-4">

    <a href="engineering.jsp?city=Delhi"
       class="btn btn-outline-secondary btn-sm mr-2 mb-2">
        Delhi NCR
    </a>

    <a href="engineering.jsp?city=Mumbai"
       class="btn btn-outline-secondary btn-sm mr-2 mb-2">
        Mumbai, Maharashtra
    </a>

    <a href="engineering.jsp?city=Bangalore"
       class="btn btn-outline-secondary btn-sm mr-2 mb-2">
        Bangalore, Karnataka
    </a>

    <a href="engineering.jsp?city=Pune"
       class="btn btn-outline-secondary btn-sm mr-2 mb-2">
        Pune, Maharashtra
    </a>

    <a href="engineering.jsp?city=Kolkata"
       class="btn btn-outline-secondary btn-sm mb-2">
        Kolkata, West Bengal
    </a>

</div>
    <div class="d-flex flex-wrap">
        <a href="#" class="btn btn-outline-secondary m-1 px-4 py-2">Delhi NCR</a>
        <a href="#" class="btn btn-outline-secondary m-1 px-4 py-2">Bangalore, Karnataka</a>
        <a href="#" class="btn btn-outline-secondary m-1 px-4 py-2">Mumbai, Maharashtra</a>
        <a href="#" class="btn btn-outline-secondary m-1 px-4 py-2">Pune, Maharashtra</a>
        <a href="#" class="btn btn-outline-secondary m-1 px-4 py-2">Hyderabad, Telangana</a>
        <a href="#" class="btn btn-outline-secondary m-1 px-4 py-2">Kolkata, West Bengal</a>
    </div>
</div>
<div class="container-fluid px-md-5 my-5">
    <h4 class="font-weight-bold mb-4">
        <i class="fas fa-book-open mr-2 text-success"></i>Popular Courses
    </h4>

    <div class="card-deck text-center">
        <div class="card shadow-sm border-0 p-3"><b>B.Tech</b></div>
        <div class="card shadow-sm border-0 p-3"><b>MBA</b></div>
        <div class="card shadow-sm border-0 p-3"><b>MBBS</b></div>
        <div class="card shadow-sm border-0 p-3"><b>B.Com</b></div>
        <div class="card shadow-sm border-0 p-3"><b>B.Arch</b></div>
    </div>
</div>
<div class="container-fluid px-md-5 my-5">
    <h4 class="font-weight-bold mb-4">
        <i class="fas fa-pen-nib mr-2 text-warning"></i>Entrance Exams 2025
    </h4>

    <div class="bg-light p-4 rounded">
        <div class="row text-center">
            <div class="col"><b>JEE Main</b><br><small>Engineering</small></div>
            <div class="col border-left"><b>CAT</b><br><small>Management</small></div>
            <div class="col border-left"><b>NEET</b><br><small>Medical</small></div>
            <div class="col border-left"><b>CLAT</b><br><small>Law</small></div>
            <div class="col border-left"><b>NID DAT</b><br><small>Design</small></div>
        </div>
    </div>
</div>
<div class="container-fluid px-md-5 my-5">
    <h4 class="font-weight-bold mb-4">
        <i class="fas fa-id-card mr-2 text-info"></i>Latest Admissions
    </h4>

    <div class="list-group list-group-flush border rounded">
        <div class="p-3 border-bottom">
            <i class="fas fa-bullhorn text-danger mr-2"></i>
            Engineering Admissions Open for 2025 Sessions
        </div>
        <div class="p-3 border-bottom">
            <i class="fas fa-bullhorn text-danger mr-2"></i>
            MBA Application Deadlines - Top B-Schools
        </div>
        <div class="p-3 border-bottom">
            <i class="fas fa-bullhorn text-danger mr-2"></i>
            Medical Counselling Schedule Released
        </div>
        <div class="p-3 border-bottom">
            <i class="fas fa-bullhorn text-danger mr-2"></i>
            NATA 2025 Registration Updates
        </div>
        <div class="p-3">
            <i class="fas fa-bullhorn text-danger mr-2"></i>
            Commerce Merit Lists for Central Universities
        </div>
    </div>
</div>

<!-- FOOTER -->
<footer class="bg-dark text-white py-4 mt-5">
    <div class="container text-center">
        <p class="mb-0 small text-secondary">© 2025 COLLEGE CONNECT Portal | Excellence in Education Search</p>
    </div>
</footer>

</body>
</html>
