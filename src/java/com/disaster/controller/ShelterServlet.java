package com.disaster.controller;

import com.disaster.dao.ShelterDAO;
import com.disaster.model.Shelter;
import com.disaster.model.User;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/shelters")
public class ShelterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ShelterDAO shelterDAO;

    @Override
    public void init() {
        shelterDAO = new ShelterDAO();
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

        List<Shelter> shelterList = shelterDAO.getAllShelters();
        request.setAttribute("shelterList", shelterList);

        if ("ADMIN".equals(user.getRole())) {

            request.getRequestDispatcher("/admin/shelters/list.jsp")
                   .forward(request, response);

        } else if ("OFFICER".equals(user.getRole())) {

            request.getRequestDispatcher("/officer/shelters/list.jsp")
                   .forward(request, response);

        } else {

            request.getRequestDispatcher("/citizen/shelters/list.jsp")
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

            addShelter(request, response);

        } else if ("update".equals(action)) {

            updateShelter(request, response);

        } else if ("delete".equals(action)) {

            deleteShelter(request, response);

        } else {

            response.sendRedirect(request.getContextPath() + "/shelters");
        }
    }

    private void addShelter(HttpServletRequest request,
                            HttpServletResponse response)
            throws IOException, ServletException {

        Shelter shelter = new Shelter();

        shelter.setShelterName(request.getParameter("shelterName"));
        shelter.setAddress(request.getParameter("address"));
        shelter.setDistrict(request.getParameter("district"));
        shelter.setCapacity(Integer.parseInt(request.getParameter("capacity")));
        shelter.setAvailableSpace(Integer.parseInt(request.getParameter("availableSpace")));
        shelter.setContactNumber(request.getParameter("contactNumber"));

        boolean success = shelterDAO.addShelter(shelter);

        if (success) {

            request.getSession().setAttribute(
                    "successMessage",
                    "Shelter added successfully.");

            response.sendRedirect(request.getContextPath() + "/shelters");

        } else {

            request.setAttribute(
                    "errorMessage",
                    "Failed to save shelter.");

            request.getRequestDispatcher("/admin/shelters/add.jsp")
                   .forward(request, response);
        }
    }

    private void updateShelter(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException, ServletException {

        Shelter shelter = new Shelter();

        shelter.setShelterId(Integer.parseInt(request.getParameter("shelterId")));
        shelter.setShelterName(request.getParameter("shelterName"));
        shelter.setAddress(request.getParameter("address"));
        shelter.setDistrict(request.getParameter("district"));
        shelter.setCapacity(Integer.parseInt(request.getParameter("capacity")));
        shelter.setAvailableSpace(Integer.parseInt(request.getParameter("availableSpace")));
        shelter.setContactNumber(request.getParameter("contactNumber"));

        boolean success = shelterDAO.updateShelter(shelter);

        if (success) {

            request.getSession().setAttribute(
                    "successMessage",
                    "Shelter updated successfully.");

            response.sendRedirect(request.getContextPath() + "/shelters");

        } else {

            request.setAttribute(
                    "errorMessage",
                    "Failed to update shelter.");

            request.getRequestDispatcher(
                    "/admin/shelters/edit.jsp?id=" + shelter.getShelterId())
                   .forward(request, response);
        }
    }

    private void deleteShelter(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException {

        int shelterId = Integer.parseInt(request.getParameter("shelterId"));

        boolean success = shelterDAO.deleteShelter(shelterId);

        if (success) {

            request.getSession().setAttribute(
                    "successMessage",
                    "Shelter deleted successfully.");

        } else {

            request.getSession().setAttribute(
                    "errorMessage",
                    "Failed to delete shelter.");
        }

        response.sendRedirect(request.getContextPath() + "/shelters");
    }
}