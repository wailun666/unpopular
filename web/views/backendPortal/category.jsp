<%-- 
    Document   : category
    Created on : 2025年4月4日, 下午10:10:17
    Author     : wailu
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List,model.entity.Category"%>
<%
List<Category> categories = (List<Category>) request.getAttribute("categories");
%>

<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0"> 
    <title>Category Management</title>
    <%@ include file="/views/required/header.jsp"%>
</head>
<body>
    

 <div class="container-fluid">
    <div class="row">
        <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Category Management</h2>
                <a href="category?action=new" class="btn btn-primary">
                    <i class="fa fa-plus me-2"></i>Add New Category
                </a>
            </div>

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
                    <h4>Category List</h4>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover">
                            <thead class="table-dark">
                                <tr>
                                    <th>ID</th>
                                    <th>Type</th>
                                    <th>Name</th>
                                    <th>Description</th>
                                    <th>Created At</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% if (categories != null && !categories.isEmpty()) { %>
                                    <% for (Category c : categories) { %>
                                        <tr>
                                            <td><%=c.getCategoryId()%></td>
                                            <td><%=c.getParentId()==null ? "Main" : "Sub" %></td>
                                            <td><%=c.getCategoryName()%></td>
                                            <td width="400px"><%=c.getCategoryDescription() != null ? c.getCategoryDescription() : ""%></td>
                                            <td><%=c.getCreatedAt() != null ? c.getCreatedAt() : ""%></td>
                                            <td>
                                                <a href="category?action=edit&id=<%=c.getCategoryId()%>" class="btn btn-primary btn-sm" data-toggle="tooltip" title="Edit Category">
                                                    <i class="fa fa-edit"></i>
                                                </a>
                                                <%if(user.isManager()){%>
                                                <a href="category?action=delete&id=<%=c.getCategoryId()%>" class="btn btn-danger btn-sm" data-toggle="tooltip" title="Delete Category"
                                                   onclick="return confirm('Are you sure you want to delete this category?');">
                                                    <i class="fa fa-trash"></i>
                                                </a>
                                                 <%}%>
                                            </td>
                                        </tr>
                                    <% } %>
                                <% } else { %>
                                    <tr>
                                        <td colspan="5" class="text-center">No categories found</td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                    
                    <!-- Add Pagination -->
                    <%@ include file="/views/required/pagination.jsp"%>
                </div>
            </div>
        </main>
    </div>
</div>
    

</body>
</html>
