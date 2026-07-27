<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ include file="/includes/header.jsp" %>

<div class="container">

    <div class="card" style="text-align:center; margin-top:80px;">

        <h1 style="font-size:80px; color:#dc3545;">
            403
        </h1>

        <h2>
            Access Denied
        </h2>

        <br>

        <p>
            Sorry, you do not have permission to access this page.
        </p>

        <br>

        <a href="${pageContext.request.contextPath}/index.jsp"
           class="btn btn-primary">

            Go Home

        </a>

        <a href="javascript:history.back()"
           class="btn btn-warning">

            Go Back

        </a>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>