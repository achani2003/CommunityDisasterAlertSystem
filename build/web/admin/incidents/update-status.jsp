<%@page import="com.disaster.model.User"%>
<%@page import="com.disaster.dao.IncidentDAO"%>
<%@page import="com.disaster.model.Incident"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    String id = request.getParameter("id");
    Incident incident = null;

    try {
        if (id != null && !id.trim().equals("")) {
            IncidentDAO incidentDAO = new IncidentDAO();
            incident = incidentDAO.getIncidentById(Integer.parseInt(id));
        }
    } catch (Exception e) {
        response.sendRedirect(request.getContextPath() + "/incidents");
        return;
    }

    if (incident == null) {
        response.sendRedirect(request.getContextPath() + "/incidents");
        return;
    }
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="page-header">
            <div>
                <h1>Update Incident Status</h1>
                <p>Review and update citizen incident report status</p>
            </div>
        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="modern-form-card">

            <form action="<%= request.getContextPath() %>/incidents"
                  method="post">

                <input type="hidden" name="action" value="updateStatus">
                <input type="hidden" name="reportId" value="<%= incident.getReportId() %>">

                <div class="form-grid">

                    <div class="form-group">
                        <label>Incident Title</label>
                        <input type="text"
                               class="form-control"
                               value="<%= incident.getTitle() %>"
                               readonly>
                    </div>

                    <div class="form-group">
                        <label>Location</label>
                        <input type="text"
                               class="form-control"
                               value="<%= incident.getLocation() %>"
                               readonly>
                    </div>

                </div>

                <div class="form-group">
                    <label>Description</label>
                    <textarea class="form-control"
                              rows="4"
                              readonly><%= incident.getDescription() %></textarea>
                </div>

                <div class="form-grid">

                    <div class="form-group">
                        <label>Current Status</label>
                        <input type="text"
                               class="form-control"
                               value="<%= incident.getStatus() %>"
                               readonly>
                    </div>

                    <div class="form-group">
                        <label>New Status</label>

                        <select name="status"
                                class="form-control"
                                required>

                            <option value="PENDING"
                                <%= "PENDING".equals(incident.getStatus()) ? "selected" : "" %>>
                                PENDING
                            </option>

                            <option value="VERIFIED"
                                <%= "VERIFIED".equals(incident.getStatus()) ? "selected" : "" %>>
                                VERIFIED
                            </option>

                            <option value="IN_PROGRESS"
                                <%= "IN_PROGRESS".equals(incident.getStatus()) ? "selected" : "" %>>
                                IN PROGRESS
                            </option>

                            <option value="RESOLVED"
                                <%= "RESOLVED".equals(incident.getStatus()) ? "selected" : "" %>>
                                RESOLVED
                            </option>

                            <option value="REJECTED"
                                <%= "REJECTED".equals(incident.getStatus()) ? "selected" : "" %>>
                                REJECTED
                            </option>

                        </select>
                    </div>

                </div>

                <div class="form-grid">

                    <div class="form-group">
                        <label>Latitude</label>
                        <input type="text"
                               class="form-control"
                               value="<%= incident.getLatitude() %>"
                               readonly>
                    </div>

                    <div class="form-group">
                        <label>Longitude</label>
                        <input type="text"
                               class="form-control"
                               value="<%= incident.getLongitude() %>"
                               readonly>
                    </div>

                </div>

                <div class="form-actions">

                    <button type="submit" class="save-btn">
                        Update Status
                    </button>

                    <a href="<%= request.getContextPath() %>/incidents"
                       class="cancel-btn">
                        Cancel
                    </a>

                </div>

            </form>

        </div>

    </div>

</div>

<%@ include file="/includes/footer.jsp" %>