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
        e.printStackTrace();
        response.sendRedirect(request.getContextPath() + "/incidents");
        return;
    }

    if (incident == null) {
        response.sendRedirect(request.getContextPath() + "/incidents");
        return;
    }

    String status = incident.getStatus();
    String statusClass = "incident-status-pending";

    if ("VERIFIED".equals(status)) {
        statusClass = "incident-status-verified";
    } else if ("IN_PROGRESS".equals(status)) {
        statusClass = "incident-status-progress";
    } else if ("RESOLVED".equals(status)) {
        statusClass = "incident-status-resolved";
    } else if ("REJECTED".equals(status)) {
        statusClass = "incident-status-rejected";
    }
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="topbar">
            <div class="topbar-title">
                Incident Details
            </div>

            <div class="topbar-user">
                Citizen Portal
            </div>
        </div>

        <div class="incident-details-card">

            <div class="incident-header">
                <div>
                    <h2><%= incident.getTitle() %></h2>
                    <p>Report ID: <%= incident.getReportId() %></p>
                </div>

                <span class="incident-status <%= statusClass %>">
                    <%= status %>
                </span>
            </div>

            <div class="incident-description">
                <h4>Description</h4>
                <p><%= incident.getDescription() %></p>
            </div>

            <div class="incident-grid">

                <div class="incident-info-box">
                    <label>Location</label>
                    <span><%= incident.getLocation() %></span>
                </div>

                <div class="incident-info-box">
                    <label>Report Date</label>
                    <span><%= incident.getReportDate() %></span>
                </div>

                <div class="incident-info-box">
                    <label>Latitude</label>
                    <span><%= incident.getLatitude() %></span>
                </div>

                <div class="incident-info-box">
                    <label>Longitude</label>
                    <span><%= incident.getLongitude() %></span>
                </div>

            </div>

            <div class="incident-image-section">
                <h4>Incident Image</h4>

                <%
                    if (incident.getImagePath() != null
                            && !incident.getImagePath().trim().isEmpty()) {
                %>

                    <img src="<%= request.getContextPath() %>/<%= incident.getImagePath() %>"
                         alt="Incident Image"
                         class="incident-image">

                <% } else { %>

                    <div class="no-image-box">
                        No image uploaded.
                    </div>

                <% } %>
            </div>

            <div class="incident-actions">
                <a href="<%= request.getContextPath() %>/incidents"
                   class="modern-btn">
                    Back to My Reports
                </a>
            </div>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>