<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ include file="/includes/header.jsp" %>

<div class="auth-body">

    <div class="auth-container">

        <h2 class="auth-title">
            Reset Password
        </h2>

        <p class="auth-subtitle">
            Enter your new password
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

                <label>New Password</label>

                <input type="password"
                       id="password"
                       name="password"
                       class="form-control"
                       placeholder="Enter New Password"
                       required>

            </div>

            <div class="form-group">

                <label>Confirm Password</label>

                <input type="password"
                       id="confirmPassword"
                       name="confirmPassword"
                       class="form-control"
                       placeholder="Confirm New Password"
                       required>

            </div>

            <button type="submit"
                    class="auth-btn">

                Reset Password

            </button>

        </form>

        <div class="auth-link">

            <a href="${pageContext.request.contextPath}/auth/login.jsp">

                Back to Login

            </a>

        </div>

    </div>

</div>

<script>

function validatePasswordMatch() {

    let password =
            document.getElementById("password").value;

    let confirmPassword =
            document.getElementById("confirmPassword").value;

    if(password !== confirmPassword){

        alert("Passwords do not match.");

        return false;
    }

    return true;
}

document.querySelector("form")
        .onsubmit = validatePasswordMatch;

</script>

<%@ include file="/includes/footer.jsp" %>