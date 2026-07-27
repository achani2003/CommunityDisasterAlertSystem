<%@page import="com.disaster.model.User"%>
<%@page import="com.disaster.dao.AlertDAO"%>
<%@page import="com.disaster.model.Alert"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    String id = request.getParameter("id");
    Alert alert = null;

    try {
        if (id != null && !id.trim().equals("")) {
            AlertDAO alertDAO = new AlertDAO();
            alert = alertDAO.getAlertById(Integer.parseInt(id));
        }
    } catch (Exception e) {
        response.sendRedirect(request.getContextPath() + "/alerts");
        return;
    }

    if (alert == null) {
        response.sendRedirect(request.getContextPath() + "/alerts");
        return;
    }
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">
            <div>
                <h1>Edit Disaster Alert</h1>
                <p>Update disaster warning information</p>
            </div>
        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="modern-form-card">

            <form action="<%= request.getContextPath() %>/alerts" method="post">

                <input type="hidden" name="action" value="update">
                <input type="hidden" name="alertId" value="<%= alert.getAlertId() %>">

                <div class="form-group">
                    <label>Alert Title</label>
                    <input type="text" name="title" class="form-control"
                           value="<%= alert.getTitle() %>" required>
                </div>

                <div class="form-group">
                    <label>Description</label>
                    <textarea name="description" class="form-control" rows="5" required><%= alert.getDescription() %></textarea>
                </div>

                <div class="form-grid">

                    <div class="form-group">
                        <label>Disaster Type</label>
                        <select name="disasterType" class="form-control">
                            <option value="FLOOD" <%= "FLOOD".equals(alert.getDisasterType()) ? "selected" : "" %>>FLOOD</option>
                            <option value="LANDSLIDE" <%= "LANDSLIDE".equals(alert.getDisasterType()) ? "selected" : "" %>>LANDSLIDE</option>
                            <option value="FIRE" <%= "FIRE".equals(alert.getDisasterType()) ? "selected" : "" %>>FIRE</option>
                            <option value="TSUNAMI" <%= "TSUNAMI".equals(alert.getDisasterType()) ? "selected" : "" %>>TSUNAMI</option>
                            <option value="EARTHQUAKE" <%= "EARTHQUAKE".equals(alert.getDisasterType()) ? "selected" : "" %>>EARTHQUAKE</option>
                            <option value="STORM" <%= "STORM".equals(alert.getDisasterType()) ? "selected" : "" %>>STORM</option>
                            <option value="OTHER" <%= "OTHER".equals(alert.getDisasterType()) ? "selected" : "" %>>OTHER</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Severity</label>
                        <select name="severity" class="form-control">
                            <option value="LOW" <%= "LOW".equals(alert.getSeverity()) ? "selected" : "" %>>LOW</option>
                            <option value="MEDIUM" <%= "MEDIUM".equals(alert.getSeverity()) ? "selected" : "" %>>MEDIUM</option>
                            <option value="HIGH" <%= "HIGH".equals(alert.getSeverity()) ? "selected" : "" %>>HIGH</option>
                            <option value="CRITICAL" <%= "CRITICAL".equals(alert.getSeverity()) ? "selected" : "" %>>CRITICAL</option>
                        </select>
                    </div>

                </div>

                <div class="form-group">
                    <label>Location</label>
                    <input type="text" name="location" class="form-control"
                           value="<%= alert.getLocation() %>" required>
                </div>

                <div class="form-group">
                    <label>Status</label>
                    <select name="status" class="form-control">
                        <option value="ACTIVE" <%= "ACTIVE".equals(alert.getStatus()) ? "selected" : "" %>>ACTIVE</option>
                        <option value="EXPIRED" <%= "EXPIRED".equals(alert.getStatus()) ? "selected" : "" %>>EXPIRED</option>
                    </select>
                </div>

                <div class="form-actions">
                    <button type="submit" class="save-btn">Update Alert</button>

                    <a href="<%= request.getContextPath() %>/alerts" class="cancel-btn">
                        Cancel
                    </a>
                </div>

            </form>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>