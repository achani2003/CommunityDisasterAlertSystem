<%@page import="com.disaster.model.User"%>
<%@page import="com.disaster.dao.ContactDAO"%>
<%@page import="com.disaster.model.Contact"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if(loggedUser == null){
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    String id = request.getParameter("id");

    Contact contact = null;

    try{
        if(id != null && !id.trim().isEmpty()){
            ContactDAO contactDAO = new ContactDAO();
            contact = contactDAO.getContactById(Integer.parseInt(id));
        }
    }catch(Exception e){
        response.sendRedirect(request.getContextPath() + "/contacts");
        return;
    }

    if(contact == null){
        response.sendRedirect(request.getContextPath() + "/contacts");
        return;
    }
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">

            <div>
                <h1>Edit Emergency Contact</h1>
                <p>Update emergency contact information</p>
            </div>

        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="modern-form-card">

            <form action="<%= request.getContextPath() %>/contacts"
                  method="post">

                <input type="hidden"
                       name="action"
                       value="update">

                <input type="hidden"
                       name="contactId"
                       value="<%= contact.getContactId() %>">

                <div class="form-grid">

                    <div class="form-group">
                        <label>Organization Name</label>

                        <input type="text"
                               name="organizationName"
                               class="form-control"
                               value="<%= contact.getOrganizationName() %>"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Contact Person</label>

                        <input type="text"
                               name="contactPerson"
                               class="form-control"
                               value="<%= contact.getContactPerson() %>">
                    </div>

                    <div class="form-group">
                        <label>Phone Number</label>

                        <input type="text"
                               name="phone"
                               class="form-control"
                               value="<%= contact.getPhone() %>"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Email Address</label>

                        <input type="email"
                               name="email"
                               class="form-control"
                               value="<%= contact.getEmail() %>">
                    </div>

                </div>

                <div class="form-group">

                    <label>District</label>

                    <select name="district"
                            class="form-control"
                            required>

                        <option value="Colombo" <%= "Colombo".equals(contact.getDistrict()) ? "selected" : "" %>>Colombo</option>
                        <option value="Gampaha" <%= "Gampaha".equals(contact.getDistrict()) ? "selected" : "" %>>Gampaha</option>
                        <option value="Kalutara" <%= "Kalutara".equals(contact.getDistrict()) ? "selected" : "" %>>Kalutara</option>
                        <option value="Kandy" <%= "Kandy".equals(contact.getDistrict()) ? "selected" : "" %>>Kandy</option>
                        <option value="Matale" <%= "Matale".equals(contact.getDistrict()) ? "selected" : "" %>>Matale</option>
                        <option value="Nuwara Eliya" <%= "Nuwara Eliya".equals(contact.getDistrict()) ? "selected" : "" %>>Nuwara Eliya</option>
                        <option value="Badulla" <%= "Badulla".equals(contact.getDistrict()) ? "selected" : "" %>>Badulla</option>
                        <option value="Monaragala" <%= "Monaragala".equals(contact.getDistrict()) ? "selected" : "" %>>Monaragala</option>
                    </select>

                </div>

                <div class="form-actions">

                    <button type="submit"
                            class="save-btn">
                        Update Contact
                    </button>

                    <a href="<%= request.getContextPath() %>/contacts"
                       class="cancel-btn">
                        Cancel
                    </a>

                </div>

            </form>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>