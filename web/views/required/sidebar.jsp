<%-- 
    Document   : sidebar
    Created on : 2025年4月4日, 下午10:06:05
    Author     : wailu
--%>

<%@page import="jakarta.servlet.http.HttpSession" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:useBean id="user" class="model.entity.User" scope="session" />



<div class="sidebar-container">
  <div class="sidebar-buttons">
    <button id="toggle-btn" class="btn btn-light"> <i class="fa fa-bars "></i></button>
  </div>
  <aside id="sidebar">
    <div class="d-flex flex-column flex-shrink-0 p-3" >
     
                <span class="fs-4">Hi ${user.name}</span>
        <ul class="nav nav-pills flex-column">         
            <li class="nav-item">
                <a href="dashboard" class="nav-link ">
                    <i class="fa fa-tachometer-alt"></i> Dashboard
                </a>
            </li>
            <%if(user.isManager()){%>
            <li>
                <a href="#" class="nav-link submenu-toggle">
                    <i class="fa fa-user-tie"></i> Staff
                </a>
                <ul class="submenu">
                    
                    <li><a href="user?action=register" class="nav-link"> Add Staff</a></li>
                   
                    <li><a href="user?action=retrieve" class="nav-link"> View Staff</a></li>
                </ul>
            </li>
             <%}%>
            <li>
                <a href="#" class="nav-link submenu-toggle">
                    <i class="fa fa-users"></i> Customer
                </a>
                <ul class="submenu">
                    <%if(user.isManager()){%>
                    <li><a href="customer?action=add" class="nav-link"> Add Customer</a></li>
                     <%}%>
                    <li><a href="customer" class="nav-link"> View Customer</a></li>
                </ul>
            </li>
            <li>
                <a href="#" class="nav-link submenu-toggle">
                    <i class="fa fa-tags"></i> Category
                </a>
                <ul class="submenu">
                    <li><a href="category?action=new" class="nav-link"> Add Category</a></li>
                    <li><a href="category" class="nav-link"> View Category</a></li>
                </ul>
            </li>
            <li>
                <a href="#" class="nav-link submenu-toggle">
                    <i class="fa fa-box"></i> Products
                </a>
                <ul class="submenu">
                    <li><a href="product?action=new" class="nav-link"> Add Product</a></li>
                    <li><a href="product" class="nav-link"> View Products</a></li>
                </ul>
            </li>
            <li>
                <a href="#" class="nav-link submenu-toggle">
                    <i class="fa fa-shopping-cart"></i> Order
                </a>
                <ul class="submenu">
                    <li><a href="order?action=add" class="nav-link"> Add Order</a></li>
                    <li><a href="order?action=list" class="nav-link"> Order Record</a></li>
                </ul>
            </li>
            <li>
                <a href="rating?action=retrieve" class="nav-link">
                    <i class="fa-solid fa-star"></i> Rating
                </a>
            </li>
              <li>
                <a href="#" class="nav-link submenu-toggle">
                    <i class="fa fa-shopping-cart"></i> Promotion
                </a>
                <ul class="submenu">
                    <li><a href="discount?action=add" class="nav-link"> Add Promo</a></li>
                    <li><a href="discount?action=list" class="nav-link"> Promotion Record</a></li>
                </ul>
            </li>
            <li>
                <a href="#" class="nav-link submenu-toggle">
                    <i class="fa fa-window-maximize"></i> Slideshow
                </a>
                <ul class="submenu">
                    <li><a href="slideshow?action=add" class="nav-link"> Add Slideshow</a></li>
                    <li><a href="slideshow" class="nav-link"> View Slideshow</a></li>
                </ul>
            </li>
            <%if(user.isManager()){%>
            <li>
                <a href="report" class="nav-link">
                    <i class="fa fa-chart-bar"></i> Reports
                </a>
            </li>
             <%}%>
             
            <li>
            <a href="user?action=profile" class="nav-link">
                    <i class="fa fa-address-card"></i> Profile</a>
            </li>
            <li>
                <a href="user?action=logout" class="nav-link">
                    <i class="fa fa-cog"></i> Logout
                </a>
            </li>
        </ul>
    </div>
</aside>
</div>
