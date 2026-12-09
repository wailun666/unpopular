<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:useBean id="customer" class="model.entity.Customer" scope="request" />

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8" />
        <%@ include file="/views/required/storeHeader.jsp"%>
        <%@ include file="sidebar.html" %>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css" />
        <title>Profile</title>

    </head>
    <body>
        <div class="main-content">

            <form action="profile" method="post">
                <div class="py-2 row d-flex justify-content-center">
                    <div class="card border-0 px-4 px-sm-5 py-3 mb-0">

                        <h2 class="mb-1 px-2 text-center">Profile</h2>

                        <% if (session.getAttribute("errorMessage") != null) { %>
                        <p style="color:#DD5C46" class="m-0 p-0 px-2 text-center"><%= session.getAttribute("errorMessage") %></p>
                        <% session.removeAttribute("errorMessage"); %>
                        <% } %>

                        <% if (session.getAttribute("successMessage") != null) { %>
                        <p style="color:#84bc79" class="m-0 p-0 px-2 text-center"><%= session.getAttribute("successMessage") %></p>
                        <% session.removeAttribute("successMessage"); %>
                        <% } %>

                        <div class="row mt-3">
                            <div class="col-md-6 px-3">
                                <label class="mb-0 px-2"><h4 class="mb-0 text-md">Full Name</h4></label>
                                <input type="text" name="name" class="ml-2" value="${customer.name}" required />
                            </div>
                            <div class="col-md-6">
                                <label class="mb-3 px-2"><h4 class="mb-0 text-md">Gender</h4></label>
                                <div class="d-flex align-items-center gap-3 mb-0 px-3">
                                    <div class="form-check form-check-inline">
                                        <input class="form-check-input" type="radio" id="female" name="gender" value="F"
                                               ${customer.gender == null || customer.gender == 'F' ? 'checked' : ''} />
                                        <label class="form-check-label " for="female">Female</label>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <input class="form-check-input" type="radio" id="male" name="gender" value="M"
                                               ${customer.gender == 'M' ? 'checked' : ''} />
                                        <label class="form-check-label" for="male">Male</label>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row px-3">
                            <label class="mb-0 px-2"><h4 class="mb-0 text-md">Username</h4></label>
                            <input type="text" name="username" value="${customer.username}" disabled />
                        </div>
                        <fmt:formatDate value="${customer.birthdate}" pattern="yyyy-MM-dd" var="formattedBirthdate" />
                        <div class="row px-3">
                            <label class="mb-0 px-2"><h4 class="mb-0 text-md">Birth Date</h4></label>
                            <input type="date" name="birthdate" value="${formattedBirthdate}" required/>
                        </div>
                        <div class="row px-3">
                            <label class="mb-0 px-2"><h4 class="mb-0 text-md">Email Address</h4></label>
                            <input type="text" name="email" value="${customer.email}" required />
                        </div>
                        <div class="row px-3">
                            <label class="mb-0 px-2"><h4 class="mb-0 text-md">Contact Number</h4></label>
                            <input type="text" name="contactNumber" value="${customer.contactNumber}" required />
                        </div>

                        <div class="d-flex justify-content-end gap-2">
                            <button type="submit" class="btn text-center ">Update</button>
                            <button type="button" class="btn text-center" onclick="if (confirm('Are you sure you want to deactivate your account?')) {
                                        window.location.href = 'profile?action=deactivate';
                                        alert('Account deactivated! ');
                                    }">Deactivate</button>
                        </div>
                    </div>
                </div>
            </form>
        </div>
            <%@ include file="/views/required/storeFooter.jsp"%>
    </body>
</html>
