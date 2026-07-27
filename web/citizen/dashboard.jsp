<%@page import="com.disaster.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }

    String fullName = loggedUser.getFullName();

    if (fullName == null || fullName.trim().equals("")) {
        fullName = "Citizen";
    }

    Object activeAlerts = request.getAttribute("activeAlerts");
    Object myReports = request.getAttribute("myReports");
    Object availableShelters = request.getAttribute("availableShelters");
    Object emergencyContacts = request.getAttribute("emergencyContacts");

    if (activeAlerts == null) activeAlerts = 0;
    if (myReports == null) myReports = 0;
    if (availableShelters == null) availableShelters = 0;
    if (emergencyContacts == null) emergencyContacts = 0;
%>

<%@ include file="/includes/header.jsp" %>

<div class="dashboard-container">

    <%@ include file="/includes/sidebar.jsp" %>

    <div class="main-content">

        <div class="citizen-hero">

            <div>
                <p class="hero-label">Citizen Dashboard</p>
                <h1>Hello, <%= fullName %></h1>
                <p>
                    Stay updated with disaster alerts, report incidents,
                    find shelters, and access emergency contacts quickly.
                </p>
            </div>

            <div class="hero-time-card">
                <span>Current Date & Time</span>
                <strong id="currentDateTime">Loading...</strong>
            </div>

        </div>

        <div class="stats-container modern-stats">

            <div class="stat-card stat-alert">
                <div class="stat-icon">⚠️</div>
                <div>
                    <h2><%= activeAlerts %></h2>
                    <p>Active Alerts</p>
                </div>
            </div>

            <div class="stat-card stat-report">
                <div class="stat-icon">📝</div>
                <div>
                    <h2><%= myReports %></h2>
                    <p>My Reports</p>
                </div>
            </div>

            <div class="stat-card stat-shelter">
                <div class="stat-icon">🏠</div>
                <div>
                    <h2><%= availableShelters %></h2>
                    <p>Available Shelters</p>
                </div>
            </div>

            <div class="stat-card stat-contact">
                <div class="stat-icon">☎️</div>
                <div>
                    <h2><%= emergencyContacts %></h2>
                    <p>Emergency Contacts</p>
                </div>
            </div>

        </div>

        <div class="dashboard-grid">

            <div class="content-card quick-card">

                <h3>Quick Actions</h3>
                <p class="card-subtitle">Use these actions during an emergency.</p>

                <div class="quick-actions">

                    <a href="<%= request.getContextPath() %>/alerts"
                       class="quick-action alert-action">
                        <span>⚠️</span>
                        <div>
                            <strong>View Alerts</strong>
                            <small>Check active warnings</small>
                        </div>
                    </a>

                    <a href="<%= request.getContextPath() %>/incidents?action=add"
                       class="quick-action report-action">
                        <span>📍</span>
                        <div>
                            <strong>Report Incident</strong>
                            <small>Submit emergency report</small>
                        </div>
                    </a>

                    <a href="<%= request.getContextPath() %>/shelters"
                       class="quick-action shelter-action">
                        <span>🏠</span>
                        <div>
                            <strong>Find Shelters</strong>
                            <small>View safe locations</small>
                        </div>
                    </a>

                    <a href="<%= request.getContextPath() %>/contacts"
                       class="quick-action contact-action">
                        <span>☎️</span>
                        <div>
                            <strong>Emergency Contacts</strong>
                            <small>Call support services</small>
                        </div>
                    </a>

                </div>

            </div>

            <div class="content-card safety-card">

                <h3>Safety Information</h3>

                <ul class="safety-list">
                    <li>Follow official disaster alerts and instructions.</li>
                    <li>Report incidents with clear location details.</li>
                    <li>Move to the nearest shelter if your area is unsafe.</li>
                    <li>Keep emergency contact numbers ready.</li>
                </ul>

                <div class="emergency-note">
                    In an emergency, stay calm and contact local authorities immediately.
                </div>

            </div>

        </div>

    </div>

</div>

