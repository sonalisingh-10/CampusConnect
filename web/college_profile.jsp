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
    <title>College Profile | CollegeConnect</title>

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
        .profile-label {
            font-weight: 600;
            color: #555;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="font-weight-bold">College Profile</h3>
        <a href="college_dash.jsp" class="btn btn-secondary btn-sm">
            ← Back to Dashboard
        </a>
    </div>

    <div class="card card-box p-4">

        <p class="text-muted">
            View and manage college profile information.
        </p>

        <hr>

        <!-- College Details -->
        <div class="row mb-3">
            <div class="col-md-4 profile-label">College Name</div>
            <div class="col-md-8">ABC Institute of Technology</div>
        </div>

        <div class="row mb-3">
            <div class="col-md-4 profile-label">University</div>
            <div class="col-md-8">MAKAUT, West Bengal</div>
        </div>

        <div class="row mb-3">
            <div class="col-md-4 profile-label">Location</div>
            <div class="col-md-8">Kolkata, West Bengal</div>
        </div>

        <div class="row mb-3">
            <div class="col-md-4 profile-label">Contact Email</div>
            <div class="col-md-8">contact@abccollege.edu.in</div>
        </div>

        <div class="row mb-3">
            <div class="col-md-4 profile-label">Contact Number</div>
            <div class="col-md-8">+91 98765 43210</div>
        </div>

        <div class="row mb-3">
            <div class="col-md-4 profile-label">Courses Offered</div>
            <div class="col-md-8">
                Engineering, Management, Science, Arts & Commerce
            </div>
        </div>

        <hr>

        <!-- Action Buttons -->
        <div class="mt-4">
            <button class="btn btn-success" disabled>
                Edit Profile
            </button>
            <small class="text-muted ml-2">
                (Profile editing will be enabled after admin approval)
            </small>
        </div>

    </div>

</div>

</body>
</html>
