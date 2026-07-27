package com.disaster.controller;

import com.disaster.dao.UserDAO;
import com.disaster.model.User;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/auth/register.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        User user = new User();
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPassword(password);
        user.setPhone(phone);
        user.setAddress(address);
        user.setRole("CITIZEN");
        user.setStatus("ACTIVE");

        boolean isRegistered = userDAO.register(user);

        if (isRegistered) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/auth/login.jsp?success=registered");
        } else {
            request.setAttribute(
                    "errorMessage",
                    "Registration failed. Email may already exist.");

            request.getRequestDispatcher("/auth/register.jsp")
                   .forward(request, response);
        }
    }
}