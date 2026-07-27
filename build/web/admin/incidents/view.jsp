<%@page import="com.disaster.model.User"%>
<%@page import="com.disaster.dao.IncidentDAO"%>
<%@page import="com.disaster.model.Incident"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    String id = request.getParameter("id");
    Incident incident = null;

    try {
        if (id != null && !id.trim().equals("")) {
            IncidentDAO incidentDAO = new IncidentDAO();
            incident = incidentDAO.getIncidentById(Integer.parseInt(id));
        }
    } catch (Exception e) {
        response.sendRedirect(request.getContextPath() + "/incidents");
        return;
    }

    if (incident == null) {
        response.sendRedirect(request.getContextPath() + "/incidents");
        return;
    }
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">
            <div>
                <h1>Incident Details</h1>
                <p>Administrator incident report information</p>
            </div>
        </div>

        <div class="incident-details-card">

            <div class="incident-header">
                <div>
                    <h2><%= incident.getTitle() %></h2>
                    <p>Report ID: <%= incident.getReportId() %></p>
                </div>

                <span class="incident-status incident-status-pending">
                    <%= incident.getStatus() %>
                </span>
            </div>

            <div class="incident-description">
                <h4>Description</h4>
                <p><%= incident.getDescription() %></p>
            </div>

            <div class="incident-grid">

                <div class="incident-info-box">
                    <label>User ID</label>
                    <span><%= incident.getUserId() %></span>
                </div>

                <div class="incident-info-box">
                    <label>Location</label>
                    <span><%= incident.getLocation() %></span>
                </div>

                <div class="incident-info-box">
                    <label>Latitude</label>
                    <span><%= incident.getLatitude() %></span>
                </div>

                <div class="incident-info-box">
                    <label>Longitude</label>
                    <span><%= incident.getLongitude() %></span>
                </div>

                <div class="incident-info-box">
                    <label>Report Date</label>
                    <span><%= incident.getReportDate() %></span>
                </div>

            </div>

            <div class="incident-map-section">
                <h4>Incident Location Map</h4>

                <% if (incident.getLatitude() != 0.0 && incident.getLongitude() != 0.0) { %>

                    <iframe
                        class="incident-map"
                        src="https://maps.google.com/maps?q=<%= incident.getLatitude() %>,<%= incident.getLongitude() %>&z=15&output=embed">
                    </iframe>

                    <br><br>

                    <a href="https://www.google.com/maps?q=<%= incident.getLatitude() %>,<%= incident.getLongitude() %>"
                       target="_blank"
                       class="view-map-btn">
                        Open in Google Maps
                    </a>

                <% } else { %>

                    <div class="no-image-box">
                        Location map not available.
                    </div>

                <% } %>
            </div>

            <div class="incident-image-section">
                <h4>Incident Image</h4>

                <% if (incident.getImagePath() != null
                        && !incident.getImagePath().trim().isEmpty()) { %>

                    <img src="<%= request.getContextPath() %>/<%= incident.getImagePath() %>"
                         class="incident-image"
                         alt="Incident Image">

                <% } else { %>

                    <div class="no-image-box">
                        No Image Uploaded
                    </div>

                <% } %>
            </div>

            <div class="incident-actions">

                <a href="<%= request.getContextPath() %>/admin/incidents/update-status.jsp?id=<%= incident.getReportId() %>"
                   class="cancel-btn">
                    Update Status
                </a>

                <a href="<%= request.getContextPath() %>/incidents"
                   class="save-btn">
                    Back to Incident List
                </a>

            </div>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>