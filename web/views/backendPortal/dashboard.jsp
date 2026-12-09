<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession, model.entity.User,java.util.List" %>


<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Dashboard</title>
        <%@ include file="/views/required/header.jsp"%>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css" />
        
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">

                    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap">
                        <div class="dashboard-header">
                            <h1 class="display-5 fw-bold mb-0">Dashboard</h1>
                            <p class="lead text-muted mb-0">Welcome back, <strong>${user.name}</strong>! Here's an overview of your business.</p>
                        </div>
                        <form method="get" action="dashboard" class="mb-0 ms-auto" style="min-width: 320px;">
                            <div class="row g-2 align-items-end flex-nowrap">
                                <div class="col-auto">                                  
                                </div>
                                <div class="col-auto">
                                    <select name="filter" id="filter" class="form-select" onchange="this.form.submit()">
                                        <option value="daily" <%= "daily".equals(request.getAttribute("filter")) ? "selected" : "" %>>Daily</option>
                                        <option value="monthly" <%= "monthly".equals(request.getAttribute("filter")) ? "selected" : "" %>>Monthly</option>
                                        <option value="yearly" <%= "yearly".equals(request.getAttribute("filter")) ? "selected" : "" %>>Yearly</option>
                                    </select>
                                </div>
                                <div class="col-auto">
                                    <% if ("daily".equals(request.getAttribute("filter"))) { %>
                                        <input type="date" name="date" class="form-control" value="<%= request.getAttribute("date") %>" onchange="this.form.submit()"/>
                                    <% } else if ("monthly".equals(request.getAttribute("filter"))) { %>
                                        <input type="month" name="month" class="form-control" value="<%= request.getAttribute("month") %>" onchange="this.form.submit()"/>
                                    <% } else if ("yearly".equals(request.getAttribute("filter"))) { %>
                                        <input type="number" name="year" class="form-control" min="2000" max="2100" value="<%= request.getAttribute("year") %>" onchange="this.form.submit()"/>
                                    <% } %>
                                </div>
                            </div>
                        </form>
                    </div>

                    <div class="row g-4">
                        <div class="col-md-4">
                            <div class="card text-center shadow-sm border-0" style="background: #e3f2fd;">
                                <div class="card-body">
                                    <i class="fa fa-shopping-cart fa-2x text-primary mb-2"></i>
                                    <h5>Total Orders</h5>
                                    <h2 class="fw-bold"><%= request.getAttribute("totalOrders") %></h2>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-center shadow-sm border-0" style="background: #ffe0e0;">
                                <div class="card-body">
                                    <i class="fa fa-times-circle fa-2x text-danger mb-2"></i>
                                    <h5>Total Cancelled Orders</h5>
                                    <h2 class="fw-bold"><%= request.getAttribute("totalCancelledOrders") %></h2>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-center shadow-sm border-0" style="background: #e8f5e9;">
                                <div class="card-body">
                                    <i class="fa fa-users fa-2x text-success mb-2"></i>
                                    <h5>New Customers</h5>
                                    <h2 class="fw-bold"><%= request.getAttribute("totalCustomers") %></h2>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row g-4 mt-2">
                        <div class="col-md-4">
                            <div class="card text-center shadow-sm border-0" style="background: #fff3e0;">
                                <div class="card-body">
                                    <i class="fa fa-box fa-2x text-warning mb-2"></i>
                                    <h5>Total Product Types</h5>
                                    <h2 class="fw-bold"><%= request.getAttribute("totalProductTypes") %></h2>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-center shadow-sm border-0" style="background: #ffebee;">
                                <div class="card-body">
                                    <i class="fa fa-exclamation-triangle fa-2x text-danger mb-2"></i>
                                    <h5>Low Stock (&lt; 50)</h5>
                                    <h2 class="fw-bold"><%= request.getAttribute("lowStockProducts") %></h2>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-center shadow-sm border-0" style="background: #ede7f6;">
                                <div class="card-body">
                                    <i class="fa fa-times-circle fa-2x text-secondary mb-2"></i>
                                    <h5>Out of Stock</h5>
                                    <h2 class="fw-bold"><%= request.getAttribute("outOfStockProducts") %></h2>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="mt-5">
                        <h4 class="fw-bold mb-3">Sold by Category</h4>
                        <div class="table-responsive">
                            <table class="table align-middle">
                                <thead>
                                    <tr>
                                        <th>Category</th>
                                        <th>Sales Amount</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% List<Object[]> salesByCategory = (List<Object[]>) request.getAttribute("salesByCategory");
                                       if (salesByCategory != null) {
                                           for (Object[] row : salesByCategory) { %>
                                    <tr>
                                        <td><%= row[0] %></td>
                                        <td>RM <%= row[1] %></td>
                                    </tr>
                                    <%   }
                                       }
                                    %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </main>  
        </div>
    </body>
</html>
