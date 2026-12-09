<%@ page language="java" contentType="text/html"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8" />        

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.1/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" />

        <%@ include file="/views/required/storeHeader.jsp"%>

        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css" />

        <title>Account Login</title>
    </head>
    <body>
        <form action="account?action=login" method="post">
            <div class="container-fluid px-1 px-md-2 px-lg-4 py-5 mx-auto">
                <div class="row d-flex justify-content-center">
                    <div class="col-xl-7 col-lg-8 col-md-9 col-sm-11">
                        <div class="card border-0 px-4 px-sm-5 py-3 ">

                            <h2 class="mb-4 px-2 text-center">Login</h2>

                            <% if (session.getAttribute("errorMessage") != null) { %>
                            <p style="color:#DD5C46" class="mb-4 p-0 text-center"><%= session.getAttribute("errorMessage") %></p>
                            <% session.removeAttribute("errorMessage"); %>
                            <% } %>

                            <% if (session.getAttribute("loginCust") != null) { %>
                            <p style="color:#84bc79" class="mb-4 p-0 text-center">You have already login. Start shopping now~ </p>
                            <% } %>

                            <% if (session.getAttribute("successMessage") != null) { %>
                            <p style="color:#84bc79" class="mb-4 p-0 text-center"><%= session.getAttribute("successMessage") %></p>
                            <% session.removeAttribute("successMessage"); %>
                            <% } %>
                            <div class="px-2 d-flex align-items-center form-group">
                                <i class="input-icon fa fa-user"></i><input type="text" name="username" placeholder="Your Username" class="flex-grow-1" id="username" required/> 	
                            </div>
                            <div class="px-2 mb-0 d-flex align-items-center form-group password-container">
                                <i class="input-icon fa fa-lock"></i><input type="password" name="password" placeholder="Your Password" class="flex-grow-1" id="password" required/> 
                                <span class="toggle-icon" id="toggleIcon" onclick="togglePassword(this)">
                                    <i class="fas fa-eye"></i>
                                </span>                           
                            </div>
                            <p class="mt-0 mb-4 py-0 px-2 text-sm text-right"><a href="account?action=forgotPassword"><u><i>Forgot password? </i></u></a></p>


                            <div class="row mb-1 px-4">
                                <button type="submit" class="btn text-center mb-0 py-2 ${loginCust != null? "btnDisabled" : ""}"  >Login</button>
                            </div>
                            <p class="mt-0 mb-4 px-2 text-sm text-center">Don't have an account? <a href="account?action=register"><u>Create one! </u></a></p>
                        </div>
                    </div>
                </div>
            </div>
        </form>
            <%@ include file="/views/required/storeFooter.jsp"%>
    </body>
</html>

