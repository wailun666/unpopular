<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet"
      integrity="sha384-4bw+/aepP/YC94hEpVNVgiZdgIC5+VKNBQNGCHeKRQN+PtmoHDEXuppvnDJzQIu9" crossorigin="anonymous">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/normalize.css">
<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/icomoon/icomoon.css">
<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/vendor.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
<script src="${pageContext.request.contextPath}/js/all.js"></script>

<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">

<%
    String currentPath = request.getRequestURI();
    String indexPath = ((jakarta.servlet.http.HttpServletRequest)request).getContextPath() + "/index";
%>

<div id="header-wrap">
    <header id="header" >
        <div class="container-fluid">
            <div class="row">

                <div class="col-md-2">
                    <div class="main-logo">
                        <a href="index"><img src="${pageContext.request.contextPath}/images/unpopular-logo1.png" alt="logo"  ></a>
                    </div>

                </div>

                <div class="col-md-10">

                    <nav id="navbar">
                        <div class="main-menu stellarnav">
                            <ul class="menu-list">



                                <li class="menu-item"><a href="${pageContext.request.contextPath}/store" class="nav-link">Product</a></li>
                                <li class="menu-item">
                                    <a href="<%= currentPath.equals(indexPath) ? "#popular-books" : (indexPath + "#popular-books") %>" class="nav-link">Popular</a>
                                </li>
                                <li class="menu-item">
                                    <a href="<%= currentPath.equals(indexPath) ? "#new-arrivals" : (indexPath + "#new-arrivals") %>" class="nav-link">New Arrivals</a>
                                </li>
                                <li class="menu-item"><a href="${pageContext.request.contextPath}/index?action=outlet" class="nav-link">Our Store</a></li>

                                <li class="menu-item"><a href="${pageContext.request.contextPath}/index?action=aboutUs" class="nav-link">About Us</a></li>

                                <li class="p-3 dropdown mx-1">
                                    <i class="icon icon-user "></i>
                                    <ul>
                                        <%if(session.getAttribute("loginCust")==null){%>
                                        <li><a href="account?action=login">Login</a></li>
                                        <li><a href="account?action=register">Register</a></li>         
                                            <%}else {%>
                                        <li class="active"><a href="profile">View Account</a></li>
                                        <li><a href="profile?action=logout" onClick="if (confirm('Are you sure you want to logout?')) {
                                                    alert('Logout successful! ');
                                                }">Logout</a></li>   

                                        <%}%>

                                    </ul>
                                </li>
                                <%
                                    Object loginCust = session.getAttribute("loginCust");
                                    Object numOfCartItems = session.getAttribute("numOfCartItems");
                                %>
                                <a href="<%= request.getContextPath() %>/cart" class="cart for-buy mx-3 position-relative">
                                    <i class="fa fa-shopping-cart"></i>
                                    <% if (loginCust != null && numOfCartItems != null) { %>
                                    <span class="cart-badge"><%= numOfCartItems %></span>
                                    <% } %>
                                </a>
                                <div class="action-menu mx-2">

                                    <div class="search-bar">
                                        <a href="#" class="search-button search-toggle" data-selector="#header-wrap">
                                            <i class="icon icon-search"></i>
                                        </a>
                                        <div class="search-box">
                                            <div class="search-input-group">
                                                <input class="search-field text search-input" placeholder="Search for products..."
                                                       type="text" autocomplete="off">

                                            </div>
                                        </div>
                                        <div class="search-results"></div>
                                    </div>
                                </div>


                            </ul>

                            <div class="hamburger">
                                <span class="bar"></span>
                                <span class="bar"></span>
                                <span class="bar"></span>
                            </div>

                        </div>
                    </nav>

                </div>

            </div>
        </div>
    </header>

</div><!--header-wrap-->

