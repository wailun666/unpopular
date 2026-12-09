<%-- 
    Document   : index
    Created on : 26 Apr 2025, 1:34:26 pm
    Author     : jieer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List, model.entity.Category,model.entity.Slideshow, model.entity.Product" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    Product bestSellingProduct = (Product)request.getAttribute("bestSellingProduct");
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Unpopular</title>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="author" content="">
        <meta name="keywords" content="">
        <meta name="description" content="">

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet"
              integrity="sha384-4bw+/aepP/YC94hEpVNVgiZdgIC5+VKNBQNGCHeKRQN+PtmoHDEXuppvnDJzQIu9" crossorigin="anonymous">

        <%@ include file="/views/required/storeHeader.jsp"%>

    </head>
    <body data-bs-spy="scroll" data-bs-target="#header" tabindex="0">

        <section id="billboard">

            <div class="container">
                <div class="row">
                    <div class="col-md-12">

                        <button class="prev slick-arrow">
                            <i class="icon icon-arrow-left"></i>
                        </button>

                        <div class="main-slider pattern-overlay">
                            <% 
                            List<Slideshow> slideshowList = (List<Slideshow>)session.getAttribute("slideshowList");
                            if(slideshowList != null) {
                                for(Slideshow slideshow : slideshowList) { 
                            %>
                            <div class="slider-item">
                                <div class="banner-content">
                                    <h2 class="banner-title"><%= slideshow.getTitle() %></h2>
                                    <p><%= slideshow.getDescription() %></p>
                                    <div class="btn-wrap">
                                        <% if(slideshow.getLinkUrl() != null && !slideshow.getLinkUrl().isEmpty()) { %>
                                        <a href="<%= request.getContextPath() + slideshow.getLinkUrl() %>" class="btn btn-outline-accent btn-accent-arrow">Read More<i
                                                class="icon icon-ns-arrow-right"></i></a>
                                            <% } %>
                                    </div>
                                </div><!--banner-content-->
                                <img src="${pageContext.request.contextPath}<%= slideshow.getImageUrl() %>" alt="<%= slideshow.getTitle() %>" class="banner-image">
                            </div><!--slider-item-->
                            <% 
                                }
                            } 
                            %>
                        </div><!--slider-->

                        <button class="next slick-arrow">
                            <i class="icon icon-arrow-right"></i>
                        </button>

                    </div>
                </div>
            </div>

        </section>

        <section id="client-holder" data-aos="fade-up">
            <div class="container">
                <div class="row">
                    <div class="inner-content">
                        <div class="logo-wrap">
                            <div class="grid">
                                <% for(int i=1; i<=5; i++) { %>
                                <a href="#"><img src="${pageContext.request.contextPath}/images/client-image<%= i %>.png" alt="client"></a>
                                    <% } %>
                            </div>
                        </div><!--image-holder-->
                    </div>
                </div>
            </div>
        </section>

        <section id="new-arrivals" class="py-5 my-5">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">

                        <div class="section-header align-center">
                            <div class="title">
                                <span>Grab your opportunity</span>
                            </div>
                            <h2 class="section-title">New Arrivals</h2>
                        </div>

                        <div class="product-list" data-aos="fade-up">
                            <div class="row">
                                <% 
                                List<Product> newArrivals = (List<Product>) request.getAttribute("newArrivals");
                                if (newArrivals != null) {
                                    for (Product product : newArrivals) {
                                %>
                                
                                <div class="col-md-3">
                                    <div class="product-item" >
                                        <figure class="product-style">
                                           <a href="store?action=viewProduct&id=<%=product.getProductId()%>">
                                               <img src="<%= request.getContextPath() + product.getProductImage() %>" alt="Books" class="product-item">                                                                              
                                            <button type="submit" class="add-to-cart" data-product-tile="add-to-cart" >View Details</button>
                                           </a>  
                                        </figure>
                                        <figcaption>
                                            <h3><%= product.getProductName() %></h3>
                                            <span><%= product.getProductAuthor() %></span>
                                            <div class="item-price">RM<%= product.getProductPrice() %></div>
                                        </figcaption>
                                    </div>
                                </div>
                                <% 
                                    }
                                }
                                %>
                            </div><!--ft-books-slider-->
                        </div><!--grid-->

                    </div><!--inner-content-->
                </div>

                <div class="row">
                    <div class="col-md-12">

                        <div class="btn-wrap align-right">
                            <a href="store" class="btn-accent-arrow">View all products <i
                                    class="icon icon-ns-arrow-right"></i></a>
                        </div>

                    </div>
                </div>
            </div>
        </section>

        <section id="best-selling" class="leaf-pattern-overlay">
            <div class="corner-pattern-overlay"></div>
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-md-8">
                        <div class="row">
                            <div class="col-md-6 d-flex flex-column align-items-center">
                                <h2 class="section-title divider">Best Selling Book</h2>
                                <figure class="products-thumb mt-3">
                                    <img src="${pageContext.request.contextPath}<%= bestSellingProduct != null ? bestSellingProduct.getProductImage() : "/images/noImage.png" %>" alt="book" class="single-image">
                                </figure>
                            </div>
                            <div class="col-md-6 d-flex flex-column justify-content-center">
                                <div class="product-entry">
                                    <div class="products-content">
                                        <div class="author-name mb-2">
                                            By <%= bestSellingProduct != null ? bestSellingProduct.getProductAuthor() : "Unknown" %>
                                        </div>
                                        <h3 class="item-title mb-2">
                                            <%= bestSellingProduct != null ? bestSellingProduct.getProductName() : "No Data" %>
                                        </h3>
                                        <p class="w-100 text-break mb-2">
                                            <%= bestSellingProduct != null ? bestSellingProduct.getProductDescription() : "" %>
                                        </p>
                                        <div class="item-price mb-3">
                                            RM<%= bestSellingProduct != null ? bestSellingProduct.getProductPrice() : "0.00" %>
                                        </div>
                                        <div class="btn-wrap">
                                            <a href="store?action=viewProduct&id=<%=bestSellingProduct != null ? bestSellingProduct.getProductId() : "#" %>" class="btn-accent-arrow">
                                                Shop it now <i class="icon icon-ns-arrow-right"></i>
                                            </a>                                                             
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section id="popular-books" class="bookshelf py-5 my-5">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">

                        <div class="section-header align-center">
                            <div class="title">
                                <span>Some quality items</span>
                            </div>
                            <h2 class="section-title">Popular Books</h2>
                        </div>
                        <ul class="tabs">
                            <%
                                List<Object[]> topCategories = (List<Object[]>) request.getAttribute("topCategories");
                                boolean firstTab = true;
                                for (Object[] cat : topCategories) {
                                    Integer catId = (Integer) cat[0];
                                    String catName = (String) cat[1];
                            %>
                            <li data-tab-target="#cat<%= catId %>" class="tab<%= firstTab ? " active" : "" %>"><%= catName %></li>
                                <%
                                        firstTab = false;
                                    }
                                %>
                        </ul>

                        <div class="tab-content">
                            <%
                                firstTab = true;
                                java.util.Map<Integer, java.util.List<Product>> categoryProductsMap =
                                    (java.util.Map<Integer, java.util.List<Product>>) request.getAttribute("categoryProductsMap");
                                for (Object[] cat : topCategories) {
                                    Integer catId = (Integer) cat[0];
                                    List<Product> products = categoryProductsMap.get(catId);
                            %>
                            <div id="cat<%= catId %>" data-tab-content class="<%= firstTab ? "active" : "" %>">
                                <div class="row">
                                    <%
                                            if (products != null) {
                                                for (Product product : products) {
                                    %>
                                    <div class="col-md-3">
                                        <div class="product-item" >
                                            <figure class="product-style">
                                                 <a href="store?action=viewProduct&id=<%=product.getProductId()%>">
                                               <img src="<%= request.getContextPath() + product.getProductImage() %>" alt="Books" class="product-item">                                                                              
                                            <button type="submit" class="add-to-cart" data-product-tile="add-to-cart" >View Details</button>
                                           </a> 
                                            </figure>
                                            <figcaption>
                                                <h3><%= product.getProductName() %></h3>
                                                <span><%= product.getProductAuthor() %></span>
                                                <div class="item-price">RM<%= product.getProductPrice() %></div>
                                            </figcaption>
                                        </div>
                                    </div>
                                    <%
                                                }
                                            }
                                    %>
                                </div>
                            </div>
                            <%
                                    firstTab = false;
                                }
                            %>
                        </div>

                    </div><!--inner-tabs-->

                </div>
            </div>
        </section>

        <section id="quotation" class="align-center pb-5 mb-5">
            <div class="inner-content">
                <h2 class="section-title divider">Quote of the day</h2>
                <blockquote data-aos="fade-up">
                    <q>“The more that you read, the more things you will know. The more that you learn, the more places
                        you'll go.”</q>
                    <div class="author-name">Dr. Seuss</div>
                </blockquote>
            </div>
        </section>


        <%@ include file="/views/required/storeFooter.jsp"%>

        <script>
        document.addEventListener("DOMContentLoaded", function() {
            const tabs = document.querySelectorAll(".tabs .tab");
            const tabContents = document.querySelectorAll(".tab-content [data-tab-content]");

            tabs.forEach(tab => {
                tab.addEventListener("click", function() {
                    tabs.forEach(t => t.classList.remove("active"));
                    tabContents.forEach(tc => tc.classList.remove("active"));

                
                    tab.classList.add("active");
                    const target = tab.getAttribute("data-tab-target");
                    const content = document.querySelector(target);
                    if (content) {
                        content.classList.add("active");
                    }
                });
            });
        });
        </script>

    </body>
</html>
