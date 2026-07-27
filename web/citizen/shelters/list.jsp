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

        <div class="topbar">
            <div class="topbar-title">
                Safe Shelters
            </div>

            <div class="topbar-user">
                Citizen Portal
            </div>
        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="content-card">

            <h3>Available Emergency Shelters</h3>

            <br>

            <table class="dashboard-table">

                <tr>
                    <th>Shelter Name</th>
                    <th>Address</th>
                    <th>District</th>
                    <th>Capacity</th>
                    <th>Available Space</th>
                    <th>Contact Number</th>
                </tr>

                <% if (shelterList != null && !shelterList.isEmpty()) { %>

                    <% for (Shelter shelter : shelterList) { %>

                    <tr>
                        <td><%= shelter.getShelterName() %></td>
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
                        <td colspan="6" style="text-align:center;">
                            No shelters available.
                        </td>
                    </tr>

                <% } %>

            </table>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>