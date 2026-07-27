<%@page import="com.disaster.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    String fullName = loggedUser.getFullName() == null ? "" : loggedUser.getFullName();
    String email = loggedUser.getEmail() == null ? "" : loggedUser.getEmail();
    String phone = loggedUser.getPhone() == null ? "" : loggedUser.getPhone();
    String address = loggedUser.getAddress() == null ? "" : loggedUser.getAddress();
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="profile-topbar">
            <div>
                <h2>My Profile</h2>
                <p>Manage your personal account details</p>
            </div>

            <div class="profile-user-badge">
                <span><%= fullName.substring(0, 1).toUpperCase() %></span>
                <div>
                    <b><%= fullName %></b>
                    <small><%= loggedUser.getRole() %></small>
                </div>
            </div>
        </div>

        <% if (request.getAttribute("successMessage") != null) { %>
            <div class="alert-success">
                <%= request.getAttribute("successMessage") %>
            </div>
        <% } %>

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert-danger">
                <%= request.getAttribute("errorMessage") %>
            </div>
        <% } %>

        <div class="profile-grid">

            <div class="profile-card main-profile-card">

                <div class="profile-card-header">
                    <h3>Profile Information</h3>
                    <p>Update your name, email, phone number and address</p>
                </div>

                <form action="${pageContext.request.contextPath}/profile" method="post">

                    <input type="hidden"
                           name="userId"
                           value="<%= loggedUser.getUserId() %>">

                    <div class="form-row">
                        <div class="form-group">
                            <label>Full Name</label>
                            <input type="text"
                                   name="fullName"
                                   class="form-control"
                                   value="<%= fullName %>"
                                   required>
                        </div>

                        <div class="form-group">
                            <label>Email Address</label>
                            <input type="email"
                                   name="email"
                                   class="form-control"
                                   value="<%= email %>"
                                   required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Phone Number</label>
                        <input type="text"
                               name="phone"
                               class="form-control"
                               value="<%= phone %>"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Address</label>
                        <textarea name="address"
                                  class="form-control"
                                  rows="5"
                                  required><%= address %></textarea>
                    </div>

                    <button type="submit" class="profile-save-btn">
                        Update Profile
                    </button>

                </form>

            </div>

            <div class="profile-card account-card">

                <div class="avatar-box">
                    <div class="avatar-circle">
                        <%= fullName.substring(0, 1).toUpperCase() %>
                    </div>

                    <h3><%= fullName %></h3>
                    <p><%= email %></p>
                </div>

                <div class="account-info">

                    <div class="info-row">
                        <span>User ID</span>
                        <b><%= loggedUser.getUserId() %></b>
                    </div>

                    <div class="info-row">
                        <span>Role</span>
                        <b><%= loggedUser.getRole() %></b>
                    </div>

                    <div class="info-row">
                        <span>Status</span>
                        <b class="status-active"><%= loggedUser.getStatus() %></b>
                    </div>

                    <div class="info-row">
                        <span>Created Date</span>
                        <b><%= loggedUser.getCreatedAt() %></b>
                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>