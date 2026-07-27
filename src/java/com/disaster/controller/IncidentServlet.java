package com.disaster.controller;

import com.disaster.dao.IncidentDAO;
import com.disaster.model.Incident;
import com.disaster.model.User;

import java.io.File;
import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/incidents")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 1024 * 1024 * 5,
        maxRequestSize = 1024 * 1024 * 10
)
public class IncidentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private IncidentDAO incidentDAO;

    @Override
    public void init() {
        incidentDAO = new IncidentDAO();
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

        List<Incident> incidentList;

        if ("CITIZEN".equals(user.getRole())) {
            incidentList = incidentDAO.getIncidentsByUserId(user.getUserId());

            request.setAttribute("incidentList", incidentList);

            request.getRequestDispatcher("/citizen/incidents/my-reports.jsp")
                    .forward(request, response);
        } else {
            incidentList = incidentDAO.getAllIncidents();

            request.setAttribute("incidentList", incidentList);

            request.getRequestDispatcher("/admin/incidents/list.jsp")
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

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            deleteIncident(request, response, user);
            return;
        }

        if ("updateStatus".equals(action)) {

            if (!"ADMIN".equals(user.getRole())
                    && !"OFFICER".equals(user.getRole())) {

                response.sendRedirect(request.getContextPath() + "/error/403.jsp");
                return;
            }

            updateIncidentStatus(request, response);
            return;
        }

        if (!"CITIZEN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/error/403.jsp");
            return;
        }

        addIncident(request, response);
    }

    private void addIncident(HttpServletRequest request,
                             HttpServletResponse response)
            throws IOException, ServletException {

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("loggedUser");

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String location = request.getParameter("location");

        double latitude = 0.0;
        double longitude = 0.0;

        String latitudeValue = request.getParameter("latitude");
        String longitudeValue = request.getParameter("longitude");

        if (latitudeValue != null && !latitudeValue.trim().isEmpty()) {
            latitude = Double.parseDouble(latitudeValue);
        }

        if (longitudeValue != null && !longitudeValue.trim().isEmpty()) {
            longitude = Double.parseDouble(longitudeValue);
        }

        String imagePath = null;

        Part imagePart = request.getPart("image");

        if (imagePart != null && imagePart.getSize() > 0) {

            String submittedFileName = imagePart.getSubmittedFileName();

            String fileExtension = "";
            int dotIndex = submittedFileName.lastIndexOf(".");

            if (dotIndex > 0) {
                fileExtension = submittedFileName.substring(dotIndex);
            }

            String fileName = "incident_" + System.currentTimeMillis() + fileExtension;

            String uploadPath = getServletContext().getRealPath("")
                    + File.separator + "uploads"
                    + File.separator + "incidents";

            File uploadDir = new File(uploadPath);

            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            imagePart.write(uploadPath + File.separator + fileName);

            imagePath = "uploads/incidents/" + fileName;
        }

        Incident incident = new Incident();

        incident.setUserId(user.getUserId());
        incident.setTitle(title);
        incident.setDescription(description);
        incident.setLocation(location);
        incident.setLatitude(latitude);
        incident.setLongitude(longitude);
        incident.setStatus("PENDING");
        incident.setImagePath(imagePath);

        boolean success = incidentDAO.addIncident(incident);

        if (success) {
            request.getSession().setAttribute(
                    "successMessage",
                    "Incident report submitted successfully.");
        } else {
            request.getSession().setAttribute(
                    "errorMessage",
                    "Failed to submit incident report.");
        }

        response.sendRedirect(request.getContextPath() + "/incidents");
    }

    private void updateIncidentStatus(HttpServletRequest request,
                                      HttpServletResponse response)
            throws IOException {

        try {
            int reportId = Integer.parseInt(request.getParameter("reportId"));
            String status = request.getParameter("status");

            boolean success =
                    incidentDAO.updateIncidentStatus(reportId, status);

            if (success) {
                request.getSession().setAttribute(
                        "successMessage",
                        "Incident status updated successfully.");
            } else {
                request.getSession().setAttribute(
                        "errorMessage",
                        "Failed to update incident status.");
            }

        } catch (Exception e) {
            e.printStackTrace();

            request.getSession().setAttribute(
                    "errorMessage",
                    "Invalid incident status update.");
        }

        response.sendRedirect(request.getContextPath() + "/incidents");
    }

    private void deleteIncident(HttpServletRequest request,
                                HttpServletResponse response,
                                User user)
            throws IOException {

        try {
            int reportId = Integer.parseInt(request.getParameter("reportId"));

            Incident incident = incidentDAO.getIncidentById(reportId);

            if (incident == null) {
                request.getSession().setAttribute(
                        "errorMessage",
                        "Incident report not found.");

                response.sendRedirect(request.getContextPath() + "/incidents");
                return;
            }

            if ("CITIZEN".equals(user.getRole())
                    && incident.getUserId() != user.getUserId()) {

                response.sendRedirect(request.getContextPath() + "/error/403.jsp");
                return;
            }

            boolean success = incidentDAO.deleteIncident(reportId);

            if (success) {
                request.getSession().setAttribute(
                        "successMessage",
                        "Incident report deleted successfully.");
            } else {
                request.getSession().setAttribute(
                        "errorMessage",
                        "Failed to delete incident report.");
            }

        } catch (Exception e) {
            e.printStackTrace();

            request.getSession().setAttribute(
                    "errorMessage",
                    "Invalid incident report ID.");
        }

        response.sendRedirect(request.getContextPath() + "/incidents");
    }
}