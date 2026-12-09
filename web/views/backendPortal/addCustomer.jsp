<%@ page language="java" contentType="text/html"
         pageEncoding="UTF-8"%>
<jsp:useBean id="customer" class="model.entity.Customer" scope="session" />
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Add New Customer</title>
        <%@ include file="/views/required/header.jsp"%>
    </head>

</head>
<body>

    <div class="container-fluid">

        <div class="row">
            <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                <h2 class="mb-4">Add New Customer</h2>

                <!-- Success Alert -->
                <%
                    String successMessage = (String) session.getAttribute("successMessage");
                    if (successMessage != null) {
                %>
                <div class="alert alert-success alert-dismissible fade show" role="alert" id="successAlert">
                    <%= successMessage %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
                <%
                    session.removeAttribute("successMessage");
                    }
                %>

                <!-- Error Alert -->
                <%
                    String errorMessage = (String) session.getAttribute("errorMessage");
                    if (errorMessage != null) {
                %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert" id="errorAlert">
                    <%= errorMessage %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
                <%
                    session.removeAttribute("errorMessage");
                    }
                %>
                <div class="card content-inner">
                    <div class="card-header">
                        <h4>Customer Information</h4>
                    </div>
                    <div class="card-body">
                        <form action="customer?action=add" method="post">

                            <div class="mb-3 row align-items-center">
                                <label for="id" class="col-sm-2 col-form-label pe-0">Customer ID</label>
                                <div class="col-sm-10">
                                    <input type="text" class="form-control" id="id" name="id" value="${id}" disabled />
                                </div>
                            </div>

                            <div class="mb-3 row">
                                <label for="name" class="col-sm-2 col-form-label pe-0">Customer Name</label>
                                <div class="col-sm-10">
                                    <input type="text" id="name" class="form-control" name="name" value="${customer.name != null ? customer.name : '' }" required/>
                                </div>
                            </div>

                            <div class="mb-3 row">
                                <label for="gender" class="col-sm-2 col-form-label pe-0">Gender</label>
                                <div class="col-sm-10">
                                    <input type="radio" id="female" name="gender" value="F" ${customer.gender == null || customer.gender == 'F' ? 'checked' : '' } /> Female
                                    <input type="radio" id="male" name="gender" value="M" ${customer.gender == 'M' ? 'checked' : '' } /> Male
                                </div>
                            </div>

                            <div class="mb-3 row">
                                <label for="birthdate" class="col-sm-2 col-form-label pe-0">Birth Date</label>
                                <div class="col-sm-10">
                                    <input type="date" class="form-control" id="birthdate" name="birthdate" value="${customer.birthdate != null ? customer.birthdate : '' }" required/>
                                </div>
                            </div>

                            <div class="mb-3 row">
                                <label for="email" class="col-sm-2 col-form-label pe-0">Email</label>
                                <div class="col-sm-10">
                                    <input type="text" class="form-control" id="email" name="email" value="${customer.email != null ? customer.email : '' }" required />
                                </div>
                            </div>

                            <div class="mb-3 row">
                                <label for="contactNumber" class="col-sm-2 col-form-label pe-0">Contact Number</label>
                                <div class="col-sm-10">
                                    <input type="text" class="form-control" id="contactNumber" name="contactNumber" value="${customer.contactNumber != null ? customer.contactNumber : '' }" required/>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-12 text-end">
                                    <a href="customer" class="btn btn-secondary me-2">
                                    <i class="fa fa-times me-2"></i>Back
                                    </a>
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fa fa-save me-2"></i>Save
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
                <p class="text-sm mt-0 mx-2">* Customer's password and security answer will be the same as the username by default. </p>
            </main>
        </div>
    </div>


</body>
</html>