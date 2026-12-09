<%-- 
    Document   : resetSecurityQuestion
    Created on : 24 Apr 2025, 11:53:08 am
    Author     : jieer
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.entity.Customer, model.entity.Securityquestion" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8" />

        <%@ include file="/views/required/storeHeader.jsp"%>
        <%@ include file="sidebar.html" %>

        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css" />

        <title>Reset Security Answer</title>

    </head>
    <body>
        <div class="main-content">
            <div class="py-2 mx-auto">
                <div class="row d-flex justify-content-center">

                    <div class="card border-0 px-4 px-sm-5 py-3 " id="forgotPassword-card">

                        <h2 class="mb-1 px-2 text-center">Reset Security Answer</h2>

                        <% 
                            Customer customer = (Customer) session.getAttribute("loginCust");
                            if (customer.getUsername().equals(customer.getSecurityAnswer()) && customer.getSecurityAnswer().contains("#")) { 
                        %>
                        <p style="color:#666" class="m-0 p-0 text-center">You are advised to reset your security answer, since your account is registered by staff. </p>
                        <% } %>

                        <% if (session.getAttribute("securityErrorMessage") != null) { %>
                        <p style="color:#DD5C46" class="m-0 p-0 text-center"><%= session.getAttribute("securityErrorMessage") %></p>
                        <% session.removeAttribute("securityErrorMessage"); %>
                        <% } %>

                        <% if (session.getAttribute("securitySuccessMessage") != null) { %>
                        <p style="color:#84bc79" class="m-0 p-0 px-2 text-center"><%= session.getAttribute("securitySuccessMessage") %></p>
                        <% session.removeAttribute("securitySuccessMessage"); %>
                        <% } %>

                        <form action="<%= request.getContextPath()%>/profile?action=resetSecurityAnswer" method="post">

                            <div class="row px-4 mt-4">
                                <label class="mb-0 "><h4 class="mb-0 text-md">Security Question</h4></label>
                                <select name="securityQuestion" id="securityQuestion" class="form-xl form-select" required>
                                    <% 			
                                            List<Securityquestion> questions = (List<Securityquestion>) session.getAttribute("questions");
                                            for(Securityquestion q : questions){
                                    %>
                                    <option value="<%=q.getQuestionId() %>"><%=q.getQuestion()%></option> 
                                    <% 
                                            } 
                                    %>
                                </select>
                            </div>
                            <div class="row px-4 mt-4">
                                <label class="mb-0"><h4 class="mb-0 text-md">Security Answer</h4></label>
                                <input type="text"  id="securityAnswer" name="securityAnswer" required/>
                            </div>

                            <div class="d-flex justify-content-end gap-2 px-3 py-4">
                                <button type="button" class="btn text-center" onclick="window.location.href = '<%= request.getContextPath() %>/profile?action=resetSecurityAnswer';">Cancel</button>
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
