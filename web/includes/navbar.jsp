<%@page import="com.disaster.model.User"%>

<%
    User loggedUser =
            (User) session.getAttribute("loggedUser");

    String role = "";

    if (loggedUser != null) {
        role = loggedUser.getRole();
    }
%>

<div class="navbar">

    <ul>

        <li>
            <a href="${pageContext.request.contextPath}/dashboard">
                Dashboard
            </a>
        </li>

        <% if("ADMIN".equals(role)){ %>

        <li>
            <a href="${pageContext.request.contextPath}/users">
                Users
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/alerts">
                Alerts
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/incidents">
                Incidents
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/shelters">
                Shelters
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/contacts">
                Contacts
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/reports">
                Reports
            </a>
        </li>

        <% } %>

        <% if("OFFICER".equals(role)){ %>

        <li>
            <a href="${pageContext.request.contextPath}/incidents">
                Verify Incidents
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/shelters">
                Shelters
            </a>
        </li>

        <% } %>

        <% if("CITIZEN".equals(role)){ %>

        <li>
            <a href="${pageContext.request.contextPath}/alerts">
                Alerts
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/incidents">
                My Reports
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/shelters">
                Shelters
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/contacts">
                Emergency Contacts
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/profile">
                Profile
            </a>
        </li>

        <% } %>

        <li style="margin-left:auto;">
            <a href="${pageContext.request.contextPath}/logout"
               onclick="return confirmLogout();">
                Logout
            </a>
        </li>

    </ul>

</div>