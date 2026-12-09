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

        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css" />

        <title>Forgot Password</title>

    </head>
    <body>
        <div class="container-fluid px-1 px-md-2 px-lg-4 py-5 mx-auto">
            <div class="row d-flex justify-content-center">
                <div class="col-xl-7 col-lg-8 col-md-9 col-sm-11">
                    <div class="card border-0 px-4 px-sm-5 py-3 " id="forgotPassword-card">

                        <h2 class="mb-4 px-2 text-center">Password Recovery</h2>

                        <form action="<%=request.getContextPath()%>/account?action=verifyUser" method="post">
                            <% if (session.getAttribute("errorMessage") != null) { %>
                            <p style="color:#DD5C46" class="m-0 p-0 text-center"><%= session.getAttribute("errorMessage") %></p>
                            <% session.removeAttribute("errorMessage"); %>
                            <% } %>

                            <div class="px-1 mb-0 d-flex align-items-center form-group ">
                                <input type="text" id="username-field" name="username" placeholder="Enter Your Username" 
                                       value="${customer.username != null ? customer.username : '' }"  class="flex-grow-1" required /> 	
                                <input type="submit" value="Confirm" id="username-btn" /> 
                            </div>
                        </form>
                        <hr class="mb-4 mt-1"/>
                        <form action="<%=request.getContextPath()%>/account?action=verifySecurityQuestion" method="post" class="mt-0">

                            <div class="row px-3 mb-1">
                                <input type="text" name="securityQuestion" placeholder="Security Question"
                                       value="${customer.questionId.question != null ? customer.questionId.question : '' }" disabled/>
                            </div>
                            <div class="px-1 mb-0 d-flex align-items-center form-group">
                                <input type="text" id="answer-field" name="securityAnswer" placeholder="Enter Security Answer" class="flex-grow-1"
                                       ${customer.questionId != null ? "" : "disabled" } /> 	
                                <input type="submit" value="Submit" id="answer-btn" ${customer.questionId != null ? "" : "disabled" } required/> 
                            </div>
                        </form>
                        <p class="mt-2 mb-0 px-2 text-sm text-center">Already have an account? <a href="account?action=login"><u>Login here. </u></a></p>
                        <p class="mt-0 mb-4 px-2 text-sm text-center">Don't have an account? <a href="account?action=register"><u>Create one! </u></a></p>
                    </div>
                </div>
            </div>
        </div>
            <%@ include file="/views/required/storeFooter.jsp"%>
    </body>
</html>
