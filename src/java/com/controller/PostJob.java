package com.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class PostJob extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Security check
        if (session == null || session.getAttribute("role") == null ||
            !"recruiter".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // Read form data
        String jobRole = request.getParameter("jobRole");
        String course = request.getParameter("course");
        String skills = request.getParameter("skills");
        String salary = request.getParameter("salary");
        String location = request.getParameter("location");
        String type = request.getParameter("type");

        // TEMP storage (DB later)
        session.setAttribute("postedJob", jobRole);

        // Redirect to recruiter job list
        response.sendRedirect(request.getContextPath() + "/recruiter_jobs.jsp");
    }
}
