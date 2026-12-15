<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String job = request.getParameter("job");
    boolean loggedIn = (session != null && session.getAttribute("email") != null);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Job Details | CollegeConnect</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f4f7f6;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .job-details-box {
            background: #ffffff;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }

        .job-title {
            color: #28a745;
            font-weight: 700;
        }

        .section-title {
            font-weight: 600;
            margin-top: 25px;
        }

        .apply-btn {
            margin-top: 30px;
        }
    </style>
</head>

<body>

<div class="container-fluid my-5">
    <div class="row justify-content-center">

        <div class="col-12 col-lg-10">
            <div class="job-details-box">

                <!-- Job Title -->
                <h2 class="job-title mb-2">
    <%= job %>
</h2>


                <p class="text-muted">
                    Company verified job opportunity
                </p>

                <hr>

                <!-- Job Overview -->
                <h5 class="section-title">Job Overview</h5>
                <p>
                    This position is offered by a reputed organization.
                    The selected candidate will be responsible for
                    core job-related tasks as per company requirements.
                </p>

                <!-- Skills -->
                <h5 class="section-title">Required Skills</h5>
                <ul>
                    <li>Basic technical knowledge related to the role</li>
                    <li>Communication and teamwork skills</li>
                    <li>Problem-solving ability</li>
                    <li>Willingness to learn</li>
                </ul>

                <!-- Eligibility -->
                <h5 class="section-title">Eligibility Criteria</h5>
                <ul>
                    <li>Relevant course qualification (as mentioned)</li>
                    <li>Minimum 55% aggregate</li>
                    <li>Final year students can apply</li>
                </ul>

                <!-- Salary / Stipend -->
                <h5 class="section-title">Salary / Stipend</h5>
                <p>
                    Salary or stipend will be provided as per company norms.
                </p>

                <!-- Location -->
                <h5 class="section-title">Job Location</h5>
                <p>
                    As per company requirement (Onsite / PAN India)
                </p>

                <hr>

                <!-- Buttons -->
               <div class="apply-btn">
    <% if (!loggedIn) { %>
        <a href="login.jsp" class="btn btn-warning btn-lg">
            Login to Apply
        </a>
    <% } else { %>
        <a href="ApplyJob?job=<%= job %>" class="btn btn-success btn-lg">
            Apply Now
        </a>
    <% } %>

    <a href="StudentJobs" class="btn btn-secondary btn-lg ml-2">
        Back to Jobs
    </a>
</div>

            </div>
        </div>

    </div>
</div>

</body>
</html>
