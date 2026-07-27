<%@page import="com.disaster.model.User"%>
<%@page import="java.util.List"%>
<%@page import="com.disaster.model.Contact"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    List<Contact> contactList =
            (List<Contact>) request.getAttribute("contactList");
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="topbar">

            <div class="topbar-title">
                Emergency Contacts
            </div>

            <div class="topbar-user">
                Citizen Portal
            </div>

        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="content-card">

            <h3>Emergency Contact Directory</h3>

            <br>

            <table class="dashboard-table">

                <tr>
                    <th>Organization</th>
                    <th>Contact Person</th>
                    <th>Phone</th>
                    <th>Email</th>
                    <th>District</th>
                </tr>

                <% if (contactList != null && !contactList.isEmpty()) { %>

                    <% for (Contact contact : contactList) { %>

                    <tr>

                        <td>
                            <%= contact.getOrganizationName() %>
                        </td>

                        <td>
                            <%= contact.getContactPerson() %>
                        </td>

                        <td>
                            <a href="tel:<%= contact.getPhone() %>">
                                <%= contact.getPhone() %>
                            </a>
                        </td>

                        <td>
                            <a href="mailto:<%= contact.getEmail() %>">
                                <%= contact.getEmail() %>
                            </a>
                        </td>

                        <td>
                            <%= contact.getDistrict() %>
                        </td>

                    </tr>

                    <% } %>

                <% } else { %>

                    <tr>
                        <td colspan="5" style="text-align:center;">
                            No emergency contacts available.
                        </td>
                    </tr>

                <% } %>

            </table>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>