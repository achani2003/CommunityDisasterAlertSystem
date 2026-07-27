<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ include file="/includes/header.jsp" %>

<div class="auth-body">

    <div class="auth-container">

        <h2 class="auth-title">
            Forgot Password
        </h2>

        <p class="auth-subtitle">
            Enter your email address to reset your password
        </p>

        <% if(request.getAttribute("errorMessage") != null){ %>

        <div class="auth-error">
            <%= request.getAttribute("errorMessage") %>
        </div>

        <% } %>

        <% if(request.getAttribute("successMessage") != null){ %>

        <div class="auth-success">
            <%= request.getAttribute("successMessage") %>
        </div>

        <% } %>

        <form action="#"
              method="post">

            <div class="form-group">

                <label>Email Address</label>

                <input type="email"
                       name="email"
                       class="form-control"
                       placeholder="Enter Registered Email"
                       required>

            </div>

            <button type="submit"
                    class="auth-btn">

                Send Reset Link

            </button>

        </form>

        <div class="auth-link">

            <a href="${pageContext.request.contextPath}/auth/login.jsp">

                Back to Login

            </a>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>