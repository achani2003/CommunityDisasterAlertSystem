package com.disaster.util;

import com.disaster.model.User;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

public class SessionUtil {

    public static boolean isLoggedIn(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        return session != null
                && session.getAttribute("loggedUser") != null;
    }

    public static User getLoggedUser(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session != null) {
            return (User) session.getAttribute("loggedUser");
        }

        return null;
    }

    public static String getLoggedUserRole(HttpServletRequest request) {

        User user = getLoggedUser(request);

        if (user != null) {
            return user.getRole();
        }

        return null;
    }

    public static boolean isAdmin(HttpServletRequest request) {

        User user = getLoggedUser(request);

        return user != null
                && "ADMIN".equals(user.getRole());
    }

    public static boolean isOfficer(HttpServletRequest request) {

        User user = getLoggedUser(request);

        return user != null
                && "OFFICER".equals(user.getRole());
    }

    public static boolean isCitizen(HttpServletRequest request) {

        User user = getLoggedUser(request);

        return user != null
                && "CITIZEN".equals(user.getRole());
    }

    public static void logout(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session != null) {
            session.invalidate();
        }
    }
}