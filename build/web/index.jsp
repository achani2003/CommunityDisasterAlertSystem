<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Community Disaster Alert System</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>

<body>

<section class="home-hero">

    <div class="hero-overlay">

        <div class="hero-content">

            <h1>
                Community Disaster Alert System
            </h1>

            <p>
                Stay informed, report emergencies, find safe shelters,
                and connect with emergency services during disaster situations.
            </p>

            <div class="hero-buttons">

                <a href="${pageContext.request.contextPath}/auth/login.jsp"
                   class="hero-btn login-btn">
                    <i class="fa-solid fa-right-to-bracket"></i>
                    Login
                </a>

                <a href="${pageContext.request.contextPath}/auth/register.jsp"
                   class="hero-btn register-btn">
                    <i class="fa-solid fa-user-plus"></i>
                    Register
                </a>

            </div>

        </div>

    </div>

</section>

<section class="home-stats">

    <div class="stat-box">
        <h2>24/7</h2>
        <p>Emergency Support</p>
    </div>

    <div class="stat-box">
        <h2>Real-Time</h2>
        <p>Disaster Alerts</p>
    </div>

    <div class="stat-box">
        <h2>Safe</h2>
        <p>Shelter Information</p>
    </div>

    <div class="stat-box">
        <h2>Fast</h2>
        <p>Incident Reporting</p>
    </div>

</section>

<section class="features-section">

    <h2 class="section-title">
        System Features
    </h2>

    <div class="features-grid">

        <div class="feature-card">
            <i class="fa-solid fa-bell"></i>
            <h3>Disaster Alerts</h3>
            <p>
                Receive important warnings about floods, landslides,
                fires, storms and other emergencies.
            </p>
        </div>

        <div class="feature-card">
            <i class="fa-solid fa-triangle-exclamation"></i>
            <h3>Incident Reports</h3>
            <p>
                Citizens can quickly report emergency incidents
                to responsible officers.
            </p>
        </div>

        <div class="feature-card">
            <i class="fa-solid fa-house-medical"></i>
            <h3>Safe Shelters</h3>
            <p>
                Find nearby shelters with capacity and contact details
                during disaster situations.
            </p>
        </div>

        <div class="feature-card">
            <i class="fa-solid fa-phone-volume"></i>
            <h3>Emergency Contacts</h3>
            <p>
                Access police, ambulance, fire brigade and disaster
                management contact details.
            </p>
        </div>

    </div>

</section>

<section class="how-section">

    <h2 class="section-title">
        How It Works
    </h2>

    <div class="steps-grid">

        <div class="step-card">
            <span>01</span>
            <h3>Register</h3>
            <p>Create your citizen account.</p>
        </div>

        <div class="step-card">
            <span>02</span>
            <h3>Login</h3>
            <p>Access your secure dashboard.</p>
        </div>

        <div class="step-card">
            <span>03</span>
            <h3>Report</h3>
            <p>Submit incident reports instantly.</p>
        </div>

        <div class="step-card">
            <span>04</span>
            <h3>Get Help</h3>
            <p>Use alerts, shelters and contacts.</p>
        </div>

    </div>

</section>

<footer class="home-footer">

    <h3>Community Disaster Alert System</h3>

    <p>
        Developed using Java, JSP, Servlet, MySQL and Apache Tomcat 9
    </p>

    <p>
        © 2026 All Rights Reserved
    </p>

</footer>

</body>
</html>