<%-- 
    Document   : error
    Created on : 23 Apr 2025, 10:22:13 pm
    Author     : jieer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Error</title>

        <%
            String referer = request.getHeader("referer");
            if(referer != null && referer.contains("/cms")){
        %>
        <%@ include file="/views/required/header.jsp"%>

        <% } else { %>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
        <%@ include file="/views/required/storeHeader.jsp"%>
        <% } %>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h1 class="error-message">Oops! An error occurred!</h1>
                    <p class="details">Sorry, something went wrong on our end. Please try again later.</p>
                    <a href="${pageContext.request.contextPath}<%= referer != null && referer.contains("/cms")? "/cms/dashboard" : "/index"%>">Go to Home</a>
                </main>
            </div>
        </div>
    </body>
</html>

