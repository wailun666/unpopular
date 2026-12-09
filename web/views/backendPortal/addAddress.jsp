<%@ page language="java" contentType="text/html"
         pageEncoding="UTF-8"%>
<%@ page import="model.dao.State, model.entity.Address" %>
<jsp:useBean id="customer" class="model.entity.Customer" scope="request" />

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Add New Address</title>
        <%@ include file="/views/required/header.jsp"%>
    </head>

    <body>
        <div class="container-fluid">

            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h2 class="mb-4">Add New Address</h2>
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
                    <div class="card mb-4 content-inner">
                        <div class="card-header">
                            <h4>Address Details</h4>
                        </div>
                        <div class="card-body">
                            <form action="<%= request.getContextPath() %>/cms/customer?action=addAddress&id=${customer.customerId}" method="post" >
                                <div class="mb-3 row align-items-center">
                                    <label for="address" class="col-sm-2 col-form-label pe-0">Address</label>
                                    <div class="col-sm-10">
                                        <input type="text" id="address" name="address" class="form-control" value="${address.address != null ? address.address : '' }" required/>
                                    </div>
                                </div>

                                <div class="mb-3 row align-items-center">
                                    <label for="postcode" class="col-sm-2 col-form-label pe-0">Postcode</label>
                                    <div class="col-sm-10">
                                        <input type="text" id="postcode" name="postcode" class="form-control" value="${address.postcode != null ? address.postcode : '' }" required/>
                                    </div>
                                </div>

                                <div class="mb-3 row align-items-center">
                                    <label for="city" class="col-sm-2 col-form-label pe-0">City</label>
                                    <div class="col-sm-10">
                                        <input type="text" id="city" name="city" class="form-control" value="${address.city != null ? address.city : '' }" required/>
                                    </div>
                                </div>

                                <div class="mb-3 row align-items-center">
                                    <label for="state" class="col-sm-2 col-form-label pe-0">State</label>
                                    <div class="col-sm-10">
                                        <select id="state" name="state" class="form-control" required>
                                            <option value="" selected >--Choose state--</option> 
                                            <% 
                                                Address address = (Address) session.getAttribute("address");
                                                State[] states = State.values();
                                                for(State s : states){
                                            %>
                                            <option value="<%=State.getFullName(s.name()) %>" 
                                                    <%= address !=null && address.getState() !=null && State.getFullName(s.name()).equals(address.getState())? "selected" : "" %>>
                                                            <%=State.getFullName(s.name()) %></option> 
                                            <%  }  %>
                                        </select>
                                    </div>

                                    <div class="row">
                                        <div class="col-12 text-end mt-4">
                                            <button type="submit" class="btn btn-primary">
                                                <i class="fa fa-save me-2"></i>Save
                                            </button>
                                        </div>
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