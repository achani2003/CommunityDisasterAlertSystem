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
                <p>Manage emergency shelters and accommodation centers</p>
            </div>

            <a href="<%= request.getContextPath() %>/admin/shelters/add.jsp"
               class="modern-add-btn">
                + Add Shelter
            </a>
        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="modern-table-card">

            <div class="table-header">
                <h3>Emergency Shelter Directory</h3>
                <span>Total Shelters: <%= shelterList != null ? shelterList.size() : 0 %></span>
            </div>

            <table class="modern-table">

                <tr>
                    <th>ID</th>
                    <th>Shelter Name</th>
                    <th>District</th>
                    <th>Capacity</th>
                    <th>Available Space</th>
                    <th>Contact</th>
                    <th>Actions</th>
                </tr>

                <% if (shelterList != null && !shelterList.isEmpty()) { %>

                    <% for (Shelter shelter : shelterList) { %>

                    <tr>
                        <td>#<%= shelter.getShelterId() %></td>
                        <td><strong><%= shelter.getShelterName() %></strong></td>
                        <td><%= shelter.getDistrict() %></td>
                        <td><%= shelter.getCapacity() %></td>
                        <td>
                            <span class="badge badge-success">
                                <%= shelter.getAvailableSpace() %>
                            </span>
                        </td>
                        <td><%= shelter.getContactNumber() %></td>

                        <td>
                            <a href="<%= request.getContextPath() %>/admin/shelters/view.jsp?id=<%= shelter.getShelterId() %>"
                               class="action-btn view-btn">
                                View
                            </a>

                            <a href="<%= request.getContextPath() %>/admin/shelters/edit.jsp?id=<%= shelter.getShelterId() %>"
                               class="action-btn edit-btn">
                                Edit
                            </a>

                            <form action="<%= request.getContextPath() %>/shelters"
                                  method="post"
                                  style="display:inline;"
                                  onsubmit="return confirm('Are you sure you want to delete this shelter?');">

                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="shelterId" value="<%= shelter.getShelterId() %>">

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
                            No shelters found.
                        </td>
                    </tr>

                <% } %>

            </table>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>