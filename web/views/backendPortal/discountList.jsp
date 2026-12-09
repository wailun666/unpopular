<%@ page language="java" contentType="text/html"
         pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="model.entity.Discounts"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@ page import="java.util.Date"%>

<!DOCTYPE html>

<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Promotion List</title>
        <%@ include file="/views/required/header.jsp"%>
    </head>
    <body>
        <%
            List<Discounts> discounts = (List<Discounts>) request.getAttribute("discounts");
            String optional = (String) request.getAttribute("optional");
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        %>
        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h2 class="mb-3">Promotion List</h2>

                    <!-- Success Alert -->
                    <%
                        String successMessage = (String) session.getAttribute("successMessage");
                        if (successMessage != null) {
                    %>
                    <div class="alert alert-success alert-dismissible fade show" role="alert" id="successAlert">
                        <%= successMessage %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <%
                        session.removeAttribute("successMessage");
                        }
                    %>

                    <!-- Error Alert -->
                    <%
                        String errorMessage = (String) session.getAttribute("errorMessage");
                        if (errorMessage != null) {
                    %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert" id="errorAlert">
                        <%= errorMessage %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <%
                        session.removeAttribute("errorMessage");
                        }
                    %>

                    <div class="card mb-4 content-inner">
                        <div class="card-header">
                            <h4>Search by</h4>
                        </div>
                        <div class="card-body">
                            <form action="<%= request.getContextPath() %>/cms/discount?action=list" method="GET">
                                <input type="hidden" name="action" value="list">
                                <div class="row">
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="code" class="form-label">Promotion Code</label>
                                        <input type="text" class="form-control" id="code" name="code" 
                                               value="<%=request.getParameter("code") != null ? request.getParameter("code") : ""%>">
                                    </div>
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="discountType" class="form-label">Promotion Type</label>
                                        <select class="form-select" id="discountType" name="discountType">
                                            <option value="">All</option>
                                            <option value="fixed" <%="fixed".equals(request.getParameter("discountType")) ? "selected" : ""%>>Fixed Amount</option>
                                            <option value="percentage" <%="percentage".equals(request.getParameter("discountType")) ? "selected" : ""%>>Percentage</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="isActive" class="form-label">Status</label>
                                        <select class="form-select" id="isActive" name="isActive">
                                            <option value="">All</option>
                                            <option value="true" <%="true".equals(request.getParameter("isActive")) ? "selected" : ""%>>Active</option>
                                            <option value="false" <%="false".equals(request.getParameter("isActive")) ? "selected" : ""%>>Inactive</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label class="form-label">Date Range</label>
                                        <div class="input-group">
                                            <input type="date" class="form-control" id="startDate" name="startDate"
                                                   value="<%=request.getParameter("startDate") != null ? request.getParameter("startDate") : ""%>">
                                            <span class="input-group-text">to</span>
                                            <input type="date" class="form-control" id="endDate" name="endDate"
                                                   value="<%=request.getParameter("endDate") != null ? request.getParameter("endDate") : ""%>">
                                        </div>
                                    </div>
                                </div>
                                <div class="text-end">
                                    <button type="button" id="resetButton" class="btn btn-secondary">
                                        <i class="fa fa-sync-alt"></i> Reset
                                    </button>
                                    <button type="button" id="exportExcel" class="btn btn-success" value="PromotionList">
                                        <i class="fa fa-file-export"></i> Export
                                    </button>

                                    <button type="submit" class="btn btn-primary">
                                        <i class="fa fa-search me-2"></i>Search
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                    <div class="card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h3 class="mb-0">Promotion Listing</h3>
                            <a href="<%=request.getContextPath()%>/cms/discount?action=add" class="btn btn-success btn-sm">
                                <i class="fa fa-plus me-2"></i>Add New Promotion
                            </a>
                        </div>
                        <div class="card-body">
                            <% if (discounts == null || discounts.isEmpty()) { %>
                            <div class="alert alert-warning">
                                No discounts found. Try different filters.
                            </div>
                            <% } else { %>
                            <div class="table-responsive">
                                <table class="table table-striped table-hover" id="dataExport">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>Discount ID</th>
                                            <th>Code</th>
                                            <th>Discount Type</th>
                                            <th>Value</th>
                                            <th>Minimum Spend</th>
                                            <th>Start Date</th>
                                            <th>End Date</th>
                                            <th>Status</th>
                                            <th class="text-center">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Discounts discount : discounts) { %>
                                        <tr>
                                            <td><%=discount.getDiscountId()%></td>
                                            <td><%=discount.getCode()%></td>
                                            <td><%=discount.getDiscountType()%></td>
                                            <td>
                                                <% if ("percentage".equals(discount.getDiscountType())) { %>
                                                <%=discount.getValue()%>%
                                                <% } else { %>
                                                RM<%=discount.getValue()%>
                                                <% } %>
                                            </td>
                                            <td>
                                                <% if (discount.getMinSpend() != null && discount.getMinSpend().doubleValue() > 0) { %>
                                                RM<%=discount.getMinSpend()%>
                                                <% } else { %>
                                                <span class="text-muted">None</span>
                                                <% } %>
                                            </td>
                                            <td><%=dateFormat.format(discount.getStartDate())%></td>
                                            <td><%=dateFormat.format(discount.getEndDate())%></td>
                                            <td>
                                                <% if (discount.getIsActive()) { %>
                                                <% 
                                                    boolean isExpired = discount.getEndDate().before(new Date());
                                                    if (isExpired) { 
                                                %>
                                                <span class="badge bg-warning">Expired</span>
                                                <% } else { %>
                                                <span class="badge bg-success">Active</span>
                                                <% } %>
                                                <% } else { %>
                                                <span class="badge bg-danger">Inactive</span>
                                                <% } %>
                                            </td>
                                            <td class="text-center">
                                                <div class="btn-group" role="group">
                                                    <a href="<%=request.getContextPath()%>/cms/discount?action=edit&discountId=<%=discount.getDiscountId()%>"
                                                       class="btn btn-primary btn-sm" data-toggle="tooltip" title="Update Promotion">
                                                        <i class="fa fa-edit"></i>
                                                    </a>

                                                    <% if (discount.getIsActive()) { %>
                                                    <form action="<%=request.getContextPath()%>/cms/discount" method="post" style="display:inline;" 
                                                          onsubmit="return confirm('Are you sure you want to deactivate this discount?')">
                                                        <input type="hidden" name="action" value="deactivate">
                                                        <input type="hidden" name="discountId" value="<%=discount.getDiscountId()%>">
                                                        <button type="submit" class="btn btn-danger btn-sm" data-toggle="tooltip" title="Deactivate Promotion">
                                                            <i class="fa fa-ban"></i>
                                                        </button>
                                                    </form>
                                                    <% } else { %>
                                                    <form action="<%=request.getContextPath()%>/cms/discount" method="post" style="display:inline;" 
                                                          onsubmit="return confirm('Are you sure you want to activate this discount?')">
                                                        <input type="hidden" name="action" value="activate">
                                                        <input type="hidden" name="discountId" value="<%=discount.getDiscountId()%>">
                                                        <button type="submit" class="btn btn-success btn-sm" data-toggle="tooltip" title="Activate Promotion">
                                                            <i class="fa fa-check"></i>
                                                        </button>
                                                    </form>
                                                    <% } %>
                                                </div>
                                            </td>
                                        </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                            <% } %>
                        </div>
                    </div>
                </main>
            </div>
        </div>

    </body>
</html> 