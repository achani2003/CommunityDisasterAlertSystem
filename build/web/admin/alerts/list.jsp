<%@page import="com.disaster.model.User"%>
<%@page import="java.util.List"%>
<%@page import="com.disaster.model.Alert"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    List<Alert> alertList =
            (List<Alert>) request.getAttribute("alertList");
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">
            <div>
                <h1>Disaster Alert Management</h1>
                <p>Manage all disaster warnings and public alerts</p>
            </div>

            <a href="<%= request.getContextPath() %>/admin/alerts/add.jsp"
               class="modern-add-btn">
                + Add New Alert
            </a>
        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="modern-table-card">

            <div class="table-header">
                <h3>All Disaster Alerts</h3>
                <span>Total Alerts: <%= alertList != null ? alertList.size() : 0 %></span>
            </div>

            <table class="modern-table">

                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Type</th>
                    <th>Severity</th>
                    <th>Location</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>

                <% if (alertList != null && !alertList.isEmpty()) { %>

                    <% for (Alert alert : alertList) { %>

                    <tr>
                        <td>#<%= alert.getAlertId() %></td>
                        <td><%= alert.getTitle() %></td>
                        <td><span class="badge badge-primary"><%= alert.getDisasterType() %></span></td>
                        <td><span class="badge badge-danger"><%= alert.getSeverity() %></span></td>
                        <td><%= alert.getLocation() %></td>
                        <td><span class="badge badge-success"><%= alert.getStatus() %></span></td>

                        <td>
                            <a href="<%= request.getContextPath() %>/admin/alerts/view.jsp?id=<%= alert.getAlertId() %>"
                               class="action-btn view-btn">
                                View
                            </a>

                            <a href="<%= request.getContextPath() %>/admin/alerts/edit.jsp?id=<%= alert.getAlertId() %>"
                               class="action-btn edit-btn">
                                Edit
                            </a>

                            <form action="<%= request.getContextPath() %>/alerts"
                                  method="post"
                                  style="display:inline;"
                                  onsubmit="return confirm('Are you sure you want to delete this alert?');">

                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="alertId" value="<%= alert.getAlertId() %>">

                                <button type="submit"
                                        class="action-btn delete-btn">
                                    Delete
                                </button>

                            </form>
                        </td>
                    </tr>

                    <% } %>

                <% } else { %>

                    <tr>
                        <td colspan="7" class="empty-row">
                            No alerts found.
                        </td>
                    </tr>

                <% } %>

            </table>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>