<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<%
    String collegeId = request.getParameter("id");

    if (collegeId == null || collegeId.trim().isEmpty()) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>College Details | College Connect</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f4f7f6;
        }
        .details-card {
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .category-badge {
            background: #007bff;
            color: #fff;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 13px;
        }
    </style>
</head>

<body>

<!-- ===== HEADER ===== -->
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <a class="navbar-brand font-weight-bold" href="index.jsp">COLLEGE CONNECT</a>

    <div class="ml-auto">
        <a href="login.jsp" class="btn btn-outline-primary btn-sm mr-2">Login</a>
        <a href="register.jsp" class="btn btn-primary btn-sm">Sign Up</a>
    </div>
</nav>

<div class="container mt-5">

<%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("org.mariadb.jdbc.Driver");
        con = DriverManager.getConnection(
            "jdbc:mariadb://localhost:3306/collegeconnect",
            "root",
            ""
        );

        String sql = "SELECT * FROM colleges WHERE id = ?";
        ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(collegeId));

        rs = ps.executeQuery();

        if (rs.next()) {
%>

    <div class="details-card">
        <h2><%= rs.getString("name") %></h2>

        <span class="category-badge">
            <%= rs.getString("category") %>
        </span>

        <hr>

        <p><strong>Location:</strong>
            <%= rs.getString("city") %>, <%= rs.getString("state") %>
        </p>

        <p><strong>Ranking:</strong>
            Rank #<%= rs.getInt("ranking") %>
        </p>

        <h5 class="mt-4">About the College</h5>
        <p>
            <%= rs.getString("description") %>
        </p>

        <h5 class="mt-4">Courses Offered</h5>
        <ul>
            <li>Undergraduate Programs</li>
            <li>Postgraduate Programs</li>
            <li>Doctoral Programs</li>
        </ul>

        <h5 class="mt-4">Admission</h5>
        <p class="text-muted">
            Please login to apply or shortlist this college.
        </p>

        <a href="login.jsp" class="btn btn-primary mr-2">
            Login to Apply
        </a>

        <a href="login.jsp" class="btn btn-outline-secondary">
            Shortlist
        </a>
    </div>

<%
        } else {
%>
        <div class="alert alert-danger">
            College not found.
        </div>
<%
        }

    } catch (Exception e) {
        out.println("<p class='text-danger'>Error: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) rs.close();
        if (ps != null) ps.close();
        if (con != null) con.close();
    }
%>

</div>

</body>
</html>
