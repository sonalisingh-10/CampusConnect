<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session == null || session.getAttribute("role") == null ||
        !"recruiter".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Post Job | Recruiter</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="card p-4 shadow-sm">

        <h3 class="text-success mb-3">Post a New Job</h3>
        <p class="text-muted">
            Fill the job details carefully. This job will be visible to students.
        </p>

        <hr>

        <form action="PostJob" method="post">

            <!-- Job Role -->
            <div class="form-group">
                <label>Job Role</label>
                <input type="text" name="jobRole"
                       class="form-control" required>
            </div>

            <!-- Eligible Course -->
            <div class="form-group">
                <label>Eligible Course</label>
                <select name="course" class="form-control" required>
                    <option value="">-- Select Course --</option>
                    <option>Engineering</option>
                    <option>Medical</option>
                    <option>Management</option>
                    <option>Science</option>
                    <option>Arts & Commerce</option>
                </select>
            </div>

            <!-- Skills -->
            <div class="form-group">
                <label>Required Skills</label>
                <input type="text" name="skills"
                       class="form-control"
                       placeholder="Java, SQL, Communication">
            </div>

            <!-- Salary -->
            <div class="form-group">
                <label>Salary / Stipend</label>
                <input type="text" name="salary"
                       class="form-control"
                       placeholder="3.5 LPA / 15,000 per month">
            </div>

            <!-- Location -->
            <div class="form-group">
                <label>Job Location</label>
                <input type="text" name="location"
                       class="form-control"
                       placeholder="Bangalore / PAN India">
            </div>

            <!-- Job Type -->
            <div class="form-group">
                <label>Job Type</label>
                <select name="type" class="form-control">
                    <option>Full-Time</option>
                    <option>Internship</option>
                </select>
            </div>

            <hr>

            <!-- Buttons -->
            <button type="submit" class="btn btn-success">
                Post Job
            </button>

            <a href="recruiter_dash.jsp"
               class="btn btn-secondary ml-2">
                Cancel
            </a>

        </form>

    </div>
</div>

</body>
</html>
