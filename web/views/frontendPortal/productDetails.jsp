<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="model.entity.Product,model.entity.Category,java.util.List"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="java.util.Map" %>
<jsp:useBean id="customer" class="model.entity.Customer" scope="request" />

<%
Product product = (Product) request.getAttribute("product");
List<Product> relatedProducts = (List<Product>) request.getAttribute("relatedProducts");
String categoryName = (String)  request.getAttribute("categoryName");
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
        <meta name="description" content="" />
        <meta name="author" content="" />
        <title><%=product != null ? product.getProductName() : "Product Details"%> - Unpopular</title>
        <!-- Favicon-->
        <link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
        <!-- Bootstrap icons-->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/productDetails.css">
        <!-- Core theme CSS (includes Bootstrap)-->
        <%@ include file="/views/required/storeHeader.jsp"%>

    </head>
    <body>



        <!-- Product section-->
        <section class="py-3">
            <div class="container px-4 px-lg-5 my-5">
                  <!-- Success Alert -->
                <%
                    String successMessage = (String) session.getAttribute("successMessage");
                    if (successMessage != null) {
                %>
                <div class="alert alert-success alert-dismissible fade show" role="alert" id="successAlert">
                    <%= successMessage %>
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
                </div>
                <%
                    session.removeAttribute("errorMessage");
                    }
                %>
                <div class="row gx-4 gx-lg-5 align-items-center">
                    <div class="col-md-6">
                        <% if (product != null) { %>
                        <img class="card-img-top mb-5 mb-md-0" id="product-image" 
                             style="max-width: 500px; max-height: 500px; width: auto; height: auto; object-fit: contain; margin: 0 auto; display: block;"
                             src="${pageContext.request.contextPath}<%=product.getProductImage() != null && !product.getProductImage().isEmpty() ? product.getProductImage() : "images/noImage.png"%>" 
                             alt="<%=product.getProductName()%>" />
                        <% } else { %>

                        <% } %>
                    </div>
                    <div class="col-md-6">
                        <% if (product != null) { %>
                        <div class="small mb-1">SKU: <%=product.getProductId()%></div>
                        <h1 class="display-5 fw-bolder mb-3"><%=product.getProductName()%></h1>
                        <div class="fs-5 mb-3">
                            <span class="fw-semibold">Price: </span>
                            <span>RM<%=product.getProductPrice()%></span>
                        </div>
                        <div class="product-details">
                            <div class="mb-3">
                                <span class="fw-semibold">Description: </span>
                                <p class="lead mb-0"><%=product.getProductDescription() != null ? product.getProductDescription() : "No description available."%></p>
                            </div>
                            <div>
                                <% if (product.getProductAuthor() != null && !product.getProductAuthor().isEmpty()) { %>
                                <span class="fw-semibold">Author/Brand: </span>          
                                    <button type="" class="btn btn-link text-decoration-none p-0" style="vertical-align: baseline;"><%=product.getProductAuthor().toUpperCase()%></button>                              
                                <span class="mx-2">|</span>
                                <% } %>
                                <span class="fw-semibold">Category: </span>
                                <form action="${pageContext.request.contextPath}/store" method="post" style="display: inline;">
                                    <input type="hidden" name="category" value="<%=product.getProductCategoryId().getCategoryId()%>">
                                    <button type="submit" class="btn btn-link text-decoration-none p-0" style="vertical-align: baseline;"><%=categoryName%></button>
                                </form>
                            </div>
                        </div>

                        <form action="${pageContext.request.contextPath}/cart" method="post">
                            <input type="hidden" name="action" value="addToCart">
                            <input type="hidden" name="productId" value="<%=product.getProductId()%>">
                            <div class="d-flex align-items-center">
                                <div class="me-3">
                                    <label for="quantity" class="form-label">Quantity:</label>
                                    <input class="form-control" id="quantity" name="quantity" type="number" value="1" style="width: 80px" min="1" />
                                </div>
                                <div class="mt-3"> 
                                    <button class="bs-btn-bg btn btn-primary d-flex align-items-center justify-content-center px-3"
                                            type="submit"
                                            style="height: 38px;">
                                        <i class="bi-cart-fill me-1"></i>
                                        Add to cart
                                    </button>

                                </div>
                            </div>

                        </form>
                        <% } else { %>
                        <div class="alert alert-warning">
                            Product not found. Please return to the <a href="store">store</a>.
                        </div>
                        <% } %>
                    </div>
                </div>
            </div>
        </section>

        <!-- Ratings Section -->
        <section class="py-3">
            <div class="container px-4 px-lg-5">
                <h1 class="mb-4">
                    Product Ratings 
                    <span class="text-warning">
                        <%= String.format(" <br> %.1f / 5.0", (Double) request.getAttribute("average")) %>
                        &#9733;
                    </span>
                </h1>

                <%
                    Map<String, Integer> ratingCountMap = (Map<String, Integer>) request.getAttribute("ratingCountMap");
                    Map<String, Double> ratingPercentages = (Map<String, Double>) request.getAttribute("ratingPercentages");
                    for (String i : new String[]{"5", "4", "3", "2", "1"}) {
                        int count = ratingCountMap.getOrDefault(i, 0);
                        double percentage = ratingPercentages.getOrDefault(i, 0.0);
                %>
                    <div class="rating-bar-container">
                        <span class="rating-label"><%= i %><span class="star-icon">&#9733;</span></span>
                        <div class="rating-bar-background">
                            <div class="rating-bar-fill fill-<%= i %>" style="width: <%= percentage %>%"></div>
                        </div>
                        <span><%= count %></span>
                    </div>
                <%
                    }
                %>
                <h2>Customer Reviews</h2>
                <div class="review-container">
                    <%
                        Integer loggedInCustomerId = (Integer) request.getAttribute("customerId");
                        List<Object[]> ratingData = (List<Object[]>) request.getAttribute("ratingData");
                        
                        if (ratingData == null || ratingData.isEmpty()) {
                    %>
                            <div class="alert alert-info text-center">No reviews found.</div>
                    <%
                            } else {    
                        
                        for (Object[] row : ratingData) {
                            if (row[5] != null && row[5].equals(loggedInCustomerId)) {
                    %>
                                <div class="review-card">
                                    <div class="review-header">
                                        <div class="review-user">
                                            <span class="review-username"><%= row[2] %></span>
                                            <div class="review-stars">
                                                <%
                                                    int stars = (Integer) row[0];
                                                    for (int star = 1; star <= stars; star++) {
                                                        out.print("★");
                                                    }
                                                %>
                                            </div>
                                        </div>
                                    </div>
                                    <span class="review-date"><%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(row[3]) %></span>
                                    <div class="review-text">
                                        <p><%= row[1] %></p>
                                    </div>
                                    <% if (row[6] != null) { %>
                                        <div class="review-reply">
                                            <p class="mt-3"><i class="fa-solid fa-shop reply-icon"></i>: <%= row[6] %></p>
                                        </div>
                                    <% } %>
                                </div>
                    <%
                            }
                        }
                    }// Show other users' comments
                        for (Object[] row : ratingData) {
                            if (row[5] == null || !row[5].equals(loggedInCustomerId)) {
                    %>
                                <div class="review-card">
                                    <div class="review-header">
                                        <div class="review-user">
                                            <span class="review-username"><%= row[2] %></span>
                                            <div class="review-stars">
                                                <%
                                                    int stars = (Integer) row[0];
                                                    for (int star = 1; star <= stars; star++) {
                                                        out.print("★");
                                                    }
                                                %>
                                            </div>
                                        </div>
                                    </div>
                                    <span class="review-date"><%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(row[3]) %></span>
                                    <div class="review-text">
                                        <p><%= row[1] %></p>
                                    </div>
                                    <% if (row[6] != null) { %>
                                        <div class="review-reply">
                                            <p class="mt-3"><i class="fa-solid fa-shop reply-icon"></i>: <%= row[6] %></p>
                                        </div>
                                    <% } %>
                                </div>
                    <%
                            }
                        }
                    %>
                </div>
            </div>
        </section>

        <!-- Related items section-->
        <section class="py-5 mt-4 mb-4" style="border-top: 1px solid #E0E0E0;">
            <div class="container px-4 px-lg-5 mt-5 mb-4">
                <h2 class="fw-bolder mb-4 text-center">Related products</h2>
                <div class="row">
                    <% if (relatedProducts != null && !relatedProducts.isEmpty()) {
                        for (Product relatedProduct : relatedProducts) { %>
                    <div class="col-md-3">
                        <div class="product-item">
                            <figure class="product-style">
                                <a href="store?action=viewProduct&id=<%=relatedProduct.getProductId()%>">
                                    <img src="<%= request.getContextPath() + (relatedProduct.getProductImage() != null && !relatedProduct.getProductImage().isEmpty() ? relatedProduct.getProductImage() : "images/noImage.png") %>" alt="<%=relatedProduct.getProductName()%>" class="product-item">
                                    <button type="button" class="add-to-cart" data-product-tile="add-to-cart">View Details</button>
                                </a>
                            </figure>
                            <figcaption>
                                <h3><%= relatedProduct.getProductName() %></h3>                        
                                 <span><%= relatedProduct.getProductAuthor() %></span> 
                                <div class="item-price">RM<%= relatedProduct.getProductPrice() %></div>
                            </figcaption>
                        </div>
                    </div>
                    <% }
                    } else { %>
                    <div class="col-12">
                        <div class="alert alert-info">No related products found.</div>
                    </div>
                    <% } %>
                </div>
            </div>
        </section>
<%@ include file="/views/required/storeFooter.jsp"%>
    </body>
</html> 