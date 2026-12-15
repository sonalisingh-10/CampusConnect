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
    <title>Admin - Recruiters | CollegeConnect</title>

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
        <h3 class="font-weight-bold">Manage Recruiters</h3>
        <a href="admin_dash.jsp" class="btn btn-secondary btn-sm">
            ← Back to Dashboard
        </a>
    </div>

    <div class="card card-box p-4">

        <p class="text-muted">
            Approve or manage recruiters registered on the platform.
        </p>

        <div class="table-responsive">
            <table class="table table-bordered table-hover mt-3">
                <thead class="thead-dark">
                    <tr>
                        <th>#</th>
                        <th>Company Name</th>
                        <th>HR Name</th>
                        <th>Email</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>

                    <!-- Dummy Data (Exam Safe) -->
                    <tr>
                        <td>1</td>
                        <td>TCS</td>
                        <td>Amit Kumar</td>
                        <td>hr@tcs.com</td>
                        <td>
                            <span class="badge badge-warning">Pending</span>
                        </td>
                        <td>
                            <button class="btn btn-success btn-sm" disabled>
                                Approve
                            </button>
                            <button class="btn btn-danger btn-sm" disabled>
                                Reject
                            </button>
                        </td>
                    </tr>

                    <tr>
                        <td>2</td>
                        <td>Infosys</td>
                        <td>Neha Singh</td>
                        <td>recruit@infosys.com</td>
                        <td>
                            <span class="badge badge-success">Approved</span>
                        </td>
                        <td>
                            <button class="btn btn-secondary btn-sm" disabled>
                                Approved
                            </button>
                        </td>
                    </tr>

                    <tr>
                        <td>3</td>
                        <td>Wipro</td>
                        <td>Rahul Mehta</td>
                        <td>careers@wipro.com</td>
                        <td>
                            <span class="badge badge-danger">Rejected</span>
                        </td>
                        <td>
                            <button class="btn btn-secondary btn-sm" disabled>
                                Rejected
                            </button>
                        </td>
                    </tr>

                </tbody>
            </table>
        </div>

    </div>

</div>

</body>
</html>
