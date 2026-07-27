<%@page import="com.disaster.model.User"%>
<%@page import="java.util.List"%>
<%@page import="com.disaster.model.Report"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    List<Report> reportList =
            (List<Report>) request.getAttribute("reportList");
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">
            <div>
                <h1>Incident Status Report</h1>
                <p>Incident report statistics by status</p>
            </div>

            <button onclick="window.print()" class="save-btn">
                Print Report
            </button>
        </div>

        <div class="modern-table-card">

            <div class="table-header">
                <h3>Incident Report Summary</h3>

                <div>
                    <a href="<%= request.getContextPath() %>/reports?type=users"
                       class="action-btn view-btn">
                        User Reports
                    </a>

                    <a href="<%= request.getContextPath() %>/reports?type=alerts"
                       class="action-btn edit-btn">
                        Alert Reports
                    </a>
                </div>
            </div>

            <table class="modern-table">
                <tr>
                    <th>Incident Status</th>
                    <th>Total Count</th>
                </tr>

                <% if (reportList != null && !reportList.isEmpty()) { %>

                    <% for (Report report : reportList) { %>

                    <tr>
                        <td>
                            <span class="badge badge-primary">
                                <%= report.getName() %>
                            </span>
                        </td>

                        <td>
                            <strong><%= report.getCount() %></strong>
                        </td>
                    </tr>

                    <% } %>

                <% } else { %>

                    <tr>
                        <td colspan="2" class="empty-row">
                            No incident report data found.
                        </td>
                    </tr>

                <% } %>
            </table>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>