<%@page import="com.disaster.model.User"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if(loggedUser == null){
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    List<User> userList =
            (List<User>) request.getAttribute("userList");
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">

            <div>
                <h1>User Management</h1>
                <p>Manage system users and permissions</p>
            </div>

            <a href="${pageContext.request.contextPath}/admin/users/add.jsp"
               class="modern-add-btn">
                + Add New User
            </a>

        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="modern-table-card">

            <div class="table-header">
                <h3>Registered Users</h3>
                <span>
                    Total Users:
                    <%= userList != null ? userList.size() : 0 %>
                </span>
            </div>

            <table class="modern-table">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Role</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                <% if(userList != null && !userList.isEmpty()){ %>

                    <% for(User user : userList){ %>

                    <tr>

                        <td>#<%= user.getUserId() %></td>

                        <td>
                            <div class="user-info">

                                <div class="user-avatar">
                                    <%= user.getFullName().substring(0,1).toUpperCase() %>
                                </div>

                                <div>
                                    <strong><%= user.getFullName() %></strong>
                                </div>

                            </div>
                        </td>

                        <td><%= user.getEmail() %></td>

                        <td><%= user.getPhone() %></td>

                        <td>
                            <span class="role-badge">
                                <%= user.getRole() %>
                            </span>
                        </td>

                        <td>
                            <span class="status-badge">
                                <%= user.getStatus() %>
                            </span>
                        </td>

                        <td>

                            <a href="${pageContext.request.contextPath}/admin/users/view.jsp?id=<%= user.getUserId() %>"
                               class="action-btn view-btn">
                                View
                            </a>

                            <a href="${pageContext.request.contextPath}/admin/users/edit.jsp?id=<%= user.getUserId() %>"
                               class="action-btn edit-btn">
                                Edit
                            </a>

                            <form action="${pageContext.request.contextPath}/users"
                                  method="post"
                                  style="display:inline;"
                                  onsubmit="return confirm('Are you sure you want to delete this user?');">

                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="userId" value="<%= user.getUserId() %>">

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
                            No users found.
                        </td>
                    </tr>

                <% } %>

                </tbody>

            </table>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>