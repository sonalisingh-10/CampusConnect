<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
if (session.getAttribute("role") == null ||
    !"recruiter".equals(session.getAttribute("role"))) {
   response.sendRedirect(request.getContextPath() + "/login.jsp");
}
%>


<!DOCTYPE html>
<html>
<head>
    <title>Recruiter Dashboard | CollegeConnect</title>

    <!-- Bootstrap & FontAwesome -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #f4f7f6;
            padding-top: 70px;
        }

        /* ===== HEADER ===== */
        .top-nav {
            height: 70px;
            background: #ffffff;
            position: fixed;
            top: 0; left: 0; right: 0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 25px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            z-index: 1000;
        }

        /* ===== SIDEBAR ===== */
        .sidebar {
            width: 250px;
            height: calc(100vh - 70px);
            background: #2c3e50;
            position: fixed;
            top: 70px;
            left: 0;
            color: white;
        }

        .sidebar-header {
            padding: 20px;
            text-align: center;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .sidebar a {
            display: block;
            padding: 14px 25px;
            color: #bdc3c7;
            text-decoration: none;
            transition: 0.3s;
            border-left: 4px solid transparent;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #34495e;
            color: #ffffff;
            border-left: 4px solid #ff7f00;
        }

        /* ===== MAIN CONTENT ===== */
        .main-wrapper {
            margin-left: 250px;
            padding: 30px;
        }

        .stat-card {
            border-radius: 14px;
            border: none;
            box-shadow: 0 4px 12px rgba(0,0,0,0.06);
            transition: 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-6px);
        }
    </style>
</head>

<body>

<!-- ===== HEADER ===== -->
<header class="top-nav">
    <h4 class="mb-0 font-weight-bold text-primary">
        COLLEGE <span class="text-warning">CONNECT</span>
    </h4>

    <!-- Right corner icon (ONLY ICON, NO TEXT) -->
    <div class="dropdown">
        <a href="#" class="dropdown-toggle text-dark" data-toggle="dropdown">
            <i class="fas fa-building fa-2x"></i>
        </a>

        <div class="dropdown-menu dropdown-menu-right">
            <a class="dropdown-item" href="#">
                <i class="fas fa-building mr-2"></i> Company Profile
            </a>
            <div class="dropdown-divider"></div>
            <a class="dropdown-item text-danger" href="logout.jsp">
                <i class="fas fa-sign-out-alt mr-2"></i> Logout
            </a>
        </div>
    </div>
</header>

<!-- ===== SIDEBAR ===== -->
<aside class="sidebar">
    <div class="sidebar-header">
        <i class="fas fa-briefcase fa-3x text-warning mb-2"></i>
        <h6 class="mb-0 font-weight-bold">Recruiter Panel</h6>
        <small class="text-success">
            <i class="fas fa-circle"></i> Online
        </small>
    </div>

    <nav class="mt-3">
        <a href="recruiter_dash.jsp" class="active">
    <i class="fas fa-th-large mr-2"></i> Dashboard
</a>

       <a href="post_job.jsp">
    <i class="fas fa-plus-circle mr-2"></i> Post Job
</a>
<a href="recruiter_jobs.jsp">
    <i class="fas fa-file-alt mr-2"></i> Job Listings
</a>
<a href="recruiter_applicants.jsp">
    <i class="fas fa-users mr-2"></i> Applicants
</a>
<a href="college_list.jsp">
    <i class="fas fa-university mr-2"></i> Colleges
</a>
<a href="recruiter_notifications.jsp">
    <i class="fas fa-bell mr-2"></i> Notifications
</a>

        <hr class="bg-secondary mx-3">

        <a href="logout.jsp" class="text-danger">
            <i class="fas fa-sign-out-alt mr-2"></i> Logout
        </a>
    </nav>
</aside>

<!-- ===== MAIN CONTENT ===== -->
<div class="main-wrapper">

    <div class="mb-4">
        <h3 class="font-weight-bold">Recruiter Dashboard</h3>
        <p class="text-muted">
            Manage job postings, applicants and college connections.
        </p>
    </div>

    <!-- ===== STAT CARDS ===== -->
    <div class="row mb-4">

        <div class="col-md-6 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted small font-weight-bold">
                    <i class="fas fa-briefcase mr-1"></i> Jobs Posted
                </h6>
                <h2 class="font-weight-bold">0</h2>
            </div>
        </div>

        <div class="col-md-6 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted small font-weight-bold">
                    <i class="fas fa-users mr-1"></i> Total Applicants
                </h6>
                <h2 class="font-weight-bold">0</h2>
            </div>
        </div>

        <div class="col-md-6 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted small font-weight-bold">
                    <i class="fas fa-star mr-1"></i> Shortlisted
                </h6>
                <h2 class="font-weight-bold">0</h2>
            </div>
        </div>

        <div class="col-md-6 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted small font-weight-bold">
                    <i class="fas fa-university mr-1"></i> Colleges Connected
                </h6>
                <h2 class="font-weight-bold">0</h2>
            </div>
        </div>

    </div>

    <!-- ===== RECENT APPLICATIONS ===== -->
    <div class="card p-4 border-0 shadow-sm">
        <h5 class="font-weight-bold mb-3">Recent Applications</h5>
        <p class="text-muted small">
            Recent candidate applications will be displayed here.
        </p>
    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
