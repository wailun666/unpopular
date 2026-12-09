<%@ page language="java" contentType="text/html"
         pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.entity.Address" %>
<jsp:useBean id="customer" class="model.entity.Customer" scope="session" />

<!DOCTYPE html>
<html>
    <head>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Customer Address</title>
        <%@ include file="/views/required/header.jsp"%>
    </head>
    <body>
        <div class="container-fluid">

            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h2 class="mb-3">Address List for Customer ${customer.customerId}</h2>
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

                    <div class="card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h3 class="mb-0">Address Listing</h3>
                            <a href="customer?action=addAddress&id=${customer.customerId}" class="btn btn-success btn-sm">
                                <i class="fa fa-plus me-2"></i>Add New Address
                            </a>
                        </div>
                        <div class="card-body">
                            <% 
                                List<Address> addressList = (List<Address>) request.getAttribute("addressList");
                                if(addressList == null || addressList.isEmpty()){
                            %>
                            <div class="alert alert-warning">
                                <i class="fa fa-exclamation-triangle me-2"></i>
                                No address found. 
                            </div>
                            <% } else { %>
                            <div class="table-responsive">
                                <table class="table table-striped table-hover"> 
                                    <thead class="table-dark">
                                        <tr>
                                            <th>ID</th>
                                            <th>Address</th>
                                            <th>Postcode</th>
                                            <th>City</th>
                                            <th>State</th>                                                                              
                                            <th class="text-center">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Address address : addressList) { %>
                                        <tr>
                                            <td><%=address.getAddressId() %></td>
                                            <td><%=address.getAddress() %></td>
                                            <td><%=address.getPostcode() %></td>
                                            <td><%=address.getCity() %></td>
                                            <td><%=address.getState() %></td>
                                            <td class="text-center">
                                                <div class="btn-group" role="group">
                                                    <a href="customer?action=deleteAddress&addressId=<%=address.getAddressId() %>&custId=${customer.customerId}"  class="btn btn-danger btn-sm"
                                                       onclick="return confirm('Are you sure you want to delete this address?')" data-toggle="tooltip" title="Delete Address">
                                                        <i class="fa fa-trash"></i>
                                                    </a>
                                                </div>
                                            </td>
                                        </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                            <% } %>
                        </div>
                    </div>
                </main>
            </div>
        </div>
    </body>
</html>