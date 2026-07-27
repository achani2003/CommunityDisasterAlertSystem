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
                <h1>Alert Details</h1>
                <p>Full disaster alert information</p>
            </div>
        </div>

        <div class="alert-details-card">

            <div class="alert-header">
                <h2><%= alert.getTitle() %></h2>

                <span class="severity-badge">
                    <%= alert.getSeverity() %>
                </span>
            </div>

            <div class="alert-description">
                <h4>Description</h4>
                <p><%= alert.getDescription() %></p>
            </div>

            <div class="alert-grid">

                <div class="info-box">
                    <label>Alert ID</label>
                    <span><%= alert.getAlertId() %></span>
                </div>

                <div class="info-box">
                    <label>Disaster Type</label>
                    <span><%= alert.getDisasterType() %></span>
                </div>

                <div class="info-box">
                    <label>Location</label>
                    <span><%= alert.getLocation() %></span>
                </div>

                <div class="info-box">
                    <label>Status</label>
                    <span><%= alert.getStatus() %></span>
                </div>

                <div class="info-box">
                    <label>Created By</label>
                    <span><%= alert.getCreatedBy() %></span>
                </div>

                <div class="info-box">
                    <label>Created At</label>
                    <span><%= alert.getCreatedAt() %></span>
                </div>

            </div>

            <div class="alert-actions">
                <a href="<%= request.getContextPath() %>/admin/alerts/edit.jsp?id=<%= alert.getAlertId() %>"
                   class="cancel-btn">
                    Edit Alert
                </a>

                <a href="<%= request.getContextPath() %>/alerts"
                   class="save-btn">
                    Back to Alert List
                </a>
            </div>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>