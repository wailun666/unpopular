<footer id="footer">
    <div class="container">
        <div class="row">
            <div class="col-md-4">
                <div class="footer-item px-4">
                    <div class="company-brand">
                        <img src="${pageContext.request.contextPath}/images/unpopular-logo.png" alt="logo" class="footer-logo">
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="footer-menu px-3">

                    <h5>Services</h5>
                    <p>Great stories deserve great service. At <strong><%= application.getInitParameter("companyName") %></strong>, we promise fast delivery, secure 
                        shopping, and a worry-free return policy. Your next favorite book is just a click away! </p>
                </div>
            </div>

            <div class="col-md-3" >
                <div class="footer-menu px-2">
                    <h5>Contact Us</h5>
                    <ul class="menu-list">
                        <li class="menu-item">
                            <a href="">Tel: <%= application.getInitParameter("companyContactNumber") %></a>
                        </li>
                        <li class="menu-item">
                            <a href="">Fax: <%= application.getInitParameter("companyFax") %></a>
                        </li>
                        <li class="menu-item">
                            <a href="">Email: <%= application.getInitParameter("companyEmail") %></a>
                        </li>
                    </ul>
                    <!-- Social Media Icons Row -->
                    <div class="social-icons mt-3 d-flex justify-content-start gap-3 px-2">
                        <a href="https://www.facebook.com/UnpoularBookstore" target="_blank">
                            <img src="${pageContext.request.contextPath}/images/facebook-icon.png" alt="Facebook" width="24">
                        </a>
                        <a href="https://www.instagram.com/UnpoularBookstore" target="_blank">
                            <img src="${pageContext.request.contextPath}/images/instagram-icon.png" alt="Instagram" width="24">
                        </a>
                        <a href="https://twitter.com/UnpoularBookstore" target="_blank">
                            <img src="${pageContext.request.contextPath}/images/twitter-icon.png" alt="Twitter" width="24">
                        </a>
                    </div>
                </div>


            </div>


            <div class="col-md-2">
                <div class="footer-menu px-2">
                    <h5>My Account</h5>
                    <ul class="menu-list">
                        <li class="menu-item">
                            <a href="${pageContext.request.contextPath}/account?action=login">Sign In</a>
                        </li>
                        <li class="menu-item">
                            <a href="${pageContext.request.contextPath}/cart">View Cart</a>
                        </li>

                        <li class="menu-item">
                            <a href="${pageContext.request.contextPath}/profile?action=orderHistory">Track My Order</a>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</footer>

<div id="footer-bottom">
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="copyright">
                    <div class="row">
                        <div class="col-md-6">
                            <p><%= application.getInitParameter("copyright") %></p>
                        </div>
                        <div class="col-md-6">
                            <div class="social-links align-right">
                                <ul>
                                    <li>
                                        <a href="https://www.facebook.com/UnpoularBookstore"><i class="icon icon-facebook"></i></a>
                                    </li>
                                    <li>
                                        <a href="https://twitter.com/UnpoularBookstore"><i class="icon icon-twitter"></i></a>
                                    </li>
                                    <li>
                                        <a href="#"><i class="icon icon-youtube-play"></i></a>
                                    </li>
                                    <li>
                                        <a href="#"><i class="icon icon-behance-square"></i></a>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
