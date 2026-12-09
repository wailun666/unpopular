<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Collections"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Sales Report</title>
        <%@ include file="/views/required/header.jsp"%>

        <style>
            .report-section {
                margin-bottom: 2rem;
            }
            .stats-card {
                background-color: #f8f9fa;
                border-radius: 10px;
                padding: 1.5rem;
                margin-bottom: 1rem;
            }
            .export-buttons {
                margin-left: 1rem;
            }
            .date-range-form {
                margin-bottom: 1.5rem;
                padding: 1rem;
                background-color: #f8f9fa;
                border-radius: 8px;
            }
            .date-range-form .row {
                align-items: flex-end;
            }
            .date-range-text {
                font-size: 0.9rem;
                color: #6c757d;
                margin-top: 0.5rem;
                font-style: italic;
            }
            .card-header {
                border-bottom: 1px solid rgba(0, 0, 0, 0.125);
                background-color: #f8f9fa;
            }
            .card {
                margin-bottom: 1.5rem;
                border-radius: 8px;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
            }
        </style>
    </head>
    <body>
        <%
            // get sales           
            Map<String, Object> salesStats = (Map<String, Object>) request.getAttribute("salesStats");
            List<Map<String, Object>> top10Products = (List<Map<String, Object>>) request.getAttribute("top10Products");
            String reportType = (String) request.getAttribute("reportType");
            String period = (String) request.getAttribute("period");
            if (period == null) {
                if ("monthly".equals(reportType)) {
                    period = "monthly";
                } else if ("yearly".equals(reportType)) {
                    period = "yearly";
                } else if ("top10".equals(reportType)) {
                    period = "top10";
                } else {
                    period = "daily";
                }
            }
            String fromDate = (String) request.getAttribute("fromDate");
            String toDate = (String) request.getAttribute("toDate");
            
            String dateRangeText = "";
            if (fromDate != null && toDate != null) {
                if (reportType.equals("daily")) {
                    dateRangeText = "Showing data from " + fromDate + " to " + toDate;
                } else if (reportType.equals("monthly")) {
                    dateRangeText = "Showing data from " + fromDate + " to " + toDate;
                } else if (reportType.equals("yearly")) {
                    dateRangeText = "Showing data from " + fromDate + " to " + toDate;
                } else if (reportType.equals("top10")) {
                    dateRangeText = "Top 10 products from " + fromDate + " to " + toDate;
                }
            }
            
            // get totak revernue 
            BigDecimal totalRevenue = salesStats != null ? (BigDecimal) salesStats.get("totalRevenue") : BigDecimal.ZERO;
            Integer orderCount = salesStats != null ? (Integer) salesStats.get("orderCount") : 0;
        %>

        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-lg-2 px-md-4 py-4">
                    <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                        <h1 class="h2">Sales Report</h1>
                        <div class="btn-toolbar mb-2 mb-md-0">
                            <!-- Report Type Buttons -->
                            <div class="btn-group me-2">
                                <a href="?type=daily" class="btn btn-sm btn-outline-secondary ${reportType == 'daily' ? 'active' : ''}">Daily Sales</a>
                                <a href="?type=monthly" class="btn btn-sm btn-outline-secondary ${reportType == 'monthly' ? 'active' : ''}">Monthly Sales</a>
                                <a href="?type=yearly" class="btn btn-sm btn-outline-secondary ${reportType == 'yearly' ? 'active' : ''}">Yearly Sales</a>
                                <a href="?type=top10" class="btn btn-sm btn-outline-secondary ${reportType == 'top10' ? 'active' : ''}">Top Products Only</a>
                            </div>

                            <!-- Export Button -->
                            <div class="export-buttons">
                                <button type="button" class="btn btn-sm btn-outline-secondary" id="exportExcel" value="Sales Report">
                                    <i class="bi bi-file-excel"></i> Export Excel
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- Date Range Form -->
                    <div class="date-range-form">
                        <form id="reportRangeForm" method="get" action="${pageContext.request.contextPath}/cms/report">
                            <input type="hidden" name="type" id="reportTypeInput" value="${reportType}">
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label for="fromDate">From:</label>
                                        <% if (reportType.equals("daily") || reportType.equals("top10")) { %>
                                        <input type="date" class="form-control" id="fromDate" name="fromDate" value="${fromDate}">
                                        <% } else if (reportType.equals("monthly")) { %>
                                        <input type="month" class="form-control" id="fromDate" name="fromDate" value="${fromDate}">
                                        <% } else if (reportType.equals("yearly")) { %>
                                        <input type="number" class="form-control" id="fromDate" name="fromDate" min="2000" max="2099" value="${fromDate}" placeholder="YYYY">
                                        <% } %>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label for="toDate">To:</label>
                                        <% if (reportType.equals("daily") || reportType.equals("top10")) { %>
                                        <input type="date" class="form-control" id="toDate" name="toDate" value="${toDate}">
                                        <% } else if (reportType.equals("monthly")) { %>
                                        <input type="month" class="form-control" id="toDate" name="toDate" value="${toDate}">
                                        <% } else if (reportType.equals("yearly")) { %>
                                        <input type="number" class="form-control" id="toDate" name="toDate" min="2000" max="2099" value="${toDate}" placeholder="YYYY">
                                        <% } %>
                                    </div>
                                </div>
                                <div class="col-md-4 d-flex">
                                    <button type="submit" class="btn btn-primary me-2">Apply</button>
                                    <a href="?type=${reportType}" class="btn btn-outline-secondary">Reset</a>
                                </div>
                            </div>

                            <% if (!dateRangeText.isEmpty()) { %>
                            <div class="date-range-text">${dateRangeText}</div>
                            <% } %>
                        </form>
                    </div>
                    <% if ("top10".equals(reportType)) { %>
                    <div class="report-section">
                        <div class="row">
                            <% if (top10Products != null && !top10Products.isEmpty()) {
                                String[] colors = {"#e8f5e9", "#e3f2fd", "#fff3e0"};
                            
                                int cardCount = Math.min(top10Products.size(), 3);
                
                                for (int i = 0; i < cardCount; i++) { 
                                    Map<String, Object> product = top10Products.get(i);
                                    String productName = (String) product.get("productName");
                                    Number totalQuantity = (Number) product.get("totalQuantity");
                                    BigDecimal revenue = (BigDecimal) product.get("totalRevenue");
                                    if (revenue == null) revenue = BigDecimal.ZERO;
                            %>
                            <div class="col-md-4">
                                <div class="stats-card" style="background: <%=colors[i] %>;">
                                    <h4>Top <%= i+1 %> Product</h4>
                                    <h3><%= productName %></h3>
                                    <p>Quantity: <%= totalQuantity != null ? totalQuantity : 0 %></p>
                                </div>
                            </div>
                            <%   } 
            } else { %>
                            <div class="col-md-12">
                                <div class="stats-card">
                                    <h4>No Top Products Data Available</h4>
                                </div>
                            </div>
                            <% } %>
                        </div>
                    </div>
                    <% } else { %>
                    <!-- Default summary cards (not top10) -->
                    <div class="report-section">
                        <div class="row">
                            <div class="col-md-4">
                                <div class="stats-card" style="background: #e8f5e9;">
                                    <h4>Total Revenue</h4>
                                    <h2>RM <%= String.format("%.2f", totalRevenue) %></h2>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="stats-card" style="background: #e3f2fd;">
                                    <h4>Total Orders</h4>
                                    <h2><%= orderCount %></h2>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="stats-card" style="background: #fff3e0;">
                                    <h4>Average Order Value</h4>
                                    <%
                                        BigDecimal avgOrderValue = orderCount > 0
                                                ? totalRevenue.divide(new BigDecimal(orderCount), 2, BigDecimal.ROUND_HALF_UP)
                                                : BigDecimal.ZERO;
                                    %>
                                    <h2>RM <%= String.format("%.2f", avgOrderValue) %></h2>
                                </div>
                            </div>
                        </div>
                    </div>
                    <% } %>
                    <!-- Table View -->
                    <div class="card">
                        <div class="card-header bg-light">
                            <h5 class="mb-0">
                                <% if (reportType.equals("daily")) { %>
                                Daily Revenue Breakdown
                                <% } else if (reportType.equals("monthly")) { %>
                                Monthly Revenue Breakdown
                                <% } else if (reportType.equals("yearly")) { %>
                                Yearly Revenue Breakdown
                                <% } else if (reportType.equals("top10")) { %>
                                Top 10 Products Details
                                <% } %>
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-striped table-hover" id="reportTable">
                                    <thead class="table-dark">
                                        <tr>
                                            <% if (reportType.equals("daily")) { %>
                                            <th>Date</th>
                                            <th>Revenue (RM)</th>
                                                <% } else if (reportType.equals("monthly")) { %>
                                            <th>Month</th>
                                            <th>Revenue (RM)</th>
                                                <% } else if (reportType.equals("yearly")) { %>
                                            <th>Year</th>
                                            <th>Revenue (RM)</th>
                                                <% } else if (reportType.equals("top10")) { %>
                                            <th>Product</th>
                                            <th>Quantity</th>
                                            <th>Revenue (RM)</th>
                                                <% } %>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% if (reportType.equals("daily") && salesStats != null) { %>
                                        <% 
                                        Map<String, BigDecimal> dailyRevenue = (Map<String, BigDecimal>) salesStats.get("dailyRevenue");
                                        if (dailyRevenue != null) {
                                            for (Map.Entry<String, BigDecimal> entry : dailyRevenue.entrySet()) { 
                                        %>
                                        <tr>
                                            <td><%= entry.getKey() %></td>
                                            <td><%= String.format("%.2f", entry.getValue()) %></td>
                                        </tr>
                                        <% 
                                            }
                                        } else {
                                        %>
                                        <tr>
                                            <td colspan="2" class="text-center">No data available</td>
                                        </tr>
                                        <% } %>
                                        <% } else if (reportType.equals("monthly") && salesStats != null) { %>
                                        <% 
                                        Map<String, BigDecimal> monthlyRevenue = (Map<String, BigDecimal>) salesStats.get("monthlyRevenue");
                                        if (monthlyRevenue != null) {
                                            for (Map.Entry<String, BigDecimal> entry : monthlyRevenue.entrySet()) { 
                                        %>
                                        <tr>
                                            <td><%= entry.getKey() %></td>
                                            <td><%= String.format("%.2f", entry.getValue()) %></td>
                                        </tr>
                                        <% 
                                            }
                                        } else {
                                        %>
                                        <tr>
                                            <td colspan="2" class="text-center">No data available</td>
                                        </tr>
                                        <% } %>
                                        <% } else if (reportType.equals("yearly") && salesStats != null) { %>
                                        <% 
                                        Map<String, BigDecimal> yearlyRevenue = (Map<String, BigDecimal>) salesStats.get("yearlyRevenue");
                                        if (yearlyRevenue != null) {
                                            for (Map.Entry<String, BigDecimal> entry : yearlyRevenue.entrySet()) { 
                                        %>
                                        <tr>
                                            <td><%= entry.getKey() %></td>
                                            <td><%= String.format("%.2f", entry.getValue()) %></td>
                                        </tr>
                                        <% 
                                            }
                                        } else {
                                        %>
                                        <tr>
                                            <td colspan="2" class="text-center">No data available</td>
                                        </tr>
                                        <% } %>
                                        <% } else if (reportType.equals("top10")) { %>
                                        <% if (top10Products != null && !top10Products.isEmpty()) { 
                                            for (Map<String, Object> product : top10Products) { 
                                                BigDecimal revenue = (BigDecimal) product.get("totalRevenue");
                                                if (revenue == null) revenue = BigDecimal.ZERO;
                                        %>
                                        <tr>
                                            <td><%= product.get("productName") %></td>
                                            <td><%= product.get("totalQuantity") %></td>
                                            <td><%= String.format("%.2f", revenue) %></td>
                                        </tr>
                                        <% 
                                            }
                                        } else { 
                                        %>
                                        <tr>
                                            <td colspan="3" class="text-center">No data available</td>
                                        </tr>
                                        <% } %>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </main>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/xlsx@0.18.5/dist/xlsx.full.min.js"></script>

        <script>
            $(document).ready(function () {
                const form = document.getElementById('reportRangeForm');
                form.addEventListener('submit', function (e) {
                    const fromDateInput = document.getElementById('fromDate');
                    const toDateInput = document.getElementById('toDate');
                    const reportType = '<%= reportType != null ? reportType : "daily" %>';

                    if (fromDateInput.value && toDateInput.value) {
                        if (reportType === 'daily' || reportType === 'top10') {
                            const fromDate = new Date(fromDateInput.value);
                            const toDate = new Date(toDateInput.value);

                            if (fromDate > toDate) {
                                e.preventDefault();
                                alert('From date cannot be after To date!');
                                return false;
                            }
                        } else if (reportType === 'monthly') {
                            const [fromYear, fromMonth] = fromDateInput.value.split('-').map(Number);
                            const [toYear, toMonth] = toDateInput.value.split('-').map(Number);

                            if (fromYear > toYear || (fromYear === toYear && fromMonth > toMonth)) {
                                e.preventDefault();
                                alert('From month cannot be after To month!');
                                return false;
                            }
                        } else if (reportType === 'yearly') {
                            const fromYear = parseInt(fromDateInput.value);
                            const toYear = parseInt(toDateInput.value);

                            if (fromYear > toYear) {
                                e.preventDefault();
                                alert('From year cannot be after To year!');
                                return false;
                            }
                        }
                    }

                    return true;
                });

                $("#exportExcel").click(function () {
                    try {
                        const name = $(this).val();
                        let table = document.querySelector(".table-responsive table");
                        if (!table) {
                            alert("No table found to export!");
                            return;
                        }

                        let wb = XLSX.utils.book_new();
                        let ws = XLSX.utils.table_to_sheet(table);
                        let rowCount = table.rows.length;

                        if (rowCount <= 1) {
                            alert("No data found to export!");
                            return;
                        }

                        const reportType = '<%= reportType != null ? reportType : "daily" %>';
                        const fromDate = '<%= fromDate != null ? fromDate : "" %>';
                        const toDate = '<%= toDate != null ? toDate : "" %>';

                        let fileName = name + "_" + reportType;
                        if (fromDate && toDate) {
                            fileName += "_" + fromDate + "_to_" + toDate;
                        }

                        XLSX.utils.book_append_sheet(wb, ws, name);
                        XLSX.writeFile(wb, fileName + ".xlsx");
                    } catch (error) {
                        console.error("Export error:", error);
                        alert("Error exporting to Excel: " + error.message);
                    }
                });
            });
        </script>
    </body>
</html> 