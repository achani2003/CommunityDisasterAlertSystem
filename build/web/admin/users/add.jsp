<%@page import="com.disaster.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if(loggedUser == null){
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">

            <div>
                <h1>Add New User</h1>
                <p>Create and manage system users</p>
            </div>

        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="modern-form-card">

            <form action="${pageContext.request.contextPath}/users"
                  method="post">

                <input type="hidden"
                       name="action"
                       value="add">

                <div class="form-grid">

                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text"
                               name="fullName"
                               class="form-control"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email"
                               name="email"
                               class="form-control"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Password</label>
                        <input type="password"
                               name="password"
                               class="form-control"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Phone Number</label>
                        <input type="text"
                               name="phone"
                               class="form-control">
                    </div>

                </div>

                <div class="form-group">
                    <label>Address</label>
                    <textarea name="address"
                              rows="4"
                              class="form-control"></textarea>
                </div>

                <div class="form-grid">

                    <div class="form-group">
                        <label>User Role</label>

                        <select name="role"
                                class="form-control">

                            <option value="ADMIN">ADMIN</option>
                            <option value="OFFICER">OFFICER</option>
                            <option value="CITIZEN">CITIZEN</option>

                        </select>
                    </div>

                    <div class="form-group">
                        <label>Status</label>

                        <select name="status"
                                class="form-control">

                            <option value="ACTIVE">ACTIVE</option>
                            <option value="INACTIVE">INACTIVE</option>

                        </select>
                    </div>

                </div>

                <div class="form-actions">

                    <button type="submit"
                            class="save-btn">
                        Save User
                    </button>

                    <a href="${pageContext.request.contextPath}/users"
                       class="cancel-btn">
                        Cancel
                    </a>

                </div>

            </form>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>