package com.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CompanyJobs")
public class CompanyJobs extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Company / Job info coming from button
        String companyName = request.getParameter("company");

        if (companyName == null || companyName.trim().equals("")) {
            companyName = "Company Dashboard";
        }

        // Send data to JSP
        request.setAttribute("companyName", companyName);

        // Forward to company login/dashboard page
        request.getRequestDispatcher("login.jsp")
               .forward(request, response);
    }
}
