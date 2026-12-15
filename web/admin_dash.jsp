<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
if (session == null ||
    session.getAttribute("role") == null ||
    !"admin".equals(session.getAttribute("role"))) {
    response.sendRedirect(request.getContextPath() + "/login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | CollegeConnect</title>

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
            overflow-y: auto;
        }

        /* ===== PROFILE PANEL ===== */
        .profile-panel {
            padding: 16px;
            text-align: center;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .profile-panel i {
            font-size: 30px;
            color: #f1c40f;
            margin-bottom: 6px;
        }

        .profile-panel h6 {
            margin: 0;
            font-size: 14px;
            font-weight: 600;
        }

        .profile-panel small {
            font-size: 12px;
            color: #f9e79f;
        }

        /* ===== SIDEBAR LINKS ===== */
        .sidebar a {
            display: block;
            padding: 14px 25px;
            color: #bdc3c7;
            text-decoration: none;
            transition: 0.3s;
            border-left: 4px solid transparent;
        }

        .sidebar a i {
            width: 22px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #34495e;
            color: #ffffff;
            border-left: 4px solid #f1c40f;
        }

        /* ===== MAIN CONTENT ===== */
        .main-wrapper {
            margin-left: 250px;
            padding: 30px;
        }

        .stat-card {
            border-radius: 12px;
            border: none;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            transition: 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        /* ===== TOP RIGHT ICON ===== */
        .top-icon i {
            font-size: 32px;
            color: #f1c40f;
        }
    </style>
</head>

<body>

<!-- ===== HEADER ===== -->
<header class="top-nav">
    <h4 class="mb-0 font-weight-bold text-dark">
        COLLEGE <span class="text-warning">CONNECT</span>
    </h4>

    <div class="top-icon">
        <i class="fas fa-user-shield"></i>
    </div>
</header>

<!-- ===== SIDEBAR ===== -->
<aside class="sidebar">

    <div class="profile-panel">
        <i class="fas fa-user-shield"></i>
        <h6>Admin</h6>
        <small>
            <i class="fas fa-circle text-success" style="font-size:8px;"></i>
            Online
        </small>
    </div>

    <nav class="mt-2">
        <a href="admin_students.jsp">
            <i class="fas fa-user-graduate"></i>Students</a>
<a href="admin_colleges.jsp">
    <i class="fas fa-university"></i>Colleges</a>
<a href="admin_recruiters.jsp">
    <i class="fas fa-building"></i>Recruiters</a>
<a href="admin_jobs.jsp">
    <i class="fas fa-briefcase"></i>Jobs</a>
<a href="admin_reports.jsp">
    <i class="fas fa-cog"></i>Reports</a>

        <hr class="bg-secondary mx-3">

        <a href="<%= request.getContextPath() %>/logout.jsp" class="text-danger">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </nav>
</aside>

<!-- ===== MAIN CONTENT ===== -->
<div class="main-wrapper">

    <div class="mb-4">
        <h3 class="font-weight-bold">Welcome Admin 👋</h3>
        <p class="text-muted">
            Monitor and manage the entire CollegeConnect platform from here.
        </p>
    </div>

    <div class="row mb-4">
        <div class="col-md-3 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted small font-weight-bold">TOTAL STUDENTS</h6>
                <h2 class="font-weight-bold">0</h2>
            </div>
        </div>

        <div class="col-md-3 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted small font-weight-bold">TOTAL COLLEGES</h6>
                <h2 class="font-weight-bold">0</h2>
            </div>
        </div>

        <div class="col-md-3 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted small font-weight-bold">TOTAL RECRUITERS</h6>
                <h2 class="font-weight-bold">0</h2>
            </div>
        </div>

        <div class="col-md-3 mb-3">
            <div class="card stat-card p-4">
                <h6 class="text-muted small font-weight-bold">ACTIVE JOBS</h6>
                <h2 class="font-weight-bold">0</h2>
            </div>
        </div>
    </div>

    <div class="card p-4 border-0 shadow-sm" style="border-radius: 15px;">
        <h5 class="mb-3 font-weight-bold">Pending Approvals</h5>

        <table class="table table-bordered table-sm">
            <thead class="thead-light">
                <tr>
                    <th>Type</th>
                    <th>Name</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td colspan="3" class="text-center text-muted">
                        No pending approvals
                    </td>
                </tr>
            </tbody>
        </table>
    </div>

</div>
</body>
</html>
