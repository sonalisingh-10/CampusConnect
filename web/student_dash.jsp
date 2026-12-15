<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
if (session.getAttribute("role") == null ||
    !"student".equals(session.getAttribute("role"))) {
    response.sendRedirect(request.getContextPath() + "/login.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard | CollegeConnect</title>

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
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #34495e;
            color: #ffffff;
            border-left: 4px solid #ff7f00;
        }

        .main-wrapper {
            margin-left: 250px;
            padding: 30px;
        }

        .stat-card {
            border-radius: 14px;
            border: none;
            box-shadow: 0 4px 12px rgba(0,0,0,0.06);
        }
    </style>
</head>

<body>

<!-- HEADER -->
<header class="top-nav">
    <h4 class="mb-0 font-weight-bold text-primary">
        COLLEGE <span class="text-warning">CONNECT</span>
    </h4>

    <a href="logout.jsp" class="btn btn-danger btn-sm">
        <i class="fas fa-sign-out-alt"></i> Logout
    </a>
</header>

<!-- SIDEBAR -->
<aside class="sidebar">
    <div class="sidebar-header">
        <i class="fas fa-user-graduate fa-3x text-warning mb-2"></i>
        <h6 class="mb-0 font-weight-bold">Student Panel</h6>
        <small class="text-success">
            <i class="fas fa-circle"></i> Online
        </small>
    </div>

    <nav class="mt-3">
        <a href="#" class="active"><i class="fas fa-th-large mr-2"></i> Dashboard</a>
        <a href="#"><i class="fas fa-user mr-2"></i> My Profile</a>
        <a href="#"><i class="fas fa-university mr-2"></i> Colleges</a>
        <a href="#"><i class="fas fa-paper-plane mr-2"></i> Applications</a>
        <a href="#"><i class="fas fa-briefcase mr-2"></i> Jobs</a>
        <a href="#"><i class="fas fa-bell mr-2"></i> Notifications</a>
    </nav>
</aside>

<!-- MAIN CONTENT -->
<div class="main-wrapper">

    <h3 class="font-weight-bold mb-1">Welcome to your Dashboard 👋</h3>
    <p class="text-muted mb-4">Track your applications and activities here.</p>

    <!-- PROFILE COMPLETION -->
    <div class="card p-4 mb-4 border-0 shadow-sm">
        <div class="d-flex justify-content-between">
            <span class="font-weight-bold">Profile Completion</span>
            <span class="text-warning font-weight-bold">60%</span>
        </div>
        <div class="progress mt-2" style="height: 12px;">
            <div class="progress-bar bg-warning" style="width: 60%;"></div>
        </div>
        <small class="text-muted d-block mt-2">
            Complete your profile to unlock recommendations.
        </small>
    </div>

    <!-- STATS -->
    <div class="row mb-4">
        <div class="col-md-6 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted"><i class="fas fa-university"></i> Colleges Applied</h6>
                <h2>2</h2>
            </div>
        </div>

        <div class="col-md-6 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted"><i class="fas fa-briefcase"></i> Jobs Applied</h6>
                <h2>1</h2>
            </div>
        </div>

        <div class="col-md-6 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted"><i class="fas fa-bookmark"></i> Saved Colleges</h6>
                <h2>1</h2>
            </div>
        </div>

        <div class="col-md-6 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted"><i class="fas fa-star"></i> Shortlisted</h6>
                <h2>1</h2>
            </div>
        </div>
    </div>

    <!-- RECENT + SAVED -->
    <div class="row mb-4">
        <div class="col-md-6">
            <div class="card p-3">
                <h6 class="font-weight-bold">Recent Job Applications</h6>
                <ul class="list-group">
                    <li class="list-group-item">
                        Software Engineer – TCS
                        <span class="badge badge-success float-right">Applied</span>
                    </li>
                </ul>
            </div>
        </div>

        <div class="col-md-6">
            <div class="card p-3">
                <h6 class="font-weight-bold">Saved Jobs</h6>
                <ul class="list-group">
                    <li class="list-group-item">
                        Project Engineer – Wipro
                        <span class="badge badge-warning float-right">Saved</span>
                    </li>
                </ul>
            </div>
        </div>
    </div>

    <!-- RECOMMENDED -->
    <div class="card p-5 border-0 shadow-sm text-center">
        <i class="fas fa-university fa-3x text-secondary mb-3"></i>
        <h5>Recommended Colleges</h5>
        <p class="text-muted small">
            Recommendations based on your profile and interests.
        </p>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
