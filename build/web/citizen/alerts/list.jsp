<%@page import="com.disaster.model.User"%>
<%@page import="java.util.List"%>
<%@page import="com.disaster.model.Alert"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    List<Alert> alertList =
            (List<Alert>) request.getAttribute("alertList");
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="topbar">
            <div class="topbar-title">
                Disaster Alerts
            </div>

            <div class="topbar-user">
                Citizen Portal
            </div>
        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="content-card">

            <h3>Active Disaster Alerts</h3>

            <br>

            <table class="dashboard-table">

                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Disaster Type</th>
                    <th>Severity</th>
                    <th>Location</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>

                <% if (alertList != null && !alertList.isEmpty()) { %>

                    <% for (Alert alert : alertList) { %>

                    <tr>
                        <td><%= alert.getAlertId() %></td>
                        <td><%= alert.getTitle() %></td>
                        <td><%= alert.getDisasterType() %></td>

                        <td>
                            <span class="badge badge-danger">
                                <%= alert.getSeverity() %>
                            </span>
                        </td>

                        <td><%= alert.getLocation() %></td>

                        <td>
                            <span class="badge badge-success">
                                <%= alert.getStatus() %>
                            </span>
                        </td>

                        <td>
                            <a href="<%= request.getContextPath() %>/citizen/alerts/details.jsp?id=<%= alert.getAlertId() %>"
                               class="dashboard-btn btn-view">
                                View
                            </a>
                        </td>
                    </tr>

                    <% } %>

                <% } else { %>

                    <tr>
                        <td colspan="7" style="text-align:center;">
                            No disaster alerts available.
                        </td>
                    </tr>

                <% } %>

            </table>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>