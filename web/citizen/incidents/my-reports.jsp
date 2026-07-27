<%@page import="com.disaster.model.User"%>
<%@page import="java.util.List"%>
<%@page import="com.disaster.model.Incident"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    List<Incident> incidentList =
            (List<Incident>) request.getAttribute("incidentList");
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="topbar">
            <div class="topbar-title">
                My Incident Reports
            </div>

            <div class="topbar-user">
                Citizen Portal
            </div>
        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="content-card">

            <h3>Submitted Incident Reports</h3>

            <br>

            <a href="<%= request.getContextPath() %>/citizen/incidents/report.jsp"
               class="btn btn-success">
                Report New Incident
            </a>

            <br><br>

            <table class="dashboard-table">

                <tr>
                    <th>Report ID</th>
                    <th>Title</th>
                    <th>Location</th>
                    <th>Status</th>
                    <th>Report Date</th>
                    <th>Action</th>
                </tr>

                <% if (incidentList != null && !incidentList.isEmpty()) { %>

                    <% for (Incident incident : incidentList) { %>

                        <tr>
                            <td><%= incident.getReportId() %></td>
                            <td><%= incident.getTitle() %></td>
                            <td><%= incident.getLocation() %></td>

                            <td>
                                <span class="badge badge-warning">
                                    <%= incident.getStatus() %>
                                </span>
                            </td>

                            <td><%= incident.getReportDate() %></td>

                            <td>
                                <a href="<%= request.getContextPath() %>/citizen/incidents/details.jsp?id=<%= incident.getReportId() %>"
                                   class="dashboard-btn btn-view">
                                    View
                                </a>

                                <form action="<%= request.getContextPath() %>/incidents"
                                      method="post"
                                      style="display:inline;"
                                      onsubmit="return confirm('Are you sure you want to delete this incident report?');">

                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="reportId" value="<%= incident.getReportId() %>">

                                    <button type="submit"
                                            class="dashboard-btn delete-btn">
                                        Delete
                                    </button>

                                </form>
                            </td>
                        </tr>

                    <% } %>

                <% } else { %>

                    <tr>
                        <td colspan="6" style="text-align:center;">
                            No incident reports submitted yet.
                        </td>
                    </tr>

                <% } %>

            </table>

        </div>

    </div>

</div>

<style>
    .delete-btn {
        background: #dc3545;
        color: white;
        border: none;
        cursor: pointer;
    }
</style>

<%@ include file="/includes/footer.jsp" %>