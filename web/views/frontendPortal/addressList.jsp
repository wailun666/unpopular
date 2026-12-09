<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@page import="java.util.List, model.entity.Address" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8" />
        <%@ include file="/views/required/storeHeader.jsp"%>
        <%@ include file="sidebar.html" %>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css" />

        <title>Shipping Address</title>

    </head>
    <body>
        <div class="main-content">

            <div class="py-2 row d-flex justify-content-center">
                <div class="card border-0 px-4 px-sm-5 py-3 ">

                    <h2 class="mb-1 px-2 text-center">Shipping address</h2>

                    <% if (session.getAttribute("errorMessage") != null) { %>
                    <p style="color:#DD5C46" class="m-0 p-0 text-center"><%= session.getAttribute("errorMessage") %></p>
                    <% session.removeAttribute("errorMessage"); %>
                    <% } %>

                    <% if (session.getAttribute("successMessage") != null) { %>
                    <p style="color:#84bc79" class="m-0 p-0 px-2 text-center"><%= session.getAttribute("successMessage") %></p>
                    <% session.removeAttribute("successMessage"); %>
                    <% } %>

                    <% 
                        List<Address> addressList = (List<Address>) request.getAttribute("addressList");
                        if(addressList == null || addressList.isEmpty()){
                    %>

                    <p class="mt-4 mb-4 px-2 text-sm text-center">No addresses found. </p>
                    <% } else { %>
                    <div class="mt-4 mb-4">
                        <% 
                            for (Address address : addressList) { 
                                String fullAddress = address.getAddress() + ", " + address.getPostcode() + ", " + address.getCity() + ", " + address.getState();
                                if(address.getDefaultAddress()){
                                    fullAddress = fullAddress + " (Default) ";
                                }
                            
                        %>
                        <div class="d-flex justify-content-between align-items-center border-bottom py-2 px-2 gap-2">
                            <p class="mb-0 flex-grow-1 me-3 <%= address.getDefaultAddress()? "default-address" : ""%>"><%= fullAddress %></p>
                            <% if(!address.getDefaultAddress()){%>
                            <a href="profile?action=setDefaultAddress&id=<%= address.getAddressId() %>"
                               class="btn d-flex align-items-center justify-content-center address-btn" data-toggle="tooltip" title="Set as default">
                                <i class="fa fa-edit"></i>
                            </a>

                            <%}%>
                            <a href="profile?action=deleteAddress&id=<%= address.getAddressId() %>"
                               class="btn d-flex align-items-center justify-content-center address-btn" data-toggle="tooltip" title="Delete address"
                               onclick="return confirm('Are you sure you want to delete this address?')" >
                                <i class="fa fa-trash"></i>
                            </a>

                        </div>
                        <% } %>
                    </div>
                    <% } %>

                    <div class="row py-3 mb-4 px-3">
                        <button type="button" class="btn text-center mb-1 py-2 mt-1"
                                onClick="window.location.href = 'profile?action=addAddress'">Add New Address</button>
                    </div>
                </div>
            </div>
        </div>
            <%@ include file="/views/required/storeFooter.jsp"%>
    </body>
</html>

