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
    <title>Admin - Jobs | CollegeConnect</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f4f7f6;
            font-family: 'Segoe UI', sans-serif;
        }
        .card-box {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="font-weight-bold">Manage Jobs</h3>
        <a href="admin_dash.jsp" class="btn btn-secondary btn-sm">
            ← Back to Dashboard
        </a>
    </div>

    <div class="card card-box p-4">

        <p class="text-muted">
            Monitor all jobs posted by recruiters across different courses.
        </p>

        <div class="table-responsive">
            <table class="table table-bordered table-hover mt-3">
                <thead class="thead-dark">
                    <tr>
                        <th>#</th>
                        <th>Job Role</th>
                        <th>Company</th>
                        <th>Course</th>
                        <th>Job Type</th>
                        <th>Package / Stipend</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>

                    <!-- Dummy Data (Exam Safe) -->
                    <tr>
                        <td>1</td>
                        <td>Software Engineer</td>
                        <td>TCS</td>
                        <td>Engineering</td>
                        <td>Full-Time</td>
                        <td>3.5 – 4.5 LPA</td>
                        <td>
                            <span class="badge badge-success">Active</span>
                        </td>
                    </tr>

                    <tr>
                        <td>2</td>
                        <td>System Engineer (Intern)</td>
                        <td>Infosys</td>
                        <td>Engineering</td>
                        <td>Internship</td>
                        <td>₹15,000 / month</td>
                        <td>
                            <span class="badge badge-success">Active</span>
                        </td>
                    </tr>

                    <tr>
                        <td>3</td>
                        <td>Marketing Executive</td>
                        <td>HUL</td>
                        <td>Management</td>
                        <td>Full-Time</td>
                        <td>4 – 5 LPA</td>
                        <td>
                            <span class="badge badge-warning">Pending</span>
                        </td>
                    </tr>

                    <tr>
                        <td>4</td>
                        <td>Lab Technician</td>
                        <td>Apollo Hospitals</td>
                        <td>Medical</td>
                        <td>Full-Time</td>
                        <td>3 LPA</td>
                        <td>
                            <span class="badge badge-danger">Closed</span>
                        </td>
                    </tr>

                </tbody>
            </table>
        </div>

    </div>

</div>

</body>
</html>
