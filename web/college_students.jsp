<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Role-based security check
    if (session == null || session.getAttribute("role") == null ||
        !"college".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>College Students | CollegeConnect</title>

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
        <h3 class="font-weight-bold">Students List</h3>
        <a href="college_dash.jsp" class="btn btn-secondary btn-sm">
            ← Back to Dashboard
        </a>
    </div>

    <div class="card card-box p-4">

        <p class="text-muted">
            Below is the list of students registered under this college.
        </p>

        <div class="table-responsive">
            <table class="table table-bordered table-hover mt-3">
                <thead class="thead-dark">
                    <tr>
                        <th>#</th>
                        <th>Student Name</th>
                        <th>Course</th>
                        <th>Year</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>

                    <!-- Dummy data (EXAM SAFE) -->
                    <tr>
                        <td>1</td>
                        <td>Rahul Sharma</td>
                        <td>B.Tech (Engineering)</td>
                        <td>Final Year</td>
                        <td>
                            <span class="badge badge-success">Active</span>
                        </td>
                    </tr>

                    <tr>
                        <td>2</td>
                        <td>Anjali Verma</td>
                        <td>B.Sc (Science)</td>
                        <td>3rd Year</td>
                        <td>
                            <span class="badge badge-success">Active</span>
                        </td>
                    </tr>

                    <tr>
                        <td>3</td>
                        <td>Mohit Das</td>
                        <td>BBA (Management)</td>
                        <td>Final Year</td>
                        <td>
                            <span class="badge badge-warning">Placed</span>
                        </td>
                    </tr>

                    <tr>
                        <td>4</td>
                        <td>Pooja Singh</td>
                        <td>B.Com (Commerce)</td>
                        <td>2nd Year</td>
                        <td>
                            <span class="badge badge-secondary">Inactive</span>
                        </td>
                    </tr>

                </tbody>
            </table>
        </div>

    </div>

</div>

</body>
</html>
