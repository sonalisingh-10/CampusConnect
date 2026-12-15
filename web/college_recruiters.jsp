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
    <title>Recruiters & Jobs | CollegeConnect</title>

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
        <h3 class="font-weight-bold">Recruiters & Job Opportunities</h3>
        <a href="college_dash.jsp" class="btn btn-secondary btn-sm">
            ← Back to Dashboard
        </a>
    </div>

    <div class="card card-box p-4">

        <p class="text-muted">
            List of recruiting companies currently associated with this college.
        </p>

        <div class="table-responsive">
            <table class="table table-bordered table-hover mt-3">
                <thead class="thead-dark">
                    <tr>
                        <th>#</th>
                        <th>Company Name</th>
                        <th>Job Role</th>
                        <th>Job Type</th>
                        <th>Package / Stipend</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>

                    <!-- Dummy data (EXAM SAFE) -->
                    <tr>
                        <td>1</td>
                        <td>TCS</td>
                        <td>Software Engineer</td>
                        <td>Full-Time</td>
                        <td>3.5 – 4.5 LPA</td>
                        <td>
                            <a href="job_details.jsp?job=Software Engineer"
                               class="btn btn-sm btn-primary">
                                View Job
                            </a>
                        </td>
                    </tr>

                    <tr>
                        <td>2</td>
                        <td>Infosys</td>
                        <td>System Engineer (Intern)</td>
                        <td>Internship</td>
                        <td>₹15,000 / month</td>
                        <td>
                            <a href="job_details.jsp?job=System Engineer Intern"
                               class="btn btn-sm btn-primary">
                                View Job
                            </a>
                        </td>
                    </tr>

                    <tr>
                        <td>3</td>
                        <td>Wipro</td>
                        <td>Project Engineer</td>
                        <td>Full-Time</td>
                        <td>4 – 5 LPA</td>
                        <td>
                            <a href="job_details.jsp?job=Project Engineer"
                               class="btn btn-sm btn-primary">
                                View Job
                            </a>
                        </td>
                    </tr>

                </tbody>
            </table>
        </div>

    </div>

</div>

</body>
</html>
