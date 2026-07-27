package com.disaster.controller;

import com.disaster.dao.UserDAO;
import com.disaster.model.User;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/users")
public class UserServlet extends HttpServlet {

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

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
            return;
        }

        User loggedUser = (User) session.getAttribute("loggedUser");

        if (!"ADMIN".equals(loggedUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/error/403.jsp");
            return;
        }

        List<User> userList = userDAO.getAllUsers();

        request.setAttribute("userList", userList);

        request.getRequestDispatcher("/admin/users/list.jsp")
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

        User loggedUser = (User) session.getAttribute("loggedUser");

        if (!"ADMIN".equals(loggedUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/error/403.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addUser(request, response);
        } else if ("update".equals(action)) {
            updateUser(request, response);
        } else if ("delete".equals(action)) {
            deleteUser(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/users");
        }
    }

    private void addUser(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException, ServletException {

        User user = new User();

        user.setFullName(request.getParameter("fullName"));
        user.setEmail(request.getParameter("email"));
        user.setPassword(request.getParameter("password"));
        user.setPhone(request.getParameter("phone"));
        user.setAddress(request.getParameter("address"));
        user.setRole(request.getParameter("role"));
        user.setStatus(request.getParameter("status"));

        boolean success = userDAO.addUser(user);

        if (success) {
            request.getSession().setAttribute(
                    "successMessage",
                    "User added successfully.");
            response.sendRedirect(request.getContextPath() + "/users");
        } else {
            request.setAttribute(
                    "errorMessage",
                    "Failed to add user. Email may already exist.");
            request.getRequestDispatcher("/admin/users/add.jsp")
                   .forward(request, response);
        }
    }

    private void updateUser(HttpServletRequest request,
                            HttpServletResponse response)
            throws IOException, ServletException {

        User user = new User();

        user.setUserId(Integer.parseInt(request.getParameter("userId")));
        user.setFullName(request.getParameter("fullName"));
        user.setEmail(request.getParameter("email"));
        user.setPassword(request.getParameter("password"));
        user.setPhone(request.getParameter("phone"));
        user.setAddress(request.getParameter("address"));
        user.setRole(request.getParameter("role"));
        user.setStatus(request.getParameter("status"));

        boolean success = userDAO.updateUser(user);

        if (success) {
            request.getSession().setAttribute(
                    "successMessage",
                    "User updated successfully.");
            response.sendRedirect(request.getContextPath() + "/users");
        } else {
            request.setAttribute(
                    "errorMessage",
                    "Failed to update user.");
            request.getRequestDispatcher(
                    "/admin/users/edit.jsp?id=" + user.getUserId())
                   .forward(request, response);
        }
    }

    private void deleteUser(HttpServletRequest request,
                            HttpServletResponse response)
            throws IOException {

        int userId = Integer.parseInt(request.getParameter("userId"));

        boolean success = userDAO.deleteUser(userId);

        if (success) {
            request.getSession().setAttribute(
                    "successMessage",
                    "User deleted successfully.");
        } else {
            request.getSession().setAttribute(
                    "errorMessage",
                    "Failed to delete user.");
        }

        response.sendRedirect(request.getContextPath() + "/users");
    }
}