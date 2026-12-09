package controller;

import java.io.IOException;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.Map;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.math.BigDecimal;
import java.util.List;
import model.dao.OrderDAO;

@WebServlet(name = "SalesReportServlet", urlPatterns = {"/cms/report"})
public class SalesReportServlet extends HttpServlet {

    @EJB
    private OrderDAO orderDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String reportType = request.getParameter("type");
            if (reportType == null) {
                reportType = "daily";
            }
            
            String fromDate = request.getParameter("fromDate");
            String toDate = request.getParameter("toDate");
            
            Map<String, String> dateRange = setDefaultDateRangeIfNeeded(reportType, fromDate, toDate);
            
            fromDate = dateRange.get("fromDate");
            toDate = dateRange.get("toDate");
            
            Map<String, Object> salesStats = null;
            List<Map<String, Object>> top10Products = null;
            
            switch (reportType) {
                case "daily":
                    salesStats = orderDAO.getDailySalesStatsByDateRange(fromDate, toDate);
                    break;
                case "monthly":
                    salesStats = orderDAO.getMonthlySalesStatsByDateRange(fromDate, toDate);
                    break;
                case "yearly":
                    salesStats = orderDAO.getYearlySalesStatsByDateRange(fromDate, toDate);
                    break;
                case "top10":
                    break;
            }
            
            top10Products = orderDAO.getTop10ProductsByDateRange(fromDate, toDate);
            request.setAttribute("top10Products", top10Products);
            
            if (reportType.equals("top10") && salesStats == null) {
                salesStats = new HashMap<>();
                salesStats.put("totalRevenue", BigDecimal.ZERO);
                salesStats.put("orderCount", 0);
                
                if (top10Products != null && !top10Products.isEmpty()) {
                    BigDecimal totalRevenue = BigDecimal.ZERO;
                    for (Map<String, Object> product : top10Products) {
                        BigDecimal revenue = (BigDecimal) product.get("totalRevenue");
                        if (revenue != null) {
                            totalRevenue = totalRevenue.add(revenue);
                        }
                    }
                    salesStats.put("totalRevenue", totalRevenue);
                    salesStats.put("orderCount", top10Products.size());
                }
            }
            
            request.setAttribute("salesStats", salesStats);
            request.setAttribute("reportType", reportType);
            request.setAttribute("fromDate", fromDate);
            request.setAttribute("toDate", toDate);
            
            if ("daily".equals(reportType)) {
                request.setAttribute("period", "daily");
            } else if ("monthly".equals(reportType)) {
                request.setAttribute("period", "monthly");
            } else if ("yearly".equals(reportType)) {
                request.setAttribute("period", "yearly");
            } else if ("top10".equals(reportType)) {
                request.setAttribute("period", "top10");
            }
            
            request.getRequestDispatcher("/views/backendPortal/salesReport.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/views/backendPortal/dashboard.jsp");
        }
    }
    
    private Map<String, String> setDefaultDateRangeIfNeeded(String reportType, String fromDate, String toDate) {
        Map<String, String> result = new HashMap<>();
        result.put("fromDate", fromDate);
        result.put("toDate", toDate);
        
        if ((fromDate == null || fromDate.isEmpty()) && (toDate == null || toDate.isEmpty())) {
            LocalDate today = LocalDate.now();
            
            switch (reportType) {
                case "daily":
                    DateTimeFormatter dailyFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
                    result.put("fromDate", today.format(dailyFormatter));
                    result.put("toDate", today.format(dailyFormatter));
                    break;
                    
                case "monthly":
                    DateTimeFormatter monthlyFormatter = DateTimeFormatter.ofPattern("yyyy-MM");
                    String currentMonth = today.format(monthlyFormatter);
                    result.put("fromDate", currentMonth);
                    result.put("toDate", currentMonth);
                    break;
                    
                case "yearly":
                    int currentYear = today.getYear();
                    result.put("fromDate", String.valueOf(currentYear));
                    result.put("toDate", String.valueOf(currentYear));
                    break;
                    
                case "top10":
                    DateTimeFormatter defaultFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
                    result.put("fromDate", today.minusDays(30).format(defaultFormatter));
                    result.put("toDate", today.format(defaultFormatter));
                    break;
            }
        }
        else if (fromDate == null || fromDate.isEmpty()) {
            if (toDate != null && !toDate.isEmpty()) {
                switch (reportType) {
                    case "daily":
                        result.put("fromDate", toDate);
                        break;
                        
                    case "monthly":
                        result.put("fromDate", toDate);
                        break;
                        
                    case "yearly":
                        result.put("fromDate", toDate);
                        break;
                        
                    case "top10":
                        try {
                            LocalDate endDate = LocalDate.parse(toDate);
                            result.put("fromDate", endDate.minusDays(30).format(DateTimeFormatter.ofPattern("yyyy-MM-dd")));
                        } catch (Exception e) {
                            LocalDate today = LocalDate.now();
                            result.put("fromDate", today.minusDays(30).format(DateTimeFormatter.ofPattern("yyyy-MM-dd")));
                            result.put("toDate", today.format(DateTimeFormatter.ofPattern("yyyy-MM-dd")));
                        }
                        break;
                }
            }
        }
        
        if (reportType.equals("monthly") && fromDate != null && toDate != null) {
            try {
                if (fromDate.matches("\\d{4}-\\d{2}")) {
                } else if (fromDate.matches("\\d{4}-\\d{2}-\\d{2}")) {
                    LocalDate date = LocalDate.parse(fromDate);
                    fromDate = date.format(DateTimeFormatter.ofPattern("yyyy-MM"));
                    result.put("fromDate", fromDate);
                }
                
                if (toDate.matches("\\d{4}-\\d{2}")) {
                } else if (toDate.matches("\\d{4}-\\d{2}-\\d{2}")) {
                    LocalDate date = LocalDate.parse(toDate);
                    toDate = date.format(DateTimeFormatter.ofPattern("yyyy-MM"));
                    result.put("toDate", toDate);
                }
            } catch (Exception e) {
            }
        } else if (reportType.equals("yearly") && fromDate != null && toDate != null) {
            try {
                if (fromDate.matches("\\d{4}")) {
                } else if (fromDate.matches("\\d{4}-\\d{2}") || fromDate.matches("\\d{4}-\\d{2}-\\d{2}")) {
                    if (fromDate.matches("\\d{4}-\\d{2}")) {
                        fromDate = fromDate.substring(0, 4);
                    } else {
                        LocalDate date = LocalDate.parse(fromDate);
                        fromDate = String.valueOf(date.getYear());
                    }
                    result.put("fromDate", fromDate);
                }
                
                if (toDate.matches("\\d{4}")) {
                } else if (toDate.matches("\\d{4}-\\d{2}") || toDate.matches("\\d{4}-\\d{2}-\\d{2}")) {
                    if (toDate.matches("\\d{4}-\\d{2}")) {
                        toDate = toDate.substring(0, 4);
                    } else {
                        LocalDate date = LocalDate.parse(toDate);
                        toDate = String.valueOf(date.getYear());
                    }
                    result.put("toDate", toDate);
                }
            } catch (Exception e) {
            }
        }
        
        return result;
    }

}
