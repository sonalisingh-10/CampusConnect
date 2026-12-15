<%@ page import="java.sql.*" %>
<%
try {
    Class.forName("org.mariadb.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mariadb://localhost:3306/collegeconnect",
        "root",
        ""
    );
    out.println("MARIA DB CONNECTED SUCCESSFULLY");
} catch(Exception e) {
    out.println(e);
}
%>
