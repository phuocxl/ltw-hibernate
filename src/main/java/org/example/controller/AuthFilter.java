package org.example.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        String path = request.getRequestURI();
        HttpSession session = request.getSession(false);

        if (path.endsWith("login.jsp") || path.endsWith("register.jsp")
                || path.contains("/assets/") || path.contains("/css/")
                || path.contains("/js/") || path.endsWith("login") || path.endsWith("register")) {
            chain.doFilter(req, res);
            return;
        }

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String role = (String) session.getAttribute("role");

        // Nếu role = user mà vào /admin → chặn
        if ("user".equalsIgnoreCase(role) && path.contains("/admin/")) {
            response.sendRedirect(request.getContextPath() + "/home.jsp");
            return;
        }

        chain.doFilter(req, res);
    }
    }
