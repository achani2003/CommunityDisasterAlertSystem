package com.disaster.controller;

import com.disaster.dao.ContactDAO;
import com.disaster.model.Contact;
import com.disaster.model.User;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/contacts")
public class ContactServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ContactDAO contactDAO;

    @Override
    public void init() {
        contactDAO = new ContactDAO();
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

        User user = (User) session.getAttribute("loggedUser");

        List<Contact> contactList = contactDAO.getAllContacts();
        request.setAttribute("contactList", contactList);

        if ("ADMIN".equals(user.getRole())) {
            request.getRequestDispatcher("/admin/contacts/list.jsp")
                   .forward(request, response);
        } else {
            request.getRequestDispatcher("/citizen/contacts/list.jsp")
                   .forward(request, response);
        }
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

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addContact(request, response);
        } else if ("update".equals(action)) {
            updateContact(request, response);
        } else if ("delete".equals(action)) {
            deleteContact(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/contacts");
        }
    }

    private void addContact(HttpServletRequest request,
                            HttpServletResponse response)
            throws IOException, ServletException {

        Contact contact = new Contact();

        contact.setOrganizationName(request.getParameter("organizationName"));
        contact.setContactPerson(request.getParameter("contactPerson"));
        contact.setPhone(request.getParameter("phone"));
        contact.setEmail(request.getParameter("email"));
        contact.setDistrict(request.getParameter("district"));

        boolean success = contactDAO.addContact(contact);

        if (success) {

            request.getSession().setAttribute(
                    "successMessage",
                    "Emergency contact added successfully.");

            response.sendRedirect(request.getContextPath() + "/contacts");

        } else {

            request.setAttribute(
                    "errorMessage",
                    "Failed to save emergency contact.");

            request.getRequestDispatcher("/admin/contacts/add.jsp")
                   .forward(request, response);
        }
    }

    private void updateContact(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException, ServletException {

        Contact contact = new Contact();

        contact.setContactId(Integer.parseInt(request.getParameter("contactId")));
        contact.setOrganizationName(request.getParameter("organizationName"));
        contact.setContactPerson(request.getParameter("contactPerson"));
        contact.setPhone(request.getParameter("phone"));
        contact.setEmail(request.getParameter("email"));
        contact.setDistrict(request.getParameter("district"));

        boolean success = contactDAO.updateContact(contact);

        if (success) {

            request.getSession().setAttribute(
                    "successMessage",
                    "Emergency contact updated successfully.");

            response.sendRedirect(request.getContextPath() + "/contacts");

        } else {

            request.setAttribute(
                    "errorMessage",
                    "Failed to update emergency contact.");

            request.getRequestDispatcher(
                    "/admin/contacts/edit.jsp?id=" + contact.getContactId())
                   .forward(request, response);
        }
    }

    private void deleteContact(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException {

        int contactId =
                Integer.parseInt(request.getParameter("contactId"));

        boolean success =
                contactDAO.deleteContact(contactId);

        if (success) {

            request.getSession().setAttribute(
                    "successMessage",
                    "Emergency contact deleted successfully.");

        } else {

            request.getSession().setAttribute(
                    "errorMessage",
                    "Failed to delete emergency contact.");
        }

        response.sendRedirect(request.getContextPath() + "/contacts");
    }
}