<style>
    .citizen-hero {
        background: linear-gradient(135deg, #0d6efd, #0b5ed7);
        color: #ffffff;
        border-radius: 22px;
        padding: 30px;
        display: flex;
        justify-content: space-between;
        gap: 25px;
        align-items: center;
        margin-bottom: 25px;
        box-shadow: 0 12px 30px rgba(13, 110, 253, 0.25);
    }

    .citizen-hero h1 {
        margin: 8px 0;
        font-size: 34px;
    }

    .citizen-hero p {
        margin: 0;
        max-width: 620px;
        line-height: 1.6;
        opacity: 0.95;
    }

    .hero-label {
        text-transform: uppercase;
        font-size: 13px;
        letter-spacing: 1px;
        font-weight: 700;
        opacity: 0.85;
    }

    .hero-time-card {
        background: rgba(255, 255, 255, 0.18);
        border: 1px solid rgba(255, 255, 255, 0.35);
        border-radius: 18px;
        padding: 20px;
        min-width: 230px;
        text-align: center;
        backdrop-filter: blur(10px);
    }

    .hero-time-card span {
        display: block;
        font-size: 13px;
        opacity: 0.9;
        margin-bottom: 8px;
    }

    .hero-time-card strong {
        font-size: 16px;
    }

    .modern-stats {
        display: grid;
        grid-template-columns: repeat(4, 1fr);
        gap: 20px;
        margin-bottom: 25px;
    }

    .stat-card {
        background: #ffffff;
        border-radius: 18px;
        padding: 22px;
        display: flex;
        align-items: center;
        gap: 15px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        border-left: 5px solid #0d6efd;
    }

    .stat-card h2 {
        margin: 0;
        font-size: 30px;
    }

    .stat-card p {
        margin: 4px 0 0;
        color: #666;
        font-weight: 600;
    }

    .stat-icon {
        width: 52px;
        height: 52px;
        border-radius: 14px;
        background: #f1f5ff;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 24px;
    }

    .stat-alert {
        border-left-color: #dc3545;
    }

    .stat-report {
        border-left-color: #198754;
    }

    .stat-shelter {
        border-left-color: #ffc107;
    }

    .stat-contact {
        border-left-color: #6f42c1;
    }

    .dashboard-grid {
        display: grid;
        grid-template-columns: 1.4fr 0.8fr;
        gap: 25px;
    }

    .content-card {
        background: #ffffff;
        border-radius: 20px;
        padding: 25px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.08);
    }

    .content-card h3 {
        margin-top: 0;
        font-size: 22px;
    }

    .card-subtitle {
        color: #666;
        margin-bottom: 20px;
    }

    .quick-actions {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 15px;
    }

    .quick-action {
        text-decoration: none;
        color: #222;
        border: 1px solid #e5e7eb;
        border-radius: 16px;
        padding: 18px;
        display: flex;
        gap: 14px;
        align-items: center;
        transition: 0.3s;
        background: #fafafa;
    }

    .quick-action:hover {
        transform: translateY(-4px);
        box-shadow: 0 10px 24px rgba(0,0,0,0.12);
    }

    .quick-action span {
        font-size: 26px;
    }

    .quick-action strong {
        display: block;
        margin-bottom: 4px;
    }

    .quick-action small {
        color: #666;
    }

    .safety-list {
        padding-left: 20px;
        line-height: 1.9;
        color: #444;
    }

    .emergency-note {
        margin-top: 20px;
        padding: 16px;
        border-radius: 14px;
        background: #fff3cd;
        color: #664d03;
        font-weight: 600;
    }

    @media (max-width: 1000px) {
        .modern-stats {
            grid-template-columns: repeat(2, 1fr);
        }

        .dashboard-grid {
            grid-template-columns: 1fr;
        }

        .citizen-hero {
            flex-direction: column;
            align-items: flex-start;
        }
    }

    @media (max-width: 600px) {
        .modern-stats,
        .quick-actions {
            grid-template-columns: 1fr;
        }

        .citizen-hero h1 {
            font-size: 26px;
        }
    }
</style>

<%@ include file="/includes/footer.jsp" %>