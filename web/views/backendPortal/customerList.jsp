<%@ page language="java" contentType="text/html"
         pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.entity.Customer" %>

<!DOCTYPE html>
<html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Customer Information</title>
        <%@ include file="/views/required/header.jsp"%>
    </head>
    <body>
        <div class="container-fluid">

            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h2 class="mb-3">Customer List</h2>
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
                            <form action="customer" method="get">
                                <div class="row">
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="username" class="form-label">Username</label>
                                        <input type="text" name="filterUsername" class="form-control" value="${filterUsername}"/>
                                    </div>
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="name" class="form-label">Name</label>
                                        <input type="text" name="filterName" class="form-control" value="${filterName}"/>
                                    </div>
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="email" class="form-label">Email</label>
                                        <input type="text" name="filterEmail" class="form-control" value="${filterEmail}"/>
                                    </div>
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="contactNumber" class="form-label">Contact Number</label>
                                        <input type="text" name="filterContactNumber" class="form-control" value="${filterContactNumber}"/>
                                    </div>
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="status" class="form-label">Status</label>
                                        <select id="status" name="filterStatus" class="form-select">
                                            <option value="" disabled selected>Select Status</option>
                                            <option value="all" <%= request.getAttribute("filterStatus") != null && request.getAttribute("filterStatus").equals("all")? "selected" : "" %>>All</option>
                                            <option value="active" <%= request.getAttribute("filterStatus") != null && request.getAttribute("filterStatus").equals("active")? "selected" : "" %>>Active</option>
                                            <option value="deactivated" <%= request.getAttribute("filterStatus") != null && request.getAttribute("filterStatus").equals("deactivated")? "selected" : "" %>>Deactivated</option>
                                        </select>
                                    </div>

                                </div>
                                <div class="text-end">
                                    <button type="button" id="resetButton" class="btn btn-secondary">
                                        <i class="fa fa-sync-alt"></i> Reset
                                    </button>
                                    <button type="button" id="exportExcel" class="btn btn-success" value="CustomerList">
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
                            <h3 class="mb-0">Customer Listing</h3>
                            <%if(user.getRole()=='M'){%>
                            <a href="customer?action=add" class="btn btn-success btn-sm">
                                <i class="fa fa-plus me-2"></i>Add New Customer
                            </a>
                            <%}%>
                        </div>
                        <div class="card-body">
                            <% 
                                    List<Customer> customerList = (List<Customer>) request.getAttribute("customerList");
                                    if (customerList == null || customerList.isEmpty()) { %>
                            <div class="alert alert-warning">
                                <i class="fa fa-exclamation-triangle me-2"></i>
                                No customers found. Try different filters.
                            </div>
                            <% } else { %>
                            <div class="table-responsive">
                                <table class="table table-striped table-hover"> 
                                    <thead class="table-dark">
                                        <tr>
                                            <th>ID</th>
                                            <th>Username</th>
                                            <th>Name</th>
                                            <th>Email</th>
                                            <th>Contact Number</th>
                                            <th>Status</th>
                                            <th class="text-center">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for(Customer cust : customerList) { %>
                                        <tr>
                                            <td><%= cust.getCustomerId() %></td>
                                            <td><%= cust.getUsername() %></td>
                                            <td><%= cust.getName() %></td>
                                            <td><%= cust.getEmail() %></td>
                                            <td><%= cust.getContactNumber() %></td>
                                            <td>
                                                <% if (cust.getTrash()) { %> <!-- Check if the staff is deactivated -->
                                                        <span class="badge bg-danger">Deactivated</span> 
                                                    <% } else { %>
                                                       <span class="badge bg-success">Active</span>
                                                    <% } %>
                                            </td>
                                            <td class="text-center">
                                                <div class="btn-group" role="group">
                                                    <a href="customer?action=edit&id=<%= cust.getCustomerId() %>" class="btn btn-primary btn-sm" data-toggle="tooltip" title="<%= (user.isManager() && !cust.getTrash())? "Update Account" : "View Details"%> " >
                                                        <%if(user.isManager() && !cust.getTrash()){%>
                                                        <i class="fa fa-edit"></i>
                                                        <%}else{%>
                                                        <i class="fa fa-eye"></i> 
                                                        <%}%>
                                                    </a>
                                                    <%if(user.isManager() && !cust.getTrash()){%>
                                                    <a href="customer?action=delete&id=<%= cust.getCustomerId() %>" 
                                                       class="btn btn-danger btn-sm" data-toggle="tooltip" title="Deactivate Account"
                                                       onclick="return confirm('Are you sure you want to deactivate this customer account?')">
                                                        <i class="fa fa-trash"></i>
                                                        <%}%>
                                                    </a>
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