<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session == null || session.getAttribute("email") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>College Dashboard | CollegeConnect</title>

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
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            z-index: 1000;
        }

        .top-nav h4 {
            margin: 0;
            color: #28a745;
            font-weight: 700;
        }

        /* ===== SIDEBAR ===== */
        .sidebar {
            width: 230px;
            position: fixed;
            top: 70px;
            left: 0;
            bottom: 0;
            background: #1f2d3d;
            padding-top: 20px;
        }

        .sidebar a {
            display: block;
            padding: 12px 25px;
            color: #cfd8dc;
            text-decoration: none;
            font-size: 15px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #28a745;
            color: #ffffff;
        }

        /* ===== MAIN ===== */
        .main-content {
            margin-left: 230px;
            padding: 25px;
        }

        .card-box {
            border: none;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        }
    </style>
</head>

<body>

<!-- ===== HEADER ===== -->
<div class="top-nav">
    <h4>CollegeConnect</h4>
    <a href="logout.jsp" class="btn btn-danger btn-sm">
        <i class="fas fa-sign-out-alt"></i> Logout
    </a>
</div>

<!-- ===== SIDEBAR ===== -->
<div class="sidebar">
    <a href="college_dash.jsp" class="active">
        <i class="fas fa-tachometer-alt"></i> Dashboard
    </a>
    <a href="college_students.jsp">
    <i class="fas fa-user-graduate"></i> Students
</a>
<a href="college_recruiters.jsp">
    <i class="fas fa-briefcase"></i>Recruiters</a>
<a href="college_announcements.jsp">
    <i class="fas fa-bullhorn"></i>Announcements</a>
<a href="college_profile.jsp">
    <i class="fas fa-cog"></i>Profile Settings</a>

</div>

<!-- ===== MAIN CONTENT ===== -->
<div class="main-content">

    <h3 class="mb-4">College Dashboard</h3>

    <div class="row">
        <div class="col-md-4">
            <div class="card card-box p-3 text-center">
                <i class="fas fa-user-graduate fa-2x text-success mb-2"></i>
                <h5>Total Students</h5>
                <h3>120</h3>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card card-box p-3 text-center">
                <i class="fas fa-building fa-2x text-primary mb-2"></i>
                <h5>Recruiting Companies</h5>
                <h3>18</h3>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card card-box p-3 text-center">
                <i class="fas fa-briefcase fa-2x text-warning mb-2"></i>
                <h5>Active Drives</h5>
                <h3>6</h3>
            </div>
        </div>
    </div>

</div>

</body>
</html>
