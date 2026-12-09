<%-- 
    Document   : product
    Created on : 2025年4月4日, 下午10:07:53
    Author     : wailu
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List,model.entity.Product,model.entity.Category"%>

<%
List<Product> products = (List<Product>) request.getAttribute("products");
List<Category> categories = (List<Category>) request.getAttribute("categories");
String category = (String) request.getAttribute("category");
String stock = (String) request.getAttribute("stock");
%>

<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Management</title>
    <%@ include file="/views/required/header.jsp"%>
</head>
<body>

    

    <div class="container-fluid">
        <div class="row">
            <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                <h2 class="mb-3">Product List</h2>
                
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
                        <form action="product" method="post">
                            <input type="hidden" name="search" value="true">
                            <div class="row">
                                <div class="col-md-4 col-sm-12 mb-3">
                                    <label for="name" class="form-label">Product Name</label>
                                    <input type="text" class="form-control" id="name" name="name" value="<%=request.getAttribute("name") != null ? request.getAttribute("name") : ""%>" placeholder="Search by product name...">
                                </div>
                                <div class="col-md-4 col-sm-12 mb-3">
                                    <label for="category" class="form-label">Category</label>
                                    <select id="category" name="category" class="form-select">
                                        <option value="">--Select Category--</option>
                                        <% for (Category c : categories) { %>
                                            <option value="<%=c.getCategoryId()%>"  <%=category != null && category.equals(String.valueOf(c.getCategoryId())) ? "selected" : ""%>><%=c.getCategoryName()%></option>
                                        <% } %>
                                    </select>
                                </div>
                                <div class="col-md-4 col-sm-12 mb-3">
                                    <label for="stock" class="form-label">Stock status</label>
                                    <select id="stock" name="stock" class="form-select">
                                        <option value="">--Select status--</option>
                                        <option value="1" <%=stock != null && stock.equals("1") ? "selected" : ""%>>In stock</option>
                                        <option value="2" <%=stock != null && stock.equals("2") ? "selected" : ""%>>Low stock</option>
                                        <option value="0" <%=stock != null && stock.equals("0") ? "selected" : ""%>>Out of stock</option>
                                    </select>
                                </div>
                            </div>
                            <div class="text-end">
                            <button type="button" id="resetButton" class="btn btn-secondary">
                        			<i class="fa fa-sync-alt"></i> Reset
                        		</button>
                                <button type="button" id="exportExcel" class="btn btn-success" value="ProductList">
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
                        <h3 class="mb-0">Products Listing</h3>
                        <a href="product?action=new" class="btn btn-success btn-sm">
                            <i class="fa fa-plus me-2"></i>Add New Product
                        </a>
                    </div>
                    <div class="card-body">
                        <% if (products == null || products.isEmpty()) { %>
                            <div class="alert alert-warning">
                                <i class="fa fa-exclamation-triangle me-2"></i>
                                No products found. Try different filters.
                            </div>
                        <% } else { %>
                            <div class="table-responsive">
                                <table class="table table-striped table-hover">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>ID</th>
                                            <th>Name</th>
                                            <th>Category</th>
                                            <th>Quantity</th>
                                            <th>Price</th>
                                            <th class="text-center">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Product p : products) { %>
                                            <tr>
                                                <td><%=p.getProductId()%></td>
                                                <td><%=p.getProductName()%></td>
                                                <%for(Category c: categories) {
                                                if(c.getCategoryId().equals(p.getProductCategoryId().getCategoryId())){ %>
                                                	<td><%=c.getCategoryName()%></td>
                                               <% }} %>
                                               <td><%=p.getProductQuantity()%></td>
                                                
                                                
                                                <td>RM<%=p.getProductPrice()%></td>
                                                <td class="text-center">
                                                    <div class="btn-group" role="group">
                                                        <a href="product?action=edit&id=<%=p.getProductId()%>" class="btn btn-primary btn-sm" data-toggle="tooltip" title="Edit Product">
                                                            <i class="fa fa-edit"></i>
                                                        </a>
                                                        <%if(user.isManager()){%>
                                                        <a href="product?action=delete&id=<%=p.getProductId()%>" 
                                                           class="btn btn-danger btn-sm" data-toggle="tooltip" title="Delete Product"
                                                           onclick="return confirm('Are you sure you want to delete this product?')">
                                                            <i class="fa fa-trash"></i>
                                                        </a>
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
