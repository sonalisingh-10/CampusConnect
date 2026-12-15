<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session == null || session.getAttribute("email") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String appliedJob = (String) session.getAttribute("appliedJob");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Applicants | Recruiter</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>

<body class="bg-light">

<div class="container mt-5">
    <h3>Applicants</h3>
    <hr>

    <% if (appliedJob == null) { %>
        <p>No applications yet.</p>
    <% } else { %>
        <div class="card p-3">
            <p><b>Student:</b> Demo Student</p>
            <p><b>Applied For:</b> <%= appliedJob %></p>

            <button class="btn btn-success btn-sm">Shortlist</button>
            <button class="btn btn-danger btn-sm ml-2">Reject</button>
        </div>
    <% } %>

    <a href="recruiter_jobs.jsp" class="btn btn-link mt-3">
        ← Back to Jobs
    </a>
</div>

</body>
</html>
