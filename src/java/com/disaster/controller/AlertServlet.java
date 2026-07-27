package com.disaster.controller;

import com.disaster.dao.AlertDAO;
import com.disaster.model.Alert;
import com.disaster.model.User;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/alerts")
public class AlertServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private AlertDAO alertDAO;

    @Override
    public void init() {
        alertDAO = new AlertDAO();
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

        try {
            List<Alert> alertList = alertDAO.getAllAlerts();
            request.setAttribute("alertList", alertList);

            String role = user.getRole();

            if ("ADMIN".equals(role)) {
                request.getRequestDispatcher("/admin/alerts/list.jsp")
                        .forward(request, response);

            } else if ("CITIZEN".equals(role)) {
                request.getRequestDispatcher("/citizen/alerts/list.jsp")
                        .forward(request, response);

            } else if ("OFFICER".equals(role)) {
                request.getRequestDispatcher("/citizen/alerts/list.jsp")
                        .forward(request, response);

            } else {
                response.sendRedirect(request.getContextPath() + "/error/403.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Unable to load alerts.");
            request.getRequestDispatcher("/error/500.jsp")
                    .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedUser");

        if (!"ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/error/403.jsp");
            return;
        }

        String action = request.getParameter("action");

        try {
            if ("update".equals(action)) {
                updateAlert(request, response);
            } else if ("delete".equals(action)) {
                deleteAlert(request, response);
            } else {
                addAlert(request, response, user);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Alert operation failed.");
            response.sendRedirect(request.getContextPath() + "/alerts");
        }
    }

    private void addAlert(HttpServletRequest request,
                          HttpServletResponse response,
                          User user)
            throws IOException, ServletException {

        Alert alert = new Alert();

        alert.setTitle(request.getParameter("title"));
        alert.setDescription(request.getParameter("description"));
        alert.setDisasterType(request.getParameter("disasterType"));
        alert.setSeverity(request.getParameter("severity"));
        alert.setLocation(request.getParameter("location"));
        alert.setCreatedBy(user.getUserId());

        boolean success = alertDAO.addAlert(alert);

        if (success) {
            request.getSession().setAttribute("successMessage", "Alert added successfully.");
            response.sendRedirect(request.getContextPath() + "/alerts");
        } else {
            request.setAttribute("errorMessage", "Failed to save alert.");
            request.getRequestDispatcher("/admin/alerts/add.jsp")
                    .forward(request, response);
        }
    }

    private void updateAlert(HttpServletRequest request,
                             HttpServletResponse response)
            throws IOException, ServletException {

        Alert alert = new Alert();

        alert.setAlertId(Integer.parseInt(request.getParameter("alertId")));
        alert.setTitle(request.getParameter("title"));
        alert.setDescription(request.getParameter("description"));
        alert.setDisasterType(request.getParameter("disasterType"));
        alert.setSeverity(request.getParameter("severity"));
        alert.setLocation(request.getParameter("location"));
        alert.setStatus(request.getParameter("status"));

        boolean success = alertDAO.updateAlert(alert);

        if (success) {
            request.getSession().setAttribute("successMessage", "Alert updated successfully.");
            response.sendRedirect(request.getContextPath() + "/alerts");
        } else {
            request.setAttribute("errorMessage", "Failed to update alert.");
            request.getRequestDispatcher("/admin/alerts/edit.jsp")
                    .forward(request, response);
        }
    }

    private void deleteAlert(HttpServletRequest request,
                             HttpServletResponse response)
            throws IOException {

        int alertId = Integer.parseInt(request.getParameter("alertId"));

        boolean success = alertDAO.deleteAlert(alertId);

        if (success) {
            request.getSession().setAttribute("successMessage", "Alert deleted successfully.");
        } else {
            request.getSession().setAttribute("errorMessage", "Failed to delete alert.");
        }

        response.sendRedirect(request.getContextPath() + "/alerts");
    }
}