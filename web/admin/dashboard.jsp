<%@page import="com.disaster.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    String fullName = loggedUser.getFullName() == null
            ? "Admin"
            : loggedUser.getFullName();

    Object totalUsers = request.getAttribute("totalUsers");
    Object activeAlerts = request.getAttribute("activeAlerts");
    Object incidentReports = request.getAttribute("incidentReports");
    Object availableShelters = request.getAttribute("availableShelters");

    if (totalUsers == null) totalUsers = 0;
    if (activeAlerts == null) activeAlerts = 0;
    if (incidentReports == null) incidentReports = 0;
    if (availableShelters == null) availableShelters = 0;
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="admin-hero">
            <div>
                <h1>Admin Dashboard</h1>
                <p>Welcome back, <b><%= fullName %></b>. Manage disaster alerts and system operations.</p>
            </div>

            <div class="admin-role-badge">
                ADMIN
            </div>
        </div>

        <div class="admin-stats-grid">

            <div class="admin-stat-card stat-blue">
                <span>Total Users</span>
                <h2><%= totalUsers %></h2>
                <p>Registered system users</p>
            </div>

            <div class="admin-stat-card stat-red">
                <span>Active Alerts</span>
                <h2><%= activeAlerts %></h2>
                <p>Currently active warnings</p>
            </div>

            <div class="admin-stat-card stat-orange">
                <span>Incident Reports</span>
                <h2><%= incidentReports %></h2>
                <p>Submitted citizen reports</p>
            </div>

            <div class="admin-stat-card stat-green">
                <span>Available Shelters</span>
                <h2><%= availableShelters %></h2>
                <p>Emergency shelter locations</p>
            </div>

        </div>

        <div class="admin-grid">

            <div class="admin-card">
                <h3>Quick Actions</h3>
                <p class="card-subtitle">Frequently used admin tasks</p>

                <div class="quick-action-grid">
                    <a href="<%= request.getContextPath() %>/users" class="quick-action">
                        <b>Manage Users</b>
                        <span>Create, update and control accounts</span>
                    </a>

                    <a href="<%= request.getContextPath() %>/alerts" class="quick-action">
                        <b>Manage Alerts</b>
                        <span>Add and update disaster warnings</span>
                    </a>

                    <a href="<%= request.getContextPath() %>/incidents" class="quick-action">
                        <b>View Incidents</b>
                        <span>Monitor citizen incident reports</span>
                    </a>

                    <a href="<%= request.getContextPath() %>/reports" class="quick-action">
                        <b>Reports</b>
                        <span>View system summaries</span>
                    </a>
                </div>
            </div>

            <div class="admin-card system-card">
                <h3>System Overview</h3>
                <p>
                    Community Disaster Alert System allows administrators to manage users,
                    disaster alerts, emergency shelters, emergency contacts and reports.
                </p>

                <div class="system-status">
                    <span></span>
                    System Running Normally
                </div>
            </div>

        </div>

        <div class="admin-card">
            <h3>Recent Activities</h3>
            <p class="card-subtitle">Latest system updates</p>

            <div class="activity-list">

                <div class="activity-item">
                    <div class="activity-date">2026-06-08</div>
                    <div class="activity-text">Heavy Rain Warning Alert Added</div>
                </div>

                <div class="activity-item">
                    <div class="activity-date">2026-06-08</div>
                    <div class="activity-text">New Citizen Registered</div>
                </div>

                <div class="activity-item">
                    <div class="activity-date">2026-06-07</div>
                    <div class="activity-text">Shelter Information Updated</div>
                </div>

            </div>
        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>