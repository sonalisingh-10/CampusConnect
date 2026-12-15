<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session == null || session.getAttribute("email") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String job = (String) session.getAttribute("appliedJob");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Applications | CollegeConnect</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>

<body class="bg-light">

<div class="container mt-5">
    <h3>My Applications</h3>
    <hr>

    <% if (job == null) { %>
        <p>No applications yet.</p>
    <% } else { %>
        <div class="card p-3">
            <p><b>Job:</b> <%= job %></p>
            <p><b>Status:</b> Applied</p>
        </div>
    <% } %>

    <a href="student_dash.jsp" class="btn btn-link mt-3">← Back to Dashboard</a>
</div>

</body>
</html>
