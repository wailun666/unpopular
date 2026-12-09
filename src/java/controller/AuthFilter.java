/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Filter.java to edit this template
 */
package controller;

import java.io.IOException;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author jieer
 */
@WebFilter(filterName = "AuthFilter", urlPatterns = {"/*"})
public class AuthFilter implements Filter {

    private static final boolean debug = true;

    // The filter configuration object we are associated with.  If
    // this value is null, this filter instance is not currently
    // configured. 
    private FilterConfig filterConfig = null;

    public AuthFilter() {
    }

    public void doFilter(ServletRequest request, ServletResponse response,
            FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession();

        //current path
        String path = req.getRequestURI();

        //backend - allow access without login if path that ends with the string 
        String[] cmsPath = {
            "/user", "/user?action=resetPassword"
        };
        //frontend - allow access without login if path that contains with the string 
        String[] fePortalPath = {
            "/index", "/search", "/account", "/store"
        };
        
        if (path.equals(req.getContextPath() + "/")) {
            res.sendRedirect(req.getContextPath() + "/index");
            return;
        }

        
        if (path.contains("/css") || path.contains("/js") || path.contains("/views") 
                || path.contains("/images") || path.contains("/icomoon")) {
            chain.doFilter(request, response);
            return;
        }

        //if backend portal
        if (path.contains("/cms")) {
            if (session.getAttribute("user") == null) {
                for (String str : cmsPath) {
                    if (path.endsWith(str)) {
                        chain.doFilter(request, response);
                        return;
                    }
                }
                res.sendRedirect(req.getContextPath() + "/cms/user");
            } else {
                chain.doFilter(request, response);
            }
        } else {

            //if frontend portal
            if (session.getAttribute("loginCust") != null) {
                chain.doFilter(request, response);
            } else {
                for (String str : fePortalPath) {
                    if (path.contains(str)) {
                        chain.doFilter(request, response);
                        return;
                    }
                }
                if (!res.isCommitted()) {
                    session.setAttribute("lastVisited", req.getHeader("referer"));
                    res.sendRedirect(req.getContextPath() + "/account?action=login");
                }
            }

        }

    }

}