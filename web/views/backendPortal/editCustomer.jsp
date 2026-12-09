<%@ page language="java" contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="model.entity.Customer" %>

<!DOCTYPE html>
<html>

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Edit Customer</title>
        <%@ include file="/views/required/header.jsp" %>
    </head>

    <body>
        <div class="container-fluid">

            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h2 class="mb-4">Edit Customer Information</h2>
                    <!-- Error Alert -->
                    <% String errorMessage=(String) session.getAttribute("errorMessage"); if (errorMessage !=null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert" id="errorAlert">
                        <%= errorMessage %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"
                                aria-label="Close"></button>
                    </div>
                    <% session.removeAttribute("errorMessage"); } %>
                    <div class="card mb-4 content-inner">
                        <div class="card-header">
                            <h4>Customer Information</h4>
                        </div>
                        <div class="card-body">
                            <form action="customer?action=edit&id=${customer.customerId}" method="post">
                                <div class="mb-3 row align-items-center">
                                    <label for="id" class="col-sm-2 col-form-label pe-0">Customer
                                        ID</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="id" name="id"
                                               value="${customer.customerId}" disabled />
                                    </div>
                                </div>

                                <div class="mb-3 row align-items-center">
                                    <label for="username"
                                           class="col-sm-2 col-form-label pe-0">Username</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="id" name="username"
                                               value="${customer.username}" disabled />
                                    </div>
                                </div>
                                <div class="mb-3 row align-items-center">
                                    <label for="name" class="col-sm-2 col-form-label pe-0">Customer
                                        Name</label>
                                    <div class="col-sm-10 position-relative">
                                        <input type="text" class="form-control position-relative"
                                               id="name" name="name" value="${customer.name}" required
                                               ${user.manager && !customer.trash? "" : "disabled" } />
                                    </div>
                                </div>

                                <div class="mb-3 row align-items-center">
                                    <label for="gender"
                                           class="col-sm-2 col-form-label pe-0">Gender</label>
                                    <div class="col-sm-10">
                                        <input type="radio" id="female" name="gender" value="F"
                                               ${customer.gender==null || customer.gender=='F' ? 'checked'
                                                 : '' } ${user.manager && !customer.trash? "" : "disabled"
                                               } /> Female
                                        <input type="radio" id="male" name="gender" value="M"
                                               ${customer.gender=='M' ? 'checked' : '' } ${user.manager &&
                                                 !customer.trash? "" : "disabled" } /> Male
                                    </div>
                                </div>

                                <fmt:formatDate value="${customer.birthdate}" pattern="yyyy-MM-dd"
                                                var="formattedBirthdate" />
                                <div class="mb-3 row">
                                    <label for="birthdate" class="col-sm-2 col-form-label pe-0">Birth
                                        Date</label>
                                    <div class="col-sm-10">
                                        <input type="date" class="form-control" id="birthdate"
                                               name="birthdate" value="${formattedBirthdate}" required
                                               ${user.manager && !customer.trash? "" : "disabled" } />
                                    </div>
                                </div>

                                <div class="mb-3 row align-items-center">
                                    <label for="email"
                                           class="col-sm-2 col-form-label pe-0">Email</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="email" name="email"
                                               value="${customer.email}" required ${user.manager &&
                                                        !customer.trash? "" : "disabled" } />
                                    </div>
                                </div>

                                <div class="mb-3 row align-items-center">
                                    <label for="contactNumber"
                                           class="col-sm-2 col-form-label pe-0">Contact Number</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="contactNumber"
                                               name="contactNumber" value="${customer.contactNumber}"
                                               required ${user.manager && !customer.trash? "" : "disabled"
                                               } />
                                    </div>
                                </div>

                                <fmt:formatDate value="${customer.createdAt}"
                                                pattern="dd-MM-yyyy HH:mm:ss" var="formattedCreatedAt" />

                                <div class="mb-3 row align-items-center">
                                    <label for="createdAt" class="col-sm-2 col-form-label pe-0">Created
                                        At</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" name="createdAt"
                                               value="${formattedCreatedAt}" disabled>
                                    </div>
                                </div>

                                <fmt:formatDate value="${customer.updatedAt}"
                                                pattern="dd-MM-yyyy HH:mm:ss" var="formattedUpdatedAt" />

                                <div class="mb-3 row align-items-center">
                                    <label for="updatedAt" class="col-sm-2 col-form-label pe-0">Updated
                                        At</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" name="updatedAt"
                                               value="${formattedUpdatedAt}" disabled>
                                    </div>
                                </div>


                                <div class="row">
                                    <div class="col-12 text-end">
                                        <a href="customer" class="btn btn-secondary me-2">
                                            <i class="fa fa-times me-2"></i>Back
                                        </a>
                                        <% Customer customer=(Customer)
                                                            request.getAttribute("customer"); if(!customer.getTrash()){%>
                                        <button type="button"
                                                onclick="window.location = 'customer?action=address&id=${customer.customerId}'"
                                                class="btn btn-primary">
                                            <i class="fa fa-edit me-2"></i>View / Edit Address
                                        </button>
                                        <%}%>    
                                        <% if(user.isManager() &&
                                                            !customer.getTrash()){%>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fa fa-save me-2"></i>Save
                                        </button>
                                        <%}%>

                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </main>
            </div>
        </div>

    </body>

</html>