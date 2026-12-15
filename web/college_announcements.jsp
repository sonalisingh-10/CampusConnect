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
    <title>College Announcements | CollegeConnect</title>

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
        .announcement {
            border-left: 4px solid #28a745;
            padding-left: 15px;
            margin-bottom: 20px;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="font-weight-bold">College Announcements</h3>
        <a href="college_dash.jsp" class="btn btn-secondary btn-sm">
            ← Back to Dashboard
        </a>
    </div>

    <div class="card card-box p-4">

        <p class="text-muted">
            Important notices and announcements for students and recruiters.
        </p>

        <!-- Announcement 1 -->
        <div class="announcement">
            <h6 class="font-weight-bold">📢 TCS Campus Drive</h6>
            <p class="mb-1">
                TCS campus recruitment drive will be held on <b>20 January 2025</b>.
            </p>
            <small class="text-muted">Posted on: 10 Jan 2025</small>
        </div>

        <!-- Announcement 2 -->
        <div class="announcement">
            <h6 class="font-weight-bold">📢 Internship Registration Open</h6>
            <p class="mb-1">
                Internship registration for final year students is open till <b>15 February 2025</b>.
            </p>
            <small class="text-muted">Posted on: 02 Feb 2025</small>
        </div>

        <!-- Announcement 3 -->
        <div class="announcement">
            <h6 class="font-weight-bold">📢 Placement Eligibility Update</h6>
            <p class="mb-1">
                Minimum eligibility criteria for placements has been updated to <b>55% aggregate</b>.
            </p>
            <small class="text-muted">Posted on: 25 Jan 2025</small>
        </div>

    </div>

</div>

</body>
</html>
