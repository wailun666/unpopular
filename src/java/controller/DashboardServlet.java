/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.time.temporal.TemporalAdjusters;
import java.util.List;
import model.dao.CustomerDAO;
import model.dao.OrderDAO;
import model.dao.ProductDAO;

/**
 *
 * @author wailu
 */
@WebServlet("/cms/dashboard")
public class DashboardServlet extends HttpServlet {
    
    @EJB
    private CustomerDAO custDAO;
    
    @EJB
    private ProductDAO productDAO;   
    
    @EJB
    private OrderDAO orderDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String filter = request.getParameter("filter");
        String dateStr = request.getParameter("date");
        String monthStr = request.getParameter("month");
        String yearStr = request.getParameter("year");
        LocalDate today = LocalDate.now();
        LocalDate startDate = null, endDate = null;
        java.util.Date start = null, end = null;

        if (filter == null) filter = "daily";

        switch (filter) {
            case "monthly":
                // monthStr format: yyyy-MM
                if (monthStr == null) monthStr = today.toString().substring(0, 7);
                startDate = LocalDate.parse(monthStr + "-01");
                endDate = startDate.with(TemporalAdjusters.lastDayOfMonth());
                start = java.sql.Timestamp.valueOf(startDate.atStartOfDay());
                end = java.sql.Timestamp.valueOf(endDate.plusDays(1).atStartOfDay().minusNanos(1));
                request.setAttribute("month", monthStr);
                break;
            case "yearly":
                // yearStr format: yyyy
                if (yearStr == null) yearStr = String.valueOf(today.getYear());
                int year = Integer.parseInt(yearStr);
                startDate = LocalDate.of(year, 1, 1);
                endDate = LocalDate.of(year, 12, 31);
                start = java.sql.Timestamp.valueOf(startDate.atStartOfDay());
                end = java.sql.Timestamp.valueOf(endDate.plusDays(1).atStartOfDay().minusNanos(1));
                request.setAttribute("year", yearStr);
                break;
            default:
                if (dateStr == null) dateStr = today.toString();
                LocalDate day = LocalDate.parse(dateStr);
                start = java.sql.Timestamp.valueOf(day.atStartOfDay());
                end = java.sql.Timestamp.valueOf(day.plusDays(1).atStartOfDay().minusNanos(1));
                request.setAttribute("date", dateStr);
        }

        long totalOrders = orderDAO.countOrdersByDateRange(start, end);
        long totalCancelledOrders = orderDAO.countCancelledOrdersByDateRange(start, end);
        long totalCustomers = custDAO.countCustomersByDateRange(start, end);
        List<Object[]> salesByCategory = orderDAO.getSalesByCategory(start, end);

       
        long totalProductTypes = productDAO.countTotalProductTypes();
        long lowStockProducts = productDAO.countLowStockProducts();
        long outOfStockProducts = productDAO.countOutOfStockProducts();

        
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("totalCancelledOrders", totalCancelledOrders);
        request.setAttribute("totalCustomers", totalCustomers);
        request.setAttribute("salesByCategory", salesByCategory);
        request.setAttribute("totalProductTypes", totalProductTypes);
        request.setAttribute("lowStockProducts", lowStockProducts);
        request.setAttribute("outOfStockProducts", outOfStockProducts);
        request.setAttribute("filter", filter);

   
        request.getRequestDispatcher("/views/backendPortal/dashboard.jsp").forward(request, response);
    }
}

