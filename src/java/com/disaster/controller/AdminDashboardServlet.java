package com.disaster.controller;

import com.disaster.dao.AlertDAO;
import com.disaster.dao.IncidentDAO;
import com.disaster.dao.ShelterDAO;
import com.disaster.dao.UserDAO;
import com.disaster.model.User;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        User loggedUser =
                (User) request.getSession()
                        .getAttribute("loggedUser");

        if (loggedUser == null) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/auth/login.jsp");
            return;
        }

        try {

            UserDAO userDAO = new UserDAO();
            AlertDAO alertDAO = new AlertDAO();
            IncidentDAO incidentDAO = new IncidentDAO();
            ShelterDAO shelterDAO = new ShelterDAO();

            request.setAttribute(
                    "totalUsers",
                    userDAO.getTotalUsers());

            request.setAttribute(
                    "activeAlerts",
                    alertDAO.getTotalAlerts());

            request.setAttribute(
                    "incidentReports",
                    incidentDAO.getTotalIncidents());

            request.setAttribute(
                    "availableShelters",
                    shelterDAO.getTotalShelters());

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute("totalUsers", 0);
            request.setAttribute("activeAlerts", 0);
            request.setAttribute("incidentReports", 0);
            request.setAttribute("availableShelters", 0);
        }

        request.getRequestDispatcher(
                "/admin/dashboard.jsp")
                .forward(request, response);
    }
}