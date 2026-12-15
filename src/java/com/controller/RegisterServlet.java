package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Get form data
        String role = request.getParameter("role");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String city = request.getParameter("city");

        Connection con = null;
        PreparedStatement ps = null;

        try {
            // 2. Load MySQL Driver
            Class.forName("org.mariadb.jdbc.Driver");
            // 3. Create Connection
            con = DriverManager.getConnection(
    "jdbc:mariadb://localhost:3306/collegeconnect",
    "root",
    ""
);
            // 4. Insert based on role
            if ("student".equals(role)) {

                String sql = "INSERT INTO students "
                        + "(name, email, password, phone, city) "
                        + "VALUES (?, ?, ?, ?, ?)";

                ps = con.prepareStatement(sql);
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, password);
                ps.setString(4, phone);
                ps.setString(5, city);

                ps.executeUpdate();
                response.sendRedirect("login.jsp");

            } else if ("recruiter".equals(role)) {

                String sql = "INSERT INTO recruiters "
                        + "(name, email, password, phone, city, company_name) "
                        + "VALUES (?, ?, ?, ?, ?, ?)";

                ps = con.prepareStatement(sql);
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, password);
                ps.setString(4, phone);
                ps.setString(5, city);
                ps.setString(6, name); // temporary company name

                ps.executeUpdate();
                response.sendRedirect("login.jsp");

            } else if ("college".equals(role)) {

    String sql = "INSERT INTO users (email, password, role, status) "
               + "VALUES (?, ?, ?, ?)";

    ps = con.prepareStatement(sql);
    ps.setString(1, email);
    ps.setString(2, password);
    ps.setString(3, "college");
    ps.setString(4, "pending");

    ps.executeUpdate();

    response.sendRedirect("login.jsp?msg=registered");
    return;
}
else {
                response.sendRedirect("signup.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}
