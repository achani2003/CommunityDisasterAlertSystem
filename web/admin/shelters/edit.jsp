<%@page import="com.disaster.model.User"%>
<%@page import="com.disaster.dao.ShelterDAO"%>
<%@page import="com.disaster.model.Shelter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    String id = request.getParameter("id");
    Shelter shelter = null;

    try {
        if (id != null && !id.trim().equals("")) {
            ShelterDAO shelterDAO = new ShelterDAO();
            shelter = shelterDAO.getShelterById(Integer.parseInt(id));
        }
    } catch (Exception e) {
        response.sendRedirect(request.getContextPath() + "/shelters");
        return;
    }

    if (shelter == null) {
        response.sendRedirect(request.getContextPath() + "/shelters");
        return;
    }
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">
            <div>
                <h1>Edit Shelter</h1>
                <p>Update emergency shelter information</p>
            </div>
        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="modern-form-card">

            <form action="<%= request.getContextPath() %>/shelters"
                  method="post">

                <input type="hidden" name="action" value="update">
                <input type="hidden" name="shelterId" value="<%= shelter.getShelterId() %>">

                <div class="form-grid">

                    <div class="form-group">
                        <label>Shelter Name</label>
                        <input type="text"
                               name="shelterName"
                               class="form-control"
                               value="<%= shelter.getShelterName() %>"
                               required>
                    </div>

                    <div class="form-group">
                        <label>District</label>
                        <input type="text"
                               name="district"
                               class="form-control"
                               value="<%= shelter.getDistrict() %>"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Capacity</label>
                        <input type="number"
                               name="capacity"
                               class="form-control"
                               value="<%= shelter.getCapacity() %>"
                               min="1"
                               required>
                    </div>

                    <div class="form-group">
                        <label>Available Space</label>
                        <input type="number"
                               name="availableSpace"
                               class="form-control"
                               value="<%= shelter.getAvailableSpace() %>"
                               min="0"
                               required>
                    </div>

                </div>

                <div class="form-group">
                    <label>Contact Number</label>
                    <input type="text"
                           name="contactNumber"
                           class="form-control"
                           value="<%= shelter.getContactNumber() %>"
                           required>
                </div>

                <div class="form-group">
                    <label>Address</label>
                    <textarea name="address"
                              rows="4"
                              class="form-control"
                              required><%= shelter.getAddress() %></textarea>
                </div>

                <div class="form-actions">
                    <button type="submit" class="save-btn">
                        Update Shelter
                    </button>

                    <a href="<%= request.getContextPath() %>/shelters"
                       class="cancel-btn">
                        Cancel
                    </a>
                </div>

            </form>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>