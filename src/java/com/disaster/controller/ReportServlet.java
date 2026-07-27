package com.disaster.controller;

import com.disaster.dao.ReportDAO;
import com.disaster.model.Report;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/reports")
public class ReportServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ReportDAO reportDAO;

    @Override
    public void init() {
        reportDAO = new ReportDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/auth/login.jsp");
            return;
        }

        String type = request.getParameter("type");

        if (type == null) {
            type = "incidents";
        }

        if ("users".equals(type)) {

            List<Report> userReports =
                    reportDAO.getUserRoleReport();

            request.setAttribute("reportList", userReports);

            request.getRequestDispatcher(
                    "/admin/reports/users.jsp")
                    .forward(request, response);

        } else if ("alerts".equals(type)) {

            List<Report> alertReports =
                    reportDAO.getAlertTypeReport();

            request.setAttribute("reportList", alertReports);

            request.getRequestDispatcher(
                    "/admin/reports/alerts.jsp")
                    .forward(request, response);

        } else {

            List<Report> incidentReports =
                    reportDAO.getIncidentStatusReport();

            request.setAttribute("reportList", incidentReports);

            request.getRequestDispatcher(
                    "/admin/reports/incidents.jsp")
                    .forward(request, response);
        }
    }
}