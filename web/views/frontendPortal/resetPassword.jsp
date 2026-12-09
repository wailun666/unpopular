<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.entity.Customer, model.entity.Securityquestion" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.1/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" />

        <%@ include file="/views/required/storeHeader.jsp"%>

        <% if(session.getAttribute("reset")!=null){ %>
        <%@ include file="sidebar.html" %>
        <% } %>


        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css" />

        <title>Reset Password</title>

    </head>
    <body>
        <div class="main-content">
            <div class="py-2 mx-auto">
                <div class="row d-flex justify-content-center">
                    <div class="card border-0 px-4 px-sm-5 py-3 <%= session.getAttribute("reset") != null ? "" : " py-3" %>" 
                         style="<%= session.getAttribute("reset") != null ? "" : "width: 40%;" %>" 
                         id="forgotPassword-card">

                        <h2 class="mb-4 px-2 text-center">Reset Password</h2>

                        <%  if(session.getAttribute("reset")!=null){
                            Customer customer = (Customer) session.getAttribute("loginCust");
                            if (customer.getUsername().equals(customer.getPassword()) && customer.getPassword().contains("#")) { 
                        %>
                        <p style="color:#666" class="m-0 p-0 text-center">You are advised to reset your password, since your account is registered by staff. </p>
                        <% } }%>

                        <% if (session.getAttribute("errorMessage") != null) { %>
                        <p style="color:#DD5C46" class="m-0 p-0 text-center"><%= session.getAttribute("errorMessage") %></p>
                        <% session.removeAttribute("errorMessage"); %>
                        <% } %>

                        <% if (session.getAttribute("successMessage") != null) { %>
                        <p style="color:#84bc79" class="m-0 p-0 px-2 text-center"><%= session.getAttribute("successMessage") %></p>
                        <% session.removeAttribute("successMessage"); %>
                        <% } %>

                        <form action="<%= session.getAttribute("reset")!=null? request.getContextPath() + "/profile?action=resetPassword" : request.getContextPath() + "/account?action=resetPassword" %>" method="post">

                            <% if(session.getAttribute("reset")!=null){ %>
                            <div class="row px-3 mb-3 mt-4">
                                <label class="mb-0 px-3"><h4 class="mb-0 text-md">Current Password</h4></label>
                                <div class="password-container">
                                    <input type="password" id="currentPassword" name="currentPassword" class="ml-2"required />
                                    <span class="toggle-icon" id="toggleIcon" onclick="togglePassword(this)">
                                        <i class="fas fa-eye"></i>
                                    </span>   
                                </div>    
                            </div>
                            <% } %>
                            <div class="row px-3 mb-3">
                                <label class="mb-0 px-3"><h4 class="mb-0 text-md">New Password</h4></label>

                                <div class="password-container">
                                    <input type="password" id="newPassword" name="newPassword" class="ml-2" required/>
                                    <span class="toggle-icon" id="toggleIcon" onclick="togglePassword(this)">
                                        <i class="fas fa-eye"></i>
                                    </span>       
                                </div>
                            </div>

                            <div class="row px-3 mb-3 ">
                                <label class="mb-0 px-3"><h4 class="mb-0 text-md">Confirm Password</h4></label>
                                <div class="password-container">
                                    <input type="password" id="confirmPassword" name="confirmPassword" class="ml-2" required/>
                                    <span class="toggle-icon" id="toggleIcon" onclick="togglePassword(this)">
                                        <i class="fas fa-eye"></i>
                                    </span>       
                                </div>
                            </div>

                            <div class="d-flex justify-content-end gap-2 px-3">
                                <button type="button" class="btn text-center" onclick="window.location.href = '<%= session.getAttribute("reset")!=null? request.getContextPath() + "/profile?action=resetPassword" : request.getContextPath() + "/account?action=login" %>';">Cancel</button>
                                <button type="submit" class="btn text-center ">Submit</button>
                            </div>
                        </form>

                    </div>

                </div>
            </div>
        </div>
        <footer>
            <%@ include file="/views/required/storeFooter.jsp"%>
        </footer>
    </body>
</html>
