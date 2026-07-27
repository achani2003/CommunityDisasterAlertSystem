package com.disaster.constant;

public class AppConstants {

    private AppConstants() {
    }

    // Application

    public static final String APP_NAME =
            "Community Disaster Alert System";

    public static final String APP_VERSION =
            "1.0";

    // User Roles

    public static final String ROLE_ADMIN =
            "ADMIN";

    public static final String ROLE_OFFICER =
            "OFFICER";

    public static final String ROLE_CITIZEN =
            "CITIZEN";

    // User Status

    public static final String STATUS_ACTIVE =
            "ACTIVE";

    public static final String STATUS_INACTIVE =
            "INACTIVE";

    // Incident Status

    public static final String INCIDENT_PENDING =
            "PENDING";

    public static final String INCIDENT_VERIFIED =
            "VERIFIED";

    public static final String INCIDENT_IN_PROGRESS =
            "IN_PROGRESS";

    public static final String INCIDENT_RESOLVED =
            "RESOLVED";

    public static final String INCIDENT_REJECTED =
            "REJECTED";

    // Alert Status

    public static final String ALERT_ACTIVE =
            "ACTIVE";

    public static final String ALERT_EXPIRED =
            "EXPIRED";

    // Session

    public static final String SESSION_USER =
            "loggedUser";

    // JSP Pages

    public static final String LOGIN_PAGE =
            "/auth/login.jsp";

    public static final String REGISTER_PAGE =
            "/auth/register.jsp";

    public static final String ACCESS_DENIED_PAGE =
            "/error/403.jsp";

    public static final String ERROR_PAGE =
            "/error/500.jsp";

    // Upload Folders

    public static final String INCIDENT_UPLOAD_FOLDER =
            "uploads/incidents/";

    public static final String PROFILE_UPLOAD_FOLDER =
            "uploads/profiles/";
}