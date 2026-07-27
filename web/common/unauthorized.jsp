<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ include file="/includes/header.jsp" %>

<div class="container">

    <div class="card" style="text-align:center; margin-top:80px;">

        <h1 style="font-size:70px; color:#dc3545;">
            Access Denied
        </h1>

        <br>

        <p style="font-size:18px;">

            You are not authorized to access this page.

        </p>

        <p>

            Please login with an appropriate account
            or contact the system administrator.

        </p>

        <br>

        <a href="${pageContext.request.contextPath}/auth/login.jsp"
           class="btn btn-primary">

            Login

        </a>

        <a href="${pageContext.request.contextPath}/index.jsp"
           class="btn btn-success">

            Home

        </a>

        <a href="javascript:history.back()"
           class="btn btn-warning">

            Back

        </a>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>