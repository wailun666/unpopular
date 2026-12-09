<%@ page language="java" contentType="text/html"
         pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="model.dao.State, model.entity.Address" %>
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

            <form action="profile?action=addAddress" method="post">
                <div class="row d-flex justify-content-center">
                    <div class="card border-0 px-4 px-sm-5 py-3 ">

                        <h2 class="mb-1 px-2 text-center">Add New Address</h2>

                        <% if (session.getAttribute("errorMessage") != null) { %>
                        <p style="color:#DD5C46" class="m-0 p-0 text-center"><%= session.getAttribute("errorMessage") %></p>
                        <% session.removeAttribute("errorMessage"); %>
                        <% } %>

                        <% if (session.getAttribute("successMessage") != null) { %>
                        <p style="color:#84bc79" class="m-0 p-0 px-2 text-center"><%= session.getAttribute("successMessage") %></p>
                        <% session.removeAttribute("successMessage"); %>
                        <% } %>


                        <div class="row px-3 mt-4">
                            <label class="mb-0 px-2"><h4 class="mb-0 text-md">Address</h4></label>
                            <input type="text" name="address" value="${address.address}" required />
                        </div>
                        <div class="row px-3">
                            <label class="mb-0 px-2"><h4 class="mb-0 text-md">Postcode</h4></label>
                            <input type="text" name="postcode" value="${address.postcode}" required />
                        </div>
                        <div class="row px-3">
                            <label class="mb-0 px-2"><h4 class="mb-0 text-md">City</h4></label>
                            <input type="text" name="city" value="${address.city}" required />
                        </div>
                        <div class="row px-3">
                            <label class="mb-0 px-2"><h4 class="mb-0 text-md">Address</h4></label>
                            <select id="state" name="state" class="form-control" required>
                                <option value="" selected disabled>-- Select State --</option>
                                <% 
                                    Address address = (Address) session.getAttribute("address");
                                    State[] states = State.values();
                                    for(State s : states){
                                %>
                                <option value="<%=State.getFullName(s.name()) %>" 
                                        <%= address !=null && address.getState() !=null && State.getFullName(s.name()).equals(address.getState())? "selected" : "" %>>
                                    <%=State.getFullName(s.name()) %></option>                                 <% 
                } 
                                    %>
                            </select>
                        </div>
                        <div class="px-2 d-flex">
                            <input type="checkbox" name="defaultAddress" value="true" ${address.defaultAddress == true? 'checked' : '' } />
                            <label class="mb-0"><h4 class="mb-0 text-sm">Set as default address?</h4></label>
                        </div>
                        <div class="row mt-3 mb-4 px-3">
                            <button type="submit" class="btn text-center mb-1 py-2">Submit</button>
                        </div>
                    </div>
                </div>
            </form>
        </div>
        <%@ include file="/views/required/storeFooter.jsp"%>
    </body>
</html>

