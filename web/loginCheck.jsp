<%@ page import="java.sql.*" %>
<%
String email = request.getParameter("email");
String password = request.getParameter("password");
String role = request.getParameter("role");

try {
    Class.forName("org.mariadb.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mariadb://localhost:3306/collegeconnect",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM users WHERE email=? AND password=? AND role=? AND status='approved'"
    );
    ps.setString(1, email);
    ps.setString(2, password);
    ps.setString(3, role);

    ResultSet rs = ps.executeQuery();

    if (rs.next()) {

        // ? fresh session
        session.invalidate();
        session = request.getSession(true);

        session.setAttribute("email", email);
        session.setAttribute("role", role);

        // ? role-based redirect
        if ("admin".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/admin_dash.jsp");
        } else if ("student".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/student_dash.jsp");
        } else if ("recruiter".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/recruiter_dash.jsp");
        } else if ("college".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/college_dash.jsp");
        }

    } else {
        // ? invalid login
        response.sendRedirect("login.jsp?error=invalid");
    }

} catch (Exception e) {
    e.printStackTrace();
}
%>
