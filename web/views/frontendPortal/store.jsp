<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List,model.entity.Product,model.entity.Category"%>

<%
List<Product> products = (List<Product>) request.getAttribute("products");
List<Category> categories = (List<Category>) request.getAttribute("categories");
String category = (String) request.getAttribute("category");
String sort = (String) request.getAttribute("sort");
Integer currentPage = (Integer) request.getAttribute("currentPage");
Integer totalPages = (Integer) request.getAttribute("totalPages");
Integer itemsPerPage = (Integer) request.getAttribute("itemsPerPage");
if (currentPage == null) currentPage = 1;
if (totalPages == null) totalPages = 1;
if (itemsPerPage == null) itemsPerPage = 12;
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <title>Unpopular</title>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="format-detection" content="telephone=no">
    <meta name="apple-mobile-web-app-capable" content="yes">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
 <%@ include file="/views/required/storeHeader.jsp"%>
</head>

<body>
    <!-- Include header -->


    <div class="container-fluid px-4 py-5">
        <div class="row g-3">
            <!-- Sidebar Filter Section -->
            <div class="col-md-2">
                <div class="filter-sidebar">
                    <form action="store" method="post">
                        <!-- Category Filter -->
                        <div class="filter-section">
                            <h5>Categories</h5>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="category" value="" id="allCategories" <%=category == null || category.isEmpty() ? "checked" : ""%>>
                                <label class="form-check-label" for="allCategories">All Categories</label>
                            </div>
                            <% for (Category c : categories) { %>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="category" 
                                           value="<%=c.getCategoryId()%>" 
                                           id="category<%=c.getCategoryId()%>"
                                           <%=category != null && category.equals(String.valueOf(c.getCategoryId())) ? "checked" : ""%>>
                                    <label class="form-check-label" for="category<%=c.getCategoryId()%>">
                                        <%=c.getCategoryName()%>
                                    </label>
                                </div>
                            <% } %>
                        </div>

                        <!-- Sort Filter -->
                        <div class="filter-section">
                            <h5>Sort By</h5>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="sort" value="popular" 
                                       id="sortPopular" <%=sort != null && sort.equals("popular") ? "checked" : ""%>>
                                <label class="form-check-label" for="sortPopular">Most Popular</label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="sort" value="newest" 
                                       id="sortNewest" <%=sort != null && sort.equals("newest") ? "checked" : ""%>>
                                <label class="form-check-label" for="sortNewest">Newest</label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="sort" value="price-low" 
                                       id="sortPriceLow" <%=sort != null && sort.equals("price-low") ? "checked" : ""%>>
                                <label class="form-check-label" for="sortPriceLow">Price: Low to High</label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="sort" value="price-high" 
                                       id="sortPriceHigh" <%=sort != null && sort.equals("price-high") ? "checked" : ""%>>
                                <label class="form-check-label" for="sortPriceHigh">Price: High to Low</label>
                            </div>
                        </div>

                        <!-- Items Per Page -->
                        <div class="filter-section">
                            <h5>Items Per Page</h5>
                            <select name="itemsPerPage" class="form-select form-select-sm">
                                <option value="12" <%=itemsPerPage == 12 ? "selected" : ""%>>12</option>
                                <option value="24" <%=itemsPerPage == 24 ? "selected" : ""%>>24</option>
                                <option value="36" <%=itemsPerPage == 36 ? "selected" : ""%>>36</option>
                                <option value="48" <%=itemsPerPage == 48 ? "selected" : ""%>>48</option>
                            </select>
                        </div>

                        <button type="submit" class="btn btn-primary btn-sm w-75 mx-auto d-block mt-3 py-1">Apply Filters</button>
                    </form>
                </div>
            </div>
            
            <!-- Products Grid -->
            <div class="col-md-10">
                <div class="products-container">
                    <div class="products-grid">
                        <div class="row">
                            <% if (products != null && !products.isEmpty()) {
                                for (Product product : products) { %>
                                <div class="col-6 col-md-4 col-lg-3">
                                    <a href="store?action=viewProduct&id=<%=product.getProductId()%>" >                          
                                        <div class="product-card">
                                            <div class="product-image">
                                                <% if (product.getProductImage() != null && !product.getProductImage().isEmpty()) { %>
                                               
                                                     <img class="card-img-top mb-5 mb-md-0" id="product-image"   style=" object-fit: contain;"
                                     src="${pageContext.request.contextPath}<%=product.getProductImage() != null && !product.getProductImage().isEmpty() ? product.getProductImage() : "/images/upload/default-product.jpg"%>" 
                                     alt="<%=product.getProductName()%>" />
                                              
                                                <% } else { %>
                                                    <img src="${pageContext.request.contextPath}/assets/images/default-product.jpg" alt="<%=product.getProductName()%>">
                                                <% } %>
                                            </div>
                                            <div class="product-info">
                                                <h3 class="product-title"><%=product.getProductName()%></h3>
                                                <div class="product-price">RM<%=product.getProductPrice()%></div>
                                                <div class="product-sold">
                                                    <% if (product.getProductQuantity() <= 0) { %>
                                                        <span style="color: red;">Out of Stock</span>
                                                    <% } else if (product.getProductQuantity() < 10) { %>
                                                        <span style="color: orange;">Low Stock</span>
                                                    <% } else { %>
                                                        <span style="color: green;">In Stock</span>
                                                    <% } %>
                                                </div>
                                            </div>
                                        </div>
                                    </a>      
                                   
                                </div>
                            <% }
                            } else { %>
                                <div class="col-12">
                                    <div class="alert alert-info">No products found.</div>
                                </div>
                            <% } %>
                        </div>
                    </div>

                    <!-- Pagination -->
                    <% if (totalPages > 1) { %>
                    <div class="pagination-wrapper">
                        <nav aria-label="Page navigation">
                            <ul class="pagination">
                                <li class="page-item <%=currentPage == 1 ? "disabled" : ""%>">
                                    <a class="page-link" href="store?page=<%=currentPage-1%>&category=<%=category != null ? category : ""%>&sort=<%=sort != null ? sort : ""%>&itemsPerPage=<%=itemsPerPage%>" aria-label="Previous">
                                        <span aria-hidden="true">&laquo;</span>
                                    </a>
                                </li>
                                <% 
                                    int startPage = Math.max(1, currentPage - 2);
                                    int endPage = Math.min(totalPages, startPage + 4);
                                    
                                    if (startPage > 1) { %>
                                    <li class="page-item">
                                        <a class="page-link" href="store?page=1&category=<%=category != null ? category : ""%>&sort=<%=sort != null ? sort : ""%>&itemsPerPage=<%=itemsPerPage%>">1</a>
                                    </li>
                                    <% if (startPage > 2) { %>
                                        <li class="page-item disabled">
                                            <span class="page-link">...</span>
                                        </li>
                                    <% } %>
                                <% } %>
                                
                                <% for(int i = startPage; i <= endPage; i++) { %>
                                    <li class="page-item <%=currentPage == i ? "active" : ""%>">
                                        <a class="page-link" href="store?page=<%=i%>&category=<%=category != null ? category : ""%>&sort=<%=sort != null ? sort : ""%>&itemsPerPage=<%=itemsPerPage%>"><%=i%></a>
                                    </li>
                                <% } %>
                                
                                <% if (endPage < totalPages) { %>
                                    <% if (endPage < totalPages - 1) { %>
                                        <li class="page-item disabled">
                                            <span class="page-link">...</span>
                                        </li>
                                    <% } %>
                                    <li class="page-item">
                                        <a class="page-link" href="store?page=<%=totalPages%>&category=<%=category != null ? category : ""%>&sort=<%=sort != null ? sort : ""%>&itemsPerPage=<%=itemsPerPage%>"><%=totalPages%></a>
                                    </li>
                                <% } %>
                                
                                <li class="page-item <%=currentPage == totalPages ? "disabled" : ""%>">
                                    <a class="page-link" href="store?page=<%=currentPage+1%>&category=<%=category != null ? category : ""%>&sort=<%=sort != null ? sort : ""%>&itemsPerPage=<%=itemsPerPage%>" aria-label="Next">
                                        <span aria-hidden="true">&raquo;</span>
                                    </a>
                                </li>
                            </ul>
                        </nav>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
            
<%@ include file="/views/required/storeFooter.jsp"%>
</body>
</html> 