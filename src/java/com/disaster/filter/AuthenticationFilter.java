package com.disaster.filter;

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

@WebFilter("/*")
public class AuthenticationFilter implements Filter {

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

        String uri = req.getRequestURI();
        String contextPath = req.getContextPath();

        boolean loggedIn =
                session != null
                && session.getAttribute("loggedUser") != null;

        boolean publicRequest =
                uri.equals(contextPath + "/")
                || uri.equals(contextPath + "/index.jsp")
                || uri.equals(contextPath + "/login")
                || uri.equals(contextPath + "/register")
                || uri.equals(contextPath + "/auth/login.jsp")
                || uri.equals(contextPath + "/auth/register.jsp")
                || uri.equals(contextPath + "/auth/forgot-password.jsp")
                || uri.equals(contextPath + "/auth/reset-password.jsp")
                || uri.startsWith(contextPath + "/css/")
                || uri.startsWith(contextPath + "/js/")
                || uri.startsWith(contextPath + "/images/")
                || uri.startsWith(contextPath + "/error/");

        if (loggedIn || publicRequest) {

            chain.doFilter(request, response);

        } else {

            res.sendRedirect(
                    contextPath + "/auth/login.jsp");
        }
    }

    @Override
    public void destroy() {
    }
}