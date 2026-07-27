package com.disaster.controller;

import com.disaster.dao.UserDAO;
import com.disaster.model.User;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
        System.out.println("LoginServlet initialized");
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("LoginServlet doGet called");

        request.getRequestDispatcher("/auth/login.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("LoginServlet doPost called");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        System.out.println("EMAIL = " + email);
        System.out.println("PASSWORD = " + password);

        User user = userDAO.login(email, password);

        System.out.println("USER OBJECT = " + user);

        if (user != null) {

            System.out.println("LOGIN SUCCESS");
            System.out.println("ROLE = " + user.getRole());

            HttpSession session = request.getSession();
            session.setAttribute("loggedUser", user);

            if ("ADMIN".equals(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");

            } else if ("OFFICER".equals(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/dashboard");

            } else {
                response.sendRedirect(request.getContextPath() + "/dashboard");
            }

        } else {

            System.out.println("LOGIN FAILED: user is null");

            request.setAttribute("errorMessage", "Invalid Email or Password");

            request.getRequestDispatcher("/auth/login.jsp")
                   .forward(request, response);
        }
    }
}