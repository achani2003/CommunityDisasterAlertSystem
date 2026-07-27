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

        <div class="topbar">
            <div class="topbar-title">Report Incident</div>
            <div class="topbar-user">Citizen Portal</div>
        </div>

        <%@ include file="/common/alerts.jsp" %>

        <div class="content-card">

            <h3>Submit Incident Report</h3>
            <br>

            <form action="<%= request.getContextPath() %>/incidents"
                  method="post"
                  enctype="multipart/form-data">

                <div class="form-group">
                    <label>Incident Title</label>
                    <input type="text"
                           name="title"
                           class="form-control"
                           required>
                </div>

                <div class="form-group">
                    <label>Description</label>
                    <textarea name="description"
                              class="form-control"
                              rows="5"
                              required></textarea>
                </div>

                <div class="form-group">
                    <label>Location</label>
                    <input type="text"
                           id="location"
                           name="location"
                           class="form-control"
                           placeholder="Click Use Current Location"
                           required>
                </div>

                <input type="hidden" id="latitude" name="latitude">
                <input type="hidden" id="longitude" name="longitude">

                <button type="button"
                        class="btn btn-primary"
                        onclick="getCurrentLocation();">
                    Use Current Location
                </button>

                <br><br>

                <div class="form-group">
                    <label>Incident Image</label>
                    <input type="file"
                           name="image"
                           class="form-control"
                           accept="image/*">
                </div>

                <br>

                <button type="submit" class="btn btn-success">
                    Submit Report
                </button>

                <a href="<%= request.getContextPath() %>/dashboard"
                   class="btn btn-warning">
                    Cancel
                </a>

            </form>

        </div>

    </div>

</div>

<script>
    function getCurrentLocation() {
        if (navigator.geolocation) {
            navigator.geolocation.getCurrentPosition(
                function(position) {
                    var latitude = position.coords.latitude;
                    var longitude = position.coords.longitude;

                    document.getElementById("latitude").value = latitude;
                    document.getElementById("longitude").value = longitude;

                    document.getElementById("location").value =
                        "Lat: " + latitude + ", Long: " + longitude;

                    alert("Current location added successfully.");
                },
                function(error) {
                    alert("Please allow location permission.");
                }
            );
        } else {
            alert("GPS location is not supported by this browser.");
        }
    }
</script>

<%@ include file="/includes/footer.jsp" %>