<style>
    /* Add this CSS to your existing styles */
    .menu-item ul {
        display: none;
        position: absolute;
        background-color: white;
        border: 1px solid #ccc;
        z-index: 1000;
        width: fit-content;  /* Make width fit the content */
        max-width: 10px;    /* Minimum width to prevent too narrow */
        padding: 2px;       /* Minimal padding */
    }

    .menu-item:hover ul {
        display: block;
    }

    /* Add small font size for dropdown items */
    .menu-item ul li {
        padding: 2px 8px;   /* Small padding around items */
        white-space: nowrap; /* Prevent text wrapping */
    }

    .dropdown ul {
        display: none;
        position: absolute;
        background-color: white;
        border: 1px solid #ccc;
        z-index: 1000;
        width: max-content;  /* This will make it exactly fit the text */
        padding: 0;         /* Remove padding */
        margin: 0;          /* Remove margin */
    }

    .dropdown ul li {
        padding: 10px 10px;   /* Add padding to list items instead */
        white-space: nowrap; /* Prevent text wrapping */
    }

    .dropdown ul li a {
        font-size: 15px;    /* Smaller font size */
        display: block;
        padding: 0;         /* Remove padding from links */
        margin: 0;          /* Remove margin from links */
    }
    
    .dropdown ul li a:hover {
        color: #C5A992;
    }
    /* Make the user icon smaller too */
    .icon-user {
        font-size: 17px;
    }

    /* Search Results Specific Styling */
    .search-box {
        position: relative;
        width: 300px;
    }

    .search-input-group {
        position: relative;
    }

    .search-field {
        width: 100%;
        padding: 10px 15px;
        border: 1px solid #e0e0e0;
        border-radius: 8px;
        outline: none;
        transition: all 0.3s ease;
    }

    .search-field:focus {
        border-color: #C5A992;
        box-shadow: 0 0 0 2px rgba(197, 169, 146, 0.1);
    }

    .search-results {
        position: absolute;
        top: calc(100%);
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        z-index: 9999;
        height: fit-content;
        overflow-y: auto;
        border: 1px solid #eee;
        width: 350px; 
        display: none; 
        background-color: #fdfcfb;
    }

    .search-results .product-list {
        display: block;
        width: 100%;
        list-style: none;
        margin: 0;
        padding: 8px 0;
    }

    .search-results .product-item1 {
        padding: 10px 15px;
        transition: all 0.2s ease;
        cursor: pointer;
        border-bottom: 1px solid #f5f5f5;
    }

    .search-results .product-item1:last-child {
        border-bottom: none;
    }

    .search-results .product-item1:hover {
        background-color: #f8f9fa;
    }

    .search-results .product-link {
        display: flex;
        align-items: center;
        text-decoration: none;
        color: inherit;
        padding: 5px 0;
    }

    .search-results .product-image {
        width: 50px;
        height: 50px;
        min-width: 50px;
        margin-right: 15px;
        border-radius: 4px;
        overflow: hidden;
        background: #fff;
    }

    .search-results .product-image img {
        width: 100%;
        height: 100%;
        object-fit: cover;
    }

    .search-results .product-info {
        flex: 1;
    }

    .search-results .product-info h4 {
        margin: 0 0 4px 0;
        font-size: 14px;
        color: #333;
        line-height: 1.3;
    }

    .search-results .product-info .price {
        margin: 0;
        font-weight: 600;
        color: #C5A992;
        font-size: 14px;
    }

    .search-results .no-results {
        padding: 15px;
        text-align: center;
        color: #666;
        font-size: 14px;
    }

    .search-results .loading {
        padding: 15px;
        text-align: center;
        color: #666;
    }

    .search-results .loading:after {
        content: "";
        animation: dots 1.5s steps(5, end) infinite;
    }

    @keyframes dots {
        0%, 20% {
            content: ".";
        }
        40% {
            content: "..";
        }
        60%, 100% {
            content: "...";
        }
    }

    .search-results .error {
        padding: 12px 15px;
        text-align: center;
        color: #dc3545;
        background: #fff;
        font-size: 13px;
        border-radius: 4px;
        margin: 8px;
    }

    /* Custom scrollbar */
    .search-results::-webkit-scrollbar {
        width: 6px;
    }

    .search-results::-webkit-scrollbar-track {
        background: #f5f5f5;
        border-radius: 6px;
    }

    .search-results::-webkit-scrollbar-thumb {
        background: #ddd;
        border-radius: 6px;
    }

    .search-results::-webkit-scrollbar-thumb:hover {
        background: #C5A992;
    }
</style>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-HwwvtgBNo3bZJJLYd8oVXjrBZt8cqVSpeBNS5n7C8IVInixGAoxmnlMuBnhbgrkm"
crossorigin="anonymous"></script>
<script src="${pageContext.request.contextPath}/js/plugins.js"></script>
<script src="${pageContext.request.contextPath}/js/script.js"></script>