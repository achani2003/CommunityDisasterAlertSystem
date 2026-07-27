package com.disaster.controller;

import com.disaster.dao.AlertDAO;
import com.disaster.dao.ContactDAO;
import com.disaster.dao.IncidentDAO;
import com.disaster.dao.ShelterDAO;
import com.disaster.model.User;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private IncidentDAO incidentDAO;
    private AlertDAO alertDAO;
    private ShelterDAO shelterDAO;
    private ContactDAO contactDAO;

    @Override
    public void init() {
        incidentDAO = new IncidentDAO();
        alertDAO = new AlertDAO();
        shelterDAO = new ShelterDAO();
        contactDAO = new ContactDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedUser");

        if ("CITIZEN".equalsIgnoreCase(user.getRole())) {

            int activeAlerts = alertDAO.getTotalAlerts();
            int myReports = incidentDAO.countIncidentsByUserId(user.getUserId());
            int availableShelters = shelterDAO.getTotalShelters();
            int emergencyContacts = contactDAO.getAllContacts().size();

            request.setAttribute("activeAlerts", activeAlerts);
            request.setAttribute("myReports", myReports);
            request.setAttribute("availableShelters", availableShelters);
            request.setAttribute("emergencyContacts", emergencyContacts);

            request.getRequestDispatcher("/citizen/dashboard.jsp")
                    .forward(request, response);
            return;
        }

        if ("ADMIN".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
            return;
        }

        if ("OFFICER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/officer/dashboard.jsp");
            return;
        }

        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
    }
}