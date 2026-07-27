<%@page import="com.disaster.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser =
            (User) session.getAttribute("loggedUser");

    if(loggedUser == null){
        response.sendRedirect(
                request.getContextPath()
                + "/auth/login.jsp");
        return;
    }
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="topbar">

            <div class="topbar-title">
                Officer Dashboard
            </div>

            <div class="topbar-user">
                Welcome,
                <b><%= loggedUser.getFullName() %></b>
                <br>
                <span id="currentDateTime"></span>
            </div>

        </div>

        <div class="stats-container">

            <div class="stat-card">
                <h2>0</h2>
                <p>Pending Incidents</p>
            </div>

            <div class="stat-card">
                <h2>0</h2>
                <p>Verified Incidents</p>
            </div>

            <div class="stat-card">
                <h2>2</h2>
                <p>Available Shelters</p>
            </div>

        </div>

        <div class="content-card">

            <h3>Officer Actions</h3>

            <br>

            <a href="${pageContext.request.contextPath}/incidents"
               class="btn btn-primary">
                Verify Incident Reports
            </a>

            <a href="${pageContext.request.contextPath}/shelters"
               class="btn btn-success">
                View Shelters
            </a>

        </div>

        <div class="content-card">

            <h3>Officer Responsibilities</h3>

            <p>
                Officers can verify incident reports submitted by citizens,
                update incident status, and check shelter availability during
                emergency situations.
            </p>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>