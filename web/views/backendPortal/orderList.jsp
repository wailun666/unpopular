<%@ page language="java" contentType="text/html"
         pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="model.entity.Orders"%>
<%@ page import="model.entity.Customer"%>


<!DOCTYPE html>

<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Order List</title>
        <%@ include file="/views/required/header.jsp"%>
    </head>
    <body>
        <%
            
            List<Orders> orders =(List<Orders>) request.getAttribute("orders");
            String optional = (String) request.getAttribute("optional");
        %>
        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h2 class="mb-3">Order List</h2>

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
                            <form action="<%= request.getContextPath() %>/cms/order?action=list" method="GET">
                                <input type="hidden" name="action" value="list">
                                <div class="row">
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="customerName" class="form-label">Customer Name</label>
                                        <input type="text" class="form-control" id="customerName" name="custName" 
                                               value="${param.custName != null ? param.custName : ''}">
                                    </div>
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="paymentMethod" class="form-label">Payment Method</label>
                                        <select class="form-select" id="paymentMethod" name="paymentMethod">
                                            <option value="">All</option>
                                            <option value="E-Wallets" ${param.paymentMethod == 'E-Wallets' ? 'selected' : ''}>E-Wallets</option>
                                            <option value="Online Banking" ${param.paymentMethod == 'Online Banking' ? 'selected' : ''}>Online Banking</option>
                                            <option value="Debit & Credit Cards" ${param.paymentMethod == 'Debit & Credit Cards' ? 'selected' : ''}>Debit & Credit Cards</option>
                                            <option value="Cash On Delivery" ${param.paymentMethod == 'Cash On Delivery' ? 'selected' : ''}>Cash On Delivery</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="status" class="form-label">Status</label>
                                        <select class="form-select" id="status" name="status">
                                            <option value="">All</option>
                                            <option value="Pending" ${param.status == 'Pending' ? 'selected' : ''}>Pending</option>
                                            <option value="Delivered" ${param.status == 'Delivered' ? 'selected' : ''}>Delivered</option>
                                            <option value="Cancelled" ${param.status == 'Cancelled' ? 'selected' : ''}>Cancelled</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="remark" class="form-label">Remark</label>
                                        <input type="text" class="form-control" id="remark" name="remark" 
                                               value="${param.remark != null ? param.remark : ''}">
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label class="form-label">Date Range</label>
                                        <div class="input-group">
                                            <input type="date" class="form-control" id="startDate" name="startDate"
                                                   value="${param.startDate != null ? param.startDate : ''}">
                                            <span class="input-group-text">to</span>
                                            <input type="date" class="form-control" id="endDate" name="endDate"
                                                   value="${param.endDate != null ? param.endDate : ''}">
                                        </div>
                                    </div>
                                </div>

                                <div class="text-end">
                                    <button type="button" id="resetButton" class="btn btn-secondary">
                                        <i class="fa fa-sync-alt"></i> Reset
                                    </button>
                                    <button type="button" id="exportExcel" class="btn btn-success" value="OrderList">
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
                            <h3 class="mb-0">Orders Listing</h3>
                            <a href="<%=request.getContextPath()%>/cms/order?action=add" class="btn btn-success btn-sm">
                                <i class="fa fa-plus me-2"></i>Add New Order
                            </a>
                        </div>
                        <div class="card-body">
                            <% if (orders == null || orders.isEmpty()) { %>
                            <div class="alert alert-warning">
                                No orders found. Try different filters.
                            </div>
                            <% } else { %>
                            <div class="table-responsive">
                                <table class="table table-striped table-hover" id="dataExport">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>Order ID</th>
                                            <th>Customer Name</th>
                                            <th>Total Amount</th>
                                            <th>Payment Method</th>
                                            <th>Status</th>
                                            <th>Order Date</th>
                                            <th class="text-center">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Orders order : orders) { %>
                                        <tr>
                                            <td><%=order.getOrderId()%></td>
                                            <td><%=order.getCustomerId().getName()%></td>
                                            <td>RM<%=order.getTotalAmount()%></td>
                                            <td><%=order.getPaymentMethod()%></td>
                                            <td><%=order.getStatus()%></td>
                                            <td><%=order.getCreatedAt()%></td>
                                            <td class="text-center">
                                                <div class="btn-group" role="group">
                                                    <%if(user.isManager()){%>
                                                    <% 
                                                    boolean canCancel = !("Delivered".equals(order.getStatus()) || "Cancelled".equals(order.getStatus()));
                                                    if (canCancel) { 
                                                    %>
                                                    <a href="<%=request.getContextPath()%>/cms/order?action=edit&orderId=<%=order.getOrderId()%>"
                                                       class="btn btn-primary btn-sm" data-toggle="tooltip" title="Update Order">
                                                        <i class="fa fa-edit"></i>
                                                    </a>
                                                    <form action="<%=request.getContextPath()%>/cms/order" method="post" style="display:inline;" 
                                                          onsubmit="return confirm('Are you sure you want to cancel this order?')">
                                                        <input type="hidden" name="action" value="cancel">
                                                        <input type="hidden" name="orderId" value="<%=order.getOrderId()%>">
                                                        <button type="submit" class="btn btn-danger btn-sm" data-toggle="tooltip" title="Cancel Order">
                                                            <i class="fa fa-ban"></i>
                                                        </button>
                                                    </form>
                                                    <% } else { %>
                                                    <a href="<%=request.getContextPath()%>/cms/order?action=edit&orderId=<%=order.getOrderId()%>"
                                                       class="btn btn-primary btn-sm" data-toggle="tooltip" title="Update Order">
                                                        <i class="fa fa-eye"></i>
                                                    </a>

                                                    <% } %>
                                                    <%}%>
                                                </div>
                                            </td>
                                        </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                            <% } %>
                             <%@ include file="/views/required/pagination.jsp"%>
                        </div>
                    </div>
                </main>
            </div>
        </div>

    </body>
</html>