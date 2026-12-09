<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.entity.Rating" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
         <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Rating List</title>    
        <%@ include file="/views/required/header.jsp"%>
    </head>

    <% 
    List<Rating> ratingList = (List<Rating>) request.getAttribute("ratingList");
     %>
    <body>
        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h2 class="mb-3">Rating List</h2>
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
                            <form action="rating" method="get">
                                <input type="hidden" name="action" value="retrieve">

                                <div class="row">
                                    <div class="col-md-4 col-sm-12 mb-3">
                                        <label for="fullname" class="form-label">Product Name</label>
                                        <input type="text" id="fullname" class="form-control" name="prodName"
                                               value="<%= request.getAttribute("searchProductName") != null ? request.getAttribute("searchProductName") : "" %>"
                                               placeholder="Enter product name">
                                    </div>

                                    <div class="col-md-4 col-sm-12 mb-3">
                                        <label for="customer" class="form-label">Customer Username</label>
                                        <input type="text" id="customer" class="form-control" name="custName"
                                               value="<%= request.getAttribute("searchCustomer") != null ? request.getAttribute("searchCustomer") : "" %>"
                                               placeholder="Enter customer username">
                                    </div>
                                               
                                    <div class="col-md-4 col-sm-12 mb-3">
                                        <label for="status" class="form-label">Reply Status</label>
                                        <select id="status" name="status" class="form-select">
                                            <option value="all" <%= request.getAttribute("searchStatus") != null && request.getAttribute("searchStatus").equals("all") ? "selected" : "" %>>All</option>
                                            <option value="notReplied" <%= request.getAttribute("searchStatus") != null && request.getAttribute("searchStatus").equals("notReplied") ? "selected" : "" %>>Not Replied</option>
                                            <option value="replied" <%= request.getAttribute("searchStatus") != null && request.getAttribute("searchStatus").equals("replied") ? "selected" : "" %>>Replied</option>
                                        </select>
                                    </div>
                                </div>

                                <!-- Row 2: Rating Stars, Replied By, Trash -->
                                <div class="row">

                                    <div class="col-md-4 col-sm-12 mb-3">
                                        <label for="repliedBy" class="form-label">Replied By</label>
                                        <input type="text" id="repliedBy" class="form-control" name="repliedBy"
                                               value="<%= request.getAttribute("searchRepliedBy") != null ? request.getAttribute("searchRepliedBy") : "" %>"
                                               placeholder="Enter staff UserId">
                                    </div>

                                    <div class="col-md-4 col-sm-12 mb-3">
                                        <label for="trash" class="form-label">Trash</label>
                                        <select id="trash" name="trash" class="form-select">
                                            <option value="" <%= request.getAttribute("searchTrash") == null ? "selected" : "" %>>All</option>
                                            <option value="false" <%= "false".equals(request.getAttribute("searchTrash")) ? "selected" : "" %>>Active</option>
                                            <option value="true" <%= "true".equals(request.getAttribute("searchTrash")) ? "selected" : "" %>>Deleted</option>
                                        </select>
                                    </div>

                                    <div class="col-md-4 col-sm-12 mb-3">
                                        <label for="star" class="form-label">Rate Star</label>
                                        <select id="star" name="star" class="form-select">
                                            <option value="" <%= request.getAttribute("searchStar") == null ? "selected" : "" %>>All</option>
                                            <option value="5" <%= "5".equals(request.getAttribute("searchStar")) ? "selected" : "" %>>&#9733;&#9733;&#9733;&#9733;&#9733;</option>
                                            <option value="4" <%= "4".equals(request.getAttribute("searchStar")) ? "selected" : "" %>>&#9733;&#9733;&#9733;&#9733;&#9734;</option>
                                            <option value="3" <%= "3".equals(request.getAttribute("searchStar")) ? "selected" : "" %>>&#9733;&#9733;&#9733;&#9734;&#9734;</option>
                                            <option value="2" <%= "2".equals(request.getAttribute("searchStar")) ? "selected" : "" %>>&#9733;&#9733;&#9734;&#9734;&#9734;</option>
                                            <option value="1" <%= "1".equals(request.getAttribute("searchStar")) ? "selected" : "" %>>&#9733;&#9734;&#9734;&#9734;&#9734;</option>
                                        </select>
                                    </div>
                                </div>

                                <!-- Buttons -->
                                <div class="text-end">
                            <button type="button" id="resetButton" class="btn btn-secondary">
                        			<i class="fa fa-sync-alt"></i> Reset
                        		</button>
                            	<button type="button" id="exportExcel" class="btn btn-success">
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
                                <h3 class="mb-0">Rating & Comment Listing</h3>
                            </div>
                            <div class="card-body">
                                <% if (ratingList == null || ratingList.isEmpty()) { %>
                                <div class="alert alert-warning">
                                    <i class="fa fa-exclamation-triangle me-2"></i>
                                    No ratings found. Try different filters.
                                </div>
                                <% } else { %>
                                <div class="table-responsive">
                                    <table class="table table-striped table-hover">
                                        <thead class="table-dark">
                                            <tr>
                                                <th>Rating ID</th>
                                                <th style="width: 280px;">Product Name</th>
                                                <th style="width: 120px;">Customer Name</th>
                                                <th>Rating</th>
                                                <th style="width: 270px;">Comment</th>
                                                <th style="width: 100px;">Status</th>
                                                <th class="text-center">Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            
                                            <% for (Rating r : ratingList) { %>
                                            <tr>
                                                <td><%= r.getRatingId() %></td>
                                                <td>
                                                    <%= r.getOrderDetailsId().getProductId().getProductName() %>
                                                </td>
                                                <td><%= r.getOrderDetailsId().getOrderId().getCustomerId().getUsername() %></td>
                                                <td>
                                                    <% int stars = r.getRating(); %>
                                                    <% for (int i = 1; i <= 5; i++) { %>
                                                    <% if (i <= stars) { %>
                                                    <span style="color: gold;">&#9733;</span> <!-- filled star -->
                                                    <% } else { %>
                                                    <span style="color: lightgray;">&#9733;</span> <!-- empty star -->
                                                    <% } %>
                                                    <% } %>
                                                </td>
                                                <td><%= r.getComment() %></td>
                                                <td>
                                                    <%= r.getStatus() ? 
                                                            "<span class='text-danger'>Replied</span>" : 
                                                            "<span class='text-success'>Not Replied</span>" %>
                                                </td>
                                                <td class="text-center">
                                                    <div class="btn-group" role="group">
                                                        <% if (r.getTrash()) { %> 
                                                        <!-- Disable buttons if trash flag is 1 -->
                                                        <button class="btn btn-primary btn-sm" disabled>
                                                            <i class="fa fa-edit"></i>
                                                        </button>
                                                        <button class="btn btn-danger btn-sm" disabled>
                                                            <i class="fa fa-trash"></i>
                                                        </button>
                                                        <% } else if (r.getStatus()) { %> 
                                                        <!-- Show Edit and Delete buttons if already replied -->
                                                        <a href="rating?action=edit&ratingId=<%= r.getRatingId() %>" class="btn btn-primary btn-sm" data-toggle="tooltip" title="Edit reply">
                                                            <i class="fa fa-edit"></i>
                                                        </a>
                                                        <a href="rating?action=delete&ratingId=<%= r.getRatingId() %>" class="btn btn-danger btn-sm" data-toggle="tooltip" title="Delete comment"
                                                           onclick="return confirm('Are you sure you want to delete this rating and comment?')">
                                                            <i class="fa fa-trash"></i>
                                                        </a>
                                                        <% } else { %> 
                                                        <!-- Show Reply and Delete buttons if not replied yet -->
                                                        <a href="rating?action=edit&ratingId=<%= r.getRatingId() %>" class="btn btn-primary btn-sm" data-toggle="tooltip" title="Reply">
                                                            <i class="fa-solid fa-reply"></i>
                                                        </a>
                                                        <a href="rating?action=delete&ratingId=<%= r.getRatingId() %>" class="btn btn-danger btn-sm" data-toggle="tooltip" title="Delete comment"
                                                           onclick="return confirm('Are you sure you want to delete this rating and comment?')">
                                                            <i class="fa fa-trash"></i>
                                                        </a>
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

                    </div>
                </main>
            </div>
        </div>
    </body>
</html>
