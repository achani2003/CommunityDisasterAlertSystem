<%@page import="com.disaster.model.User"%>
<%@page import="java.util.List"%>
<%@page import="com.disaster.model.Shelter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    List<Shelter> shelterList =
            (List<Shelter>) request.getAttribute("shelterList");
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">
            <div>
                <h1>Shelter Management</h1>
                <p>View available emergency shelters</p>
            </div>
        </div>

        <div class="modern-table-card">

            <div class="table-header">
                <h3>Emergency Shelter Directory</h3>
                <span>Total Shelters: <%= shelterList != null ? shelterList.size() : 0 %></span>
            </div>

            <table class="modern-table">

                <tr>
                    <th>ID</th>
                    <th>Shelter Name</th>
                    <th>Address</th>
                    <th>District</th>
                    <th>Capacity</th>
                    <th>Available Space</th>
                    <th>Contact</th>
                </tr>

                <% if (shelterList != null && !shelterList.isEmpty()) { %>

                    <% for (Shelter shelter : shelterList) { %>

                    <tr>
                        <td>#<%= shelter.getShelterId() %></td>
                        <td><strong><%= shelter.getShelterName() %></strong></td>
                        <td><%= shelter.getAddress() %></td>
                        <td><%= shelter.getDistrict() %></td>
                        <td><%= shelter.getCapacity() %></td>
                        <td>
                            <span class="badge badge-success">
                                <%= shelter.getAvailableSpace() %>
                            </span>
                        </td>
                        <td><%= shelter.getContactNumber() %></td>
                    </tr>

                    <% } %>

                <% } else { %>

                    <tr>
                        <td colspan="7" class="empty-row">
                            No shelters found.
                        </td>
                    </tr>

                <% } %>

            </table>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>