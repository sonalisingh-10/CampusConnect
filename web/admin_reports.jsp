<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Admin role security check
    if (session == null || session.getAttribute("role") == null ||
        !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Reports | CollegeConnect</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f4f7f6;
            font-family: 'Segoe UI', sans-serif;
        }
        .report-card {
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            border: none;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="font-weight-bold">System Reports</h3>
        <a href="admin_dash.jsp" class="btn btn-secondary btn-sm">
            ← Back to Dashboard
        </a>
    </div>

    <p class="text-muted mb-4">
        Overview of system performance, placements and recruitment activities.
    </p>

    <!-- ===== REPORT CARDS ===== -->
    <div class="row">

        <div class="col-md-4 mb-4">
            <div class="card report-card p-4 text-center">
                <h6 class="text-muted">Total Registered Students</h6>
                <h2 class="font-weight-bold text-primary">520</h2>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card report-card p-4 text-center">
                <h6 class="text-muted">Total Colleges</h6>
                <h2 class="font-weight-bold text-success">42</h2>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card report-card p-4 text-center">
                <h6 class="text-muted">Registered Recruiters</h6>
                <h2 class="font-weight-bold text-warning">28</h2>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card report-card p-4 text-center">
                <h6 class="text-muted">Total Jobs Posted</h6>
                <h2 class="font-weight-bold text-info">96</h2>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card report-card p-4 text-center">
                <h6 class="text-muted">Students Placed</h6>
                <h2 class="font-weight-bold text-success">210</h2>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card report-card p-4 text-center">
                <h6 class="text-muted">Active Internships</h6>
                <h2 class="font-weight-bold text-danger">34</h2>
            </div>
        </div>

    </div>

    <!-- ===== SUMMARY ===== -->
    <div class="card report-card p-4 mt-3">
        <h5 class="font-weight-bold mb-2">Summary</h5>
        <p class="text-muted mb-0">
            The system is actively supporting student placements and internships
            across multiple colleges and recruiters. Admin monitoring ensures
            transparency and quality control throughout the recruitment process.
        </p>
    </div>

</div>

</body>
</html>
