package com.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class ApplyJob extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Not logged in
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String job = request.getParameter("job");

        // TEMP: no DB yet (safe for now)
        session.setAttribute("appliedJob", job);

        response.sendRedirect("student_applications.jsp");
    }
}
