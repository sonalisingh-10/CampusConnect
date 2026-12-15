<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Engineering Colleges | College Connect</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f4f7f6;
        }
        .college-card {
            background: #ffffff;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        .college-title {
            font-size: 18px;
            font-weight: 600;
        }
        .rank-badge {
            float: right;
            background: #007bff;
            color: #fff;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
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

<div class="container mt-4">

    <h3 class="mb-3">Engineering Colleges in India</h3>

    <!-- ===== SEARCH FORM ===== -->
    <form method="get" class="form-inline mb-4">
        <input type="text"
               name="search"
               class="form-control mr-2"
               placeholder="Search by college name or city"
               value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">

        <select name="city" class="form-control mr-2">
            <option value="">All Cities</option>
            <option value="Delhi">Delhi</option>
            <option value="Mumbai">Mumbai</option>
            <option value="Kolkata">Kolkata</option>
            <option value="Bangalore">Bangalore</option>
        </select>

        <button type="submit" class="btn btn-primary btn-sm">Search</button>
    </form>

    <div class="row">

<%
    String search = request.getParameter("search");
    String city = request.getParameter("city");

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

        String sql = "SELECT * FROM colleges WHERE category = ?";
        
        if (search != null && !search.trim().isEmpty()) {
            sql += " AND (name LIKE ? OR city LIKE ?)";
        }
        if (city != null && !city.trim().isEmpty()) {
            sql += " AND city = ?";
        }

        ps = con.prepareStatement(sql);

        int index = 1;
        ps.setString(index++, "Engineering");

        if (search != null && !search.trim().isEmpty()) {
            ps.setString(index++, "%" + search + "%");
            ps.setString(index++, "%" + search + "%");
        }
        if (city != null && !city.trim().isEmpty()) {
            ps.setString(index++, city);
        }

        rs = ps.executeQuery();

        while (rs.next()) {
%>

        <div class="col-md-4">
            <div class="college-card">
                <span class="rank-badge">
                    Rank #<%= rs.getInt("ranking") %>
                </span>

                <div class="college-title">
                    <%= rs.getString("name") %>
                </div>

                <p class="mb-1">
                    <strong>Location:</strong>
                    <%= rs.getString("city") %>, <%= rs.getString("state") %>
                </p>

                <p class="text-muted">
                    <%= rs.getString("description") %>
                </p>

                <a href="collegeDetails.jsp?id=<%= rs.getInt("id") %>"
                   class="btn btn-outline-primary btn-sm">
                   View Details
                </a>
            </div>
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
</div>

</body>
</html>
