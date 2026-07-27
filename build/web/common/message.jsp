<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ include file="/includes/header.jsp" %>

<div class="container">

    <div class="card" style="margin-top:50px;">

        <h2 class="card-title">
            System Message
        </h2>

        <%
            String message =
                    (String) request.getAttribute("message");

            String type =
                    (String) request.getAttribute("type");
        %>

        <% if(message != null){ %>

            <% if("success".equals(type)){ %>

                <div class="alert-success">
                    <%= message %>
                </div>

            <% } else if("error".equals(type)){ %>

                <div class="alert-danger">
                    <%= message %>
                </div>

            <% } else { %>

                <div class="alert-warning">
                    <%= message %>
                </div>

            <% } %>

        <% } else { %>

            <div class="alert-warning">
                No message available.
            </div>

        <% } %>

        <br>

        <a href="javascript:history.back()"
           class="btn btn-primary">

            Back

        </a>

        <a href="${pageContext.request.contextPath}/index.jsp"
           class="btn btn-success">

            Home

        </a>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>