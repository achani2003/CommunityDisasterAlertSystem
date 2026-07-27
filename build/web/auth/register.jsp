<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ include file="/includes/header.jsp" %>

<div class="auth-body">

    <div class="auth-container register-card">

        <div class="register-header">

            <i class="fa-solid fa-user-plus register-icon"></i>

            <h2 class="auth-title">
                Create Your Account
            </h2>

            <p class="auth-subtitle">
                Join the Community Disaster Alert System
            </p>

        </div>

        <% if(request.getAttribute("errorMessage") != null){ %>

        <div class="auth-error">
            <%= request.getAttribute("errorMessage") %>
        </div>

        <% } %>

        <form class="auth-form"
              action="${pageContext.request.contextPath}/register"
              method="post"
              onsubmit="return validateRegister();">

            <div class="form-group">
                <label>
                    <i class="fa-solid fa-user"></i>
                    Full Name
                </label>

                <input type="text"
                       id="fullName"
                       name="fullName"
                       class="form-control"
                       placeholder="Enter Full Name"
                       required>
            </div>

            <div class="form-group">
                <label>
                    <i class="fa-solid fa-envelope"></i>
                    Email Address
                </label>

                <input type="email"
                       id="email"
                       name="email"
                       class="form-control"
                       placeholder="Enter Email Address"
                       required>
            </div>

            <div class="form-group">
                <label>
                    <i class="fa-solid fa-lock"></i>
                    Password
                </label>

                <input type="password"
                       id="password"
                       name="password"
                       class="form-control"
                       placeholder="Enter Password"
                       required>
            </div>

            <div class="form-group">
                <label>
                    <i class="fa-solid fa-phone"></i>
                    Phone Number
                </label>

                <input type="text"
                       id="phone"
                       name="phone"
                       class="form-control"
                       placeholder="Enter Phone Number"
                       required>
            </div>

            <div class="form-group">
                <label>
                    <i class="fa-solid fa-location-dot"></i>
                    Address
                </label>

                <textarea id="address"
                          name="address"
                          class="form-control"
                          rows="4"
                          placeholder="Enter Address"
                          required></textarea>
            </div>

            <button type="submit"
                    class="auth-btn register-submit-btn">

                <i class="fa-solid fa-user-plus"></i>
                Create Account

            </button>

        </form>

        <div class="auth-link">

            Already have an account?

            <a href="${pageContext.request.contextPath}/auth/login.jsp">
                Login Here
            </a>

        </div>

    </div>

</div>

