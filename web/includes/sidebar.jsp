<%@page import="com.disaster.model.User"%>

<%
    String sidebarRole = "";

    User sidebarUser =
            (User) session.getAttribute("loggedUser");

    if (sidebarUser != null && sidebarUser.getRole() != null) {
        sidebarRole = sidebarUser.getRole();
    }
%>

<div class="sidebar">

    <div class="sidebar-header">

        <div class="logo-container">
            <div class="logo-icon">
                ?
            </div>
        </div>

        <h2>CDAS</h2>

        <p>Community Disaster Alert System</p>

    </div>

    <ul>

        <li>
            <% if ("ADMIN".equals(sidebarRole)) { %>

                <a href="<%= request.getContextPath() %>/admin/dashboard">
                    Dashboard
                </a>

            <% } else { %>

                <a href="<%= request.getContextPath() %>/dashboard">
                    Dashboard
                </a>

            <% } %>
        </li>

        <% if ("ADMIN".equals(sidebarRole)) { %>

        <li>
            <a href="<%= request.getContextPath() %>/users">
                Manage Users
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/alerts">
                Manage Alerts
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/incidents">
                Incident Reports
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/shelters">
                Manage Shelters
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/contacts">
                Emergency Contacts
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/reports">
                Reports
            </a>
        </li>

        <% } %>

        <% if ("OFFICER".equals(sidebarRole)) { %>

        <li>
            <a href="<%= request.getContextPath() %>/incidents">
                Verify Incidents
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/shelters">
                Shelter Management
            </a>
        </li>

        <% } %>

        <% if ("CITIZEN".equals(sidebarRole)) { %>

        <li>
            <a href="<%= request.getContextPath() %>/alerts">
                Disaster Alerts
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/incidents">
                My Incident Reports
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/shelters">
                Safe Shelters
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/contacts">
                Emergency Contacts
            </a>
        </li>

        <li>
            <a href="<%= request.getContextPath() %>/profile">
                My Profile
            </a>
        </li>

        <% } %>

        <li>
            <a href="<%= request.getContextPath() %>/logout"
               onclick="return confirmLogout();">
                Logout
            </a>
        </li>

    </ul>

</div>