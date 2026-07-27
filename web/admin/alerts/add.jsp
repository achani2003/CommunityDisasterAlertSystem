<%@page import="com.disaster.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">
            <div>
                <h1>Add Disaster Alert</h1>
                <p>Create a new disaster warning for citizens</p>
            </div>
        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="modern-form-card">

            <form action="<%= request.getContextPath() %>/alerts"
                  method="post"
                  onsubmit="return validateAlert();">

                <div class="form-group">
                    <label>Alert Title</label>
                    <input type="text" id="title" name="title" class="form-control" required>
                </div>

                <div class="form-group">
                    <label>Description</label>
                    <textarea id="description" name="description" class="form-control" rows="5" required></textarea>
                </div>

                <div class="form-grid">

                    <div class="form-group">
                        <label>Disaster Type</label>
                        <select name="disasterType" class="form-control" required>
                            <option value="FLOOD">FLOOD</option>
                            <option value="LANDSLIDE">LANDSLIDE</option>
                            <option value="FIRE">FIRE</option>
                            <option value="TSUNAMI">TSUNAMI</option>
                            <option value="EARTHQUAKE">EARTHQUAKE</option>
                            <option value="STORM">STORM</option>
                            <option value="OTHER">OTHER</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Severity</label>
                        <select name="severity" class="form-control" required>
                            <option value="LOW">LOW</option>
                            <option value="MEDIUM">MEDIUM</option>
                            <option value="HIGH">HIGH</option>
                            <option value="CRITICAL">CRITICAL</option>
                        </select>
                    </div>

                </div>

                <div class="form-group">
                    <label>Location</label>
                    <input type="text" id="location" name="location" class="form-control" required>
                </div>

                <div class="form-actions">
                    <button type="submit" class="save-btn">Save Alert</button>

                    <a href="<%= request.getContextPath() %>/alerts" class="cancel-btn">
                        Cancel
                    </a>
                </div>

            </form>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>