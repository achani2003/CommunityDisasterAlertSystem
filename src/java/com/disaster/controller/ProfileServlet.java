package com.disaster.controller;

import com.disaster.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
            return;
        }

        request.getRequestDispatcher("/citizen/profile.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        User loggedUser = (User) session.getAttribute("loggedUser");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        loggedUser.setFullName(fullName);
        loggedUser.setEmail(email);
        loggedUser.setPhone(phone);
        loggedUser.setAddress(address);

        session.setAttribute("loggedUser", loggedUser);

        request.setAttribute("successMessage", "Profile updated successfully.");

        request.getRequestDispatcher("/citizen/profile.jsp")
                .forward(request, response);
    }
}