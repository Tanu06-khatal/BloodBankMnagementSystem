package com.bloodbank.filter;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
            
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        
        String loginURI = req.getContextPath() + "/login";
        String resources = req.getContextPath() + "/resources/";
        
        boolean loggedIn = false;
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            loggedIn = true;
        }

        boolean loginRequest = req.getRequestURI().equals(loginURI);
        boolean rootRequest = req.getRequestURI().equals(req.getContextPath() + "/");
        boolean resourceRequest = req.getRequestURI().startsWith(resources);

        if (loggedIn || loginRequest || rootRequest || resourceRequest) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect(loginURI);
        }
    }

    @Override
    public void destroy() {
    }
}
