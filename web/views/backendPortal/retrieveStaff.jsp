<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.entity.User" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Staff List</title>
        <%@ include file="/views/required/header.jsp"%>
    </head>


    <% 
    List<User> staffList = (List<User>) request.getAttribute("staffList");
    %>
    <body>
        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h2 class="mb-3">Staff Members</h2>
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
                            <form action="user" method="get">
                                <input type="hidden" name="action" value="retrieve"> <!-- Hidden input for action=search -->
                                <div class="row">
                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="fullname" class="form-label">Full Name</label>
                                        <input type="text" id="fullname" class="form-control" name="fullname"
                                               value="<%= request.getAttribute("searchFullname") != null ? request.getAttribute("searchFullname") : "" %>"
                                               placeholder="Enter name">
                                    </div>

                                    <div class="col-md-6 col-sm-12 mb-3">
                                        <label for="status" class="form-label">Status</label>
                                        <select id="status" name="status" class="form-select">
                                            <option value="" disabled selected>Select Status</option>
                                            <option value="all" <%= request.getAttribute("searchStatus") != null && request.getAttribute("searchStatus").equals("all")? "selected" : "" %>>All</option>
                                            <option value="active" <%= request.getAttribute("searchStatus") != null && request.getAttribute("searchStatus").equals("active")? "selected" : "" %>>Active</option>
                                            <option value="deactivated" <%= request.getAttribute("searchStatus") != null && request.getAttribute("searchStatus").equals("deactivated")? "selected" : "" %>>Deactivated</option>
                                        </select>
                                    </div>
                                </div>

                               
                                        <div class="text-end">
                            <button type="button" id="resetButton" class="btn btn-secondary">
                        			<i class="fa fa-sync-alt"></i> Reset
                        		</button>
                                            <button type="button" id="exportExcel" class="btn btn-success" value="StaffList">
                            		<i class="fa fa-file-export"></i> Export
                            	</button>
                        		
                                <button type="submit" class="btn btn-primary">
                                    <i class="fa fa-search me-2"></i>Search
                                </button>
                            </div>

                            </form>

                        </div>
                        <div class="card">
                            <div class="card-header d-flex justify-content-between align-items-center">
                                <h3 class="mb-0">Staff Listing</h3>
                                <a href="user?action=register" class="btn btn-success btn-sm">
                                    <i class="fa fa-plus me-2"></i>Add New Staff
                                </a>
                            </div>
                            <div class="card-body">
                                <% if (staffList != null && !staffList.isEmpty()) { %>
                                <div class="table-responsive">
                                    <table class="table table-striped table-hover">
                                        <thead class="table-dark">
                                            <tr>
                                                <th>ID</th>
                                                <th>Username</th>
                                                <th>Full Name</th>
                                                <th>Role</th>
                                                <th>Position</th>
                                                <th>Status</th>
                                                <th>Created At</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% for (User staff : staffList) { %>
                                            <tr>
                                                <td><%= staff.getUserId() %></td>
                                                <td><%= staff.getUsername() %></td>
                                                <td><%= staff.getName() %></td>
                                                <td><%= staff.getRole() %></td>
                                                <td><%= staff.getPosition() %></td>
                                                <td>
                                                    <% if (staff.getTrash()) { %> <!-- Check if the staff is deactivated -->
                                                        <span class="badge bg-danger">Deactivated</span> 
                                                    <% } else { %>
                                                       <span class="badge bg-success">Active</span>
                                                    <% } %>
                                                </td>
                                                <td><%= staff.getCreatedAt() %></td>
                                                <td class="text-center">
                                                    <div class="btn-group" role="group">
                                                        <% if (staff.getTrash()) { %>
                                                        <a href="user?action=update&userId=<%=staff.getUserId()%>" class="btn btn-primary btn-sm" tabindex="-1" data-toggle="tooltip" title="Update Staff">
                                                            <i class="fa fa-edit"></i>
                                                        </a>
                                                        <% } else { %>      
                                                        <% if (staff.getRole() != 'M') { %>
                                                        <a href="user?action=update&userId=<%=staff.getUserId()%>" class="btn btn-primary btn-sm" data-toggle="tooltip" title="Update Staff">                  
                                                            <i class="fa fa-edit"></i>
                                                        </a>
                                                            
                                                               <a href="user?action=delete&userId=<%=staff.getUserId()%>" class="btn btn-danger btn-sm" data-toggle="tooltip" title="Deactivate Staff"
                                                                    onclick="return confirm('Are you sure you want to deactivate this user?')">
                                                                <i class="fa fa-trash"></i>
                                                            </a>
                                                            <% } else { %>
                                                            <a href="user?action=update&userId=<%=staff.getUserId()%>" class="btn btn-primary btn-sm" data-toggle="tooltip" title="View Details">                  
                                                            <i class="fa fa-eye"></i>
                                                        </a>
                                                            
                                                            <% } %>
                                                        <% } %>
                                                    </div>
                                                </td>
                                            </tr>
                                            <% } %>
                                        </tbody>
                                    </table>
                                </div>
                                <% } else { %>
                                <div class="alert alert-warning">
                                    <i class="fa fa-exclamation-triangle me-2"></i>
                                    No staff found. Try different filters.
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