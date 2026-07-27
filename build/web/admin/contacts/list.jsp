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

        <div class="page-header">
            <div>
                <h1>Emergency Contacts</h1>
                <p>Manage emergency organizations and contact details</p>
            </div>

            <a href="<%= request.getContextPath() %>/admin/contacts/add.jsp"
               class="modern-add-btn">
                + Add Contact
            </a>
        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="modern-table-card">

            <div class="table-header">
                <h3>Emergency Contact Directory</h3>
                <span>Total Contacts: <%= contactList != null ? contactList.size() : 0 %></span>
            </div>

            <table class="modern-table">

                <tr>
                    <th>ID</th>
                    <th>Organization</th>
                    <th>Contact Person</th>
                    <th>Phone</th>
                    <th>Email</th>
                    <th>District</th>
                    <th>Action</th>
                </tr>

                <% if (contactList != null && !contactList.isEmpty()) { %>

                    <% for (Contact contact : contactList) { %>

                    <tr>
                        <td>#<%= contact.getContactId() %></td>
                        <td><strong><%= contact.getOrganizationName() %></strong></td>
                        <td><%= contact.getContactPerson() %></td>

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
                            <span class="badge badge-primary">
                                <%= contact.getDistrict() %>
                            </span>
                        </td>

                        <td>
                            <a href="<%= request.getContextPath() %>/admin/contacts/edit.jsp?id=<%= contact.getContactId() %>"
                               class="action-btn edit-btn">
                                Edit
                            </a>

                            <form action="<%= request.getContextPath() %>/contacts"
                                  method="post"
                                  style="display:inline;"
                                  onsubmit="return confirm('Are you sure you want to delete this emergency contact?');">

                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="contactId" value="<%= contact.getContactId() %>">

                                <button type="submit"
                                        class="action-btn delete-btn">
                                    Delete
                                </button>

                            </form>
                        </td>
                    </tr>

                    <% } %>

                <% } else { %>

                    <tr>
                        <td colspan="7" class="empty-row">
                            No emergency contacts found.
                        </td>
                    </tr>

                <% } %>

            </table>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>