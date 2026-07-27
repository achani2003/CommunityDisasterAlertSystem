<%@page import="com.disaster.model.User"%>
<%@page import="java.util.List"%>
<%@page import="com.disaster.model.Incident"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if(loggedUser == null){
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

        <div class="page-header">

            <div>
                <h1>Incident Reports Management</h1>
                <p>Monitor and manage reported disaster incidents</p>
            </div>

        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="modern-table-card">

            <div class="table-header">

                <h3>All Incident Reports</h3>

                <span>
                    Total Reports:
                    <%= incidentList != null ? incidentList.size() : 0 %>
                </span>

            </div>

            <table class="modern-table">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Title</th>
                        <th>Location</th>
                        <th>Status</th>
                        <th>Report Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                <% if(incidentList != null && !incidentList.isEmpty()){ %>

                    <% for(Incident incident : incidentList){ %>

                    <tr>

                        <td>#<%= incident.getReportId() %></td>

                        <td>
                            <strong><%= incident.getTitle() %></strong>
                        </td>

                        <td><%= incident.getLocation() %></td>

                        <td>

                            <%
                                String statusClass = "badge-warning";

                                if("VERIFIED".equals(incident.getStatus())){
                                    statusClass = "badge-primary";
                                }
                                else if("IN_PROGRESS".equals(incident.getStatus())){
                                    statusClass = "badge-info";
                                }
                                else if("RESOLVED".equals(incident.getStatus())){
                                    statusClass = "badge-success";
                                }
                                else if("REJECTED".equals(incident.getStatus())){
                                    statusClass = "badge-danger";
                                }
                            %>

                            <span class="badge <%= statusClass %>">
                                <%= incident.getStatus() %>
                            </span>

                        </td>

                        <td><%= incident.getReportDate() %></td>

                        <td>

                            <a href="<%= request.getContextPath() %>/admin/incidents/view.jsp?id=<%= incident.getReportId() %>"
                               class="action-btn view-btn">
                                View
                            </a>

                            <a href="<%= request.getContextPath() %>/admin/incidents/update-status.jsp?id=<%= incident.getReportId() %>"
                               class="action-btn edit-btn">
                                Update
                            </a>

                            <form action="<%= request.getContextPath() %>/incidents"
                                  method="post"
                                  style="display:inline;"
                                  onsubmit="return confirm('Are you sure you want to delete this incident report?');">

                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="reportId" value="<%= incident.getReportId() %>">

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
                        <td colspan="6" class="empty-row">
                            No incident reports found.
                        </td>
                    </tr>

                <% } %>

                </tbody>

            </table>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>