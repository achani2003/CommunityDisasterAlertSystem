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

        <div class="page-header">
            <div>
                <h1>Edit User</h1>
                <p>Update account details and permissions</p>
            </div>
        </div>

        <div class="modern-form-card">

            <form action="<%= request.getContextPath() %>/users" method="post">

                <input type="hidden" name="action" value="update">
                <input type="hidden" name="userId" value="<%= user.getUserId() %>">

                <div class="form-grid">

                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text"
                               name="fullName"
                               class="form-control"
                               value="<%= user.getFullName() %>"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email"
                               name="email"
                               class="form-control"
                               value="<%= user.getEmail() %>"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Password</label>
                        <input type="text"
                               name="password"
                               class="form-control"
                               value="<%= user.getPassword() %>"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Phone Number</label>
                        <input type="text"
                               name="phone"
                               class="form-control"
                               value="<%= user.getPhone() %>">
                    </div>

                </div>

                <div class="form-group">
                    <label>Address</label>
                    <textarea name="address"
                              rows="4"
                              class="form-control"><%= user.getAddress() %></textarea>
                </div>

                <div class="form-grid">

                    <div class="form-group">
                        <label>User Role</label>
                        <select name="role" class="form-control">
                            <option value="ADMIN" <%= "ADMIN".equals(user.getRole()) ? "selected" : "" %>>ADMIN</option>
                            <option value="OFFICER" <%= "OFFICER".equals(user.getRole()) ? "selected" : "" %>>OFFICER</option>
                            <option value="CITIZEN" <%= "CITIZEN".equals(user.getRole()) ? "selected" : "" %>>CITIZEN</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Status</label>
                        <select name="status" class="form-control">
                            <option value="ACTIVE" <%= "ACTIVE".equals(user.getStatus()) ? "selected" : "" %>>ACTIVE</option>
                            <option value="INACTIVE" <%= "INACTIVE".equals(user.getStatus()) ? "selected" : "" %>>INACTIVE</option>
                        </select>
                    </div>

                </div>

                <div class="form-actions">
                    <button type="submit" class="save-btn">
                        Update User
                    </button>

                    <a href="<%= request.getContextPath() %>/users"
                       class="cancel-btn">
                        Cancel
                    </a>
                </div>

            </form>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>