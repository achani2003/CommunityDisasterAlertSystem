<%@page import="com.disaster.dao.ShelterDAO"%>
<%@page import="com.disaster.model.Shelter"%>
<%@page import="com.disaster.model.User"%>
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

        if (id != null && !id.trim().isEmpty()) {

            ShelterDAO shelterDAO = new ShelterDAO();

            shelter = shelterDAO.getShelterById(
                    Integer.parseInt(id));
        }

    } catch (Exception e) {

        response.sendRedirect(
                request.getContextPath() + "/shelters");

        return;
    }

    if (shelter == null) {

        response.sendRedirect(
                request.getContextPath() + "/shelters");

        return;
    }
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">

            <div>
                <h1>Shelter Details</h1>
                <p>Emergency Shelter Information</p>
            </div>

        </div>

        <div class="incident-details-card">

            <div class="incident-header">

                <div>
                    <h2><%= shelter.getShelterName() %></h2>
                    <p>Shelter ID : #<%= shelter.getShelterId() %></p>
                </div>

                <span class="badge badge-success">
                    Active Shelter
                </span>

            </div>

            <div class="incident-grid">

                <div class="incident-info-box">
                    <label>Address</label>
                    <span><%= shelter.getAddress() %></span>
                </div>

                <div class="incident-info-box">
                    <label>District</label>
                    <span><%= shelter.getDistrict() %></span>
                </div>

                <div class="incident-info-box">
                    <label>Capacity</label>
                    <span><%= shelter.getCapacity() %></span>
                </div>

                <div class="incident-info-box">
                    <label>Available Space</label>
                    <span><%= shelter.getAvailableSpace() %></span>
                </div>

                <div class="incident-info-box">
                    <label>Contact Number</label>
                    <span><%= shelter.getContactNumber() %></span>
                </div>

                <div class="incident-info-box">
                    <label>Created Date</label>
                    <span><%= shelter.getCreatedAt() %></span>
                </div>

            </div>

            <div class="incident-actions">

                <a href="<%= request.getContextPath() %>/shelters"
                   class="save-btn">

                    Back to Shelter List

                </a>

            </div>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>