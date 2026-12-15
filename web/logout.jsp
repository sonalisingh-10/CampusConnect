<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Check if session exists and invalidate it
    if (session != null) {
        session.invalidate();
    }

    // Redirect user to login page
    response.sendRedirect("login.jsp");
%>
