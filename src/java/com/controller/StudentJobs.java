package com.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/StudentJobs")
public class StudentJobs extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Job name coming from View Job button
        String jobName = request.getParameter("job");

        // Safety check (important)
        if (jobName == null || jobName.trim().equals("")) {
            jobName = "Job Details";
        }

        // Pass data to JSP
        request.setAttribute("jobName", jobName);

        // Forward to job details page
        request.getRequestDispatcher("job_details.jsp")
               .forward(request, response);
    }
}
