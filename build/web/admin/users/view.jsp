<%@page import="com.disaster.dao.UserDAO"%>
<%@page import="com.disaster.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    String id = request.getParameter("id");
    User user = null;

    try {
        if (id != null && !id.trim().equals("")) {
            UserDAO userDAO = new UserDAO();
            user = userDAO.getUserById(Integer.parseInt(id));
        }
    } catch (Exception e) {
        response.sendRedirect(request.getContextPath() + "/users");
        return;
    }

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/users");
        return;
    }
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="profile-topbar">
            <div>
                <h2>View User</h2>
                <p>Administrator user account details</p>
            </div>

            <div class="profile-user-badge">
                <span><%= user.getFullName().substring(0, 1).toUpperCase() %></span>
                <div>
                    <b><%= user.getFullName() %></b>
                    <small><%= user.getRole() %></small>
                </div>
            </div>
        </div>

        <div class="profile-grid">

            <div class="profile-card account-card">

                <div class="avatar-box">
                    <div class="avatar-circle">
                        <%= user.getFullName().substring(0, 1).toUpperCase() %>
                    </div>

                    <h3><%= user.getFullName() %></h3>
                    <p><%= user.getEmail() %></p>
                </div>

                <div class="account-info">

                    <div class="info-row">
                        <span>User ID</span>
                        <b><%= user.getUserId() %></b>
                    </div>

                    <div class="info-row">
                        <span>Role</span>
                        <b><%= user.getRole() %></b>
                    </div>

                    <div class="info-row">
                        <span>Status</span>
                        <b class="status-active"><%= user.getStatus() %></b>
                    </div>

                    <div class="info-row">
                        <span>Created Date</span>
                        <b><%= user.getCreatedAt() %></b>
                    </div>

                </div>

            </div>

            <div class="profile-card main-profile-card">

                <div class="profile-card-header">
                    <h3>Contact Information</h3>
                    <p>User personal and contact details</p>
                </div>

                <div class="account-info">

                    <div class="info-row">
                        <span>Full Name</span>
                        <b><%= user.getFullName() %></b>
                    </div>

                    <div class="info-row">
                        <span>Email Address</span>
                        <b><%= user.getEmail() %></b>
                    </div>

                    <div class="info-row">
                        <span>Phone Number</span>
                        <b><%= user.getPhone() %></b>
                    </div>

                    <div class="info-row">
                        <span>Address</span>
                        <b><%= user.getAddress() %></b>
                    </div>

                </div>

                <div class="form-actions">
                    <a href="<%= request.getContextPath() %>/admin/users/edit.jsp?id=<%= user.getUserId() %>"
                       class="cancel-btn">
                        Edit User
                    </a>

                    <a href="<%= request.getContextPath() %>/users"
                       class="save-btn">
                        Back to User List
                    </a>
                </div>

            </div>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>