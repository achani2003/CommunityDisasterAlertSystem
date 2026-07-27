package com.disaster.filter;

import com.disaster.model.User;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebFilter({
    "/admin/*",
    "/officer/*",
    "/citizen/*"
})
public class AuthorizationFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig)
            throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req =
                (HttpServletRequest) request;

        HttpServletResponse res =
                (HttpServletResponse) response;

        HttpSession session =
                req.getSession(false);

        if (session == null
                || session.getAttribute("loggedUser") == null) {

            res.sendRedirect(
                    req.getContextPath()
                    + "/auth/login.jsp");

            return;
        }

        User user =
                (User) session.getAttribute("loggedUser");

        String uri = req.getRequestURI();

        String role = user.getRole();

        boolean authorized = false;

        if ("ADMIN".equals(role)
                && uri.contains("/admin/")) {

            authorized = true;

        } else if ("OFFICER".equals(role)
                && uri.contains("/officer/")) {

            authorized = true;

        } else if ("CITIZEN".equals(role)
                && uri.contains("/citizen/")) {

            authorized = true;
        }

        if (authorized) {

            chain.doFilter(request, response);

        } else {

            res.sendRedirect(
                    req.getContextPath()
                    + "/error/403.jsp");
        }
    }

    @Override
    public void destroy() {
    }
}