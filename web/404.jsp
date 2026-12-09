<%-- 
    Document   : 404
    Created on : 23 Apr 2025, 9:25:26 pm
    Author     : jieer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Error - 404</title>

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
                    <h1>Oops! Page not found (404).</h1>
                    <p>The requested URL was not found on the server. That's all we know. </p>

                    <a href="${pageContext.request.contextPath}<%= referer != null && referer.contains("/cms")? "/cms/dashboard" : "/index"%>">Go to Home</a>
                </main>
            </div>
        </div>
    </body>
</html>
