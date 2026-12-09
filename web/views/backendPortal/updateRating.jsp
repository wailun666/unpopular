<%@ page language="java" contentType="text/html" pageEncoding="UTF-8" %>
    <%@ page import="model.entity.Rating, model.entity.User" %>

        <% Rating rating=(Rating) request.getAttribute("rating"); boolean isEdit=rating.getStatus(); String
            title=(isEdit ? "Edit" : "Reply" ); %>

            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1">
                <title>
                    <%= title %> Rating
                </title>
                <%@ include file="/views/required/header.jsp" %>
            </head>

            <body>

                <div class="container-fluid">
                    <div class="row">
                        <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4">
                            <h2 class="mb-4">
                                <%= title %>
                            </h2>

                            <div class="card mb-4">
                                <div class="card-header">
                                    <h4>Rating Information</h4>
                                </div>
                                <div class="card-body">

                                    <div class="mb-3 row align-items-center">
                                        <div class="col-sm-6">
                                            <label class="form-label">Rating ID</label>
                                            <input type="text" class="form-control" style="background-color: #f8f9fa;" value="<%= rating.getRatingId() %>"
                                                readonly>
                                        </div>

                                        <div class="col-sm-6">
                                            <label class="form-label">Customer Name</label>
                                            <input type="text" class="form-control" readonly style="background-color: #f8f9fa;"
                                                value="<%= rating.getOrderDetailsId().getOrderId().getCustomerId().getUsername() %>">
                                        </div>
                                    </div>

                                    <!-- Product Name -->
                                    <div class="mb-3 row align-items-center">
                                        <label class="col-sm-2 col-form-label">Product Name</label>
                                        <div class="col-sm-10" readonly>
                                            <input type="text" class="form-control "  readonly style="background-color: #f8f9fa;"
                                                value="<%= rating.getOrderDetailsId().getProductId().getProductName() %>">
                                        </div>
                                    </div>

                                    <!-- Rating Stars -->
                                    <div class="mb-3 row align-items-center">
                                        <label class="col-sm-2 col-form-label">Rating</label>
                                        <div class="col-sm-10">
                                            <% int stars=rating.getRating(); %>
                                                <div class="form-control bg-light" readonly>
                                                    <% for (int i=1; i <=5; i++) { %>
                                                        <span style="color: <%= (i <= stars ? " gold" : "lightgray" )
                                                            %>;">&#9733;</span>
                                                        <% } %>
                                                </div>
                                        </div>
                                    </div>

                                    <!-- Comment -->
                                    <div class="mb-3 row align-items-center">
                                        <label class="col-sm-2 col-form-label">Comment</label>
                                        <div class="col-sm-10">
                                            <textarea class="form-control" style="background-color: #f8f9fa;"
                                                readonly><%= rating.getComment() %></textarea>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="card mb-4">
                                <div class="card-header">
                                    <h4>
                                        <%= title %> Rating
                                    </h4>
                                </div>
                                <% if (session.getAttribute("errorMessage") !=null) { %>
                                    <div class="alert alert-danger" role="alert" id="errorAlert">
                                        <%= session.getAttribute("errorMessage") %>
                                    </div>
                                    <% session.removeAttribute("errorMessage"); } %>
                                        <div class="card-body">
                                            <!-- Reply Form -->
                                            <form action="rating?action=saveReply" method="post">
                                                <!-- Hidden Fields -->
                                                <input type="hidden" name="ratingId"
                                                    value="<%= rating.getRatingId() %>">
                                                <input type="hidden" name="userId" value="<%= user.getUserId() %>">

                                                <!-- which staff editing -->
                                                <div class="mb-3 row align-items-center">
                                                    <label class="col-sm-2 col-form-label">Staff <%= title %> By</label>
                                                    <div class="col-sm-10">
                                                        <input type="text" class="form-control" readonly value="<%= isEdit && rating.getRepliedBy() != null 
                                                        ? rating.getRepliedBy().getUsername() 
                                                        : user.getUsername() %>">
                                                    </div>
                                                </div>
                                                <!-- Reply -->
                                                <div class="mb-3 row align-items-center">
                                                    <label class="col-sm-2 col-form-label">Reply</label>
                                                    <div class="col-sm-10">
                                                        <textarea class="form-control" name="reply"
                                                            required><%= isEdit ? rating.getReply() : "" %></textarea>
                                                    </div>
                                                </div>

                                                <!-- Submit Button -->
                                                <div class="row">
                                                    <div class="col-12 text-end">
                                                        <a href="${pageContext.request.contextPath}/cms/rating?action=retrieve"
                                                            class="btn btn-secondary me-2">
                                                            <i class="fa fa-times me-2"></i>Back
                                                        </a>
                                                        <button type="submit" class="btn btn-primary">
                                                            <i class="fa fa-save me-2"></i>
                                                            <%= title %>
                                                        </button>
                                                    </div>
                                                </div>
                                            </form>
                                        </div>
                            </div>
                        </main>
                    </div>
                </div>
                <script>
                    const successAlert = document.getElementById('successAlert');
                    const errorAlert = document.getElementById('errorAlert');

                    if (successAlert) {
                        setTimeout(function () {
                            successAlert.classList.remove('show');
                            setTimeout(function () {
                                successAlert.remove();
                            }, 150);
                        }, 3000);
                    }

                    if (errorAlert) {
                        setTimeout(function () {
                            errorAlert.classList.remove('show');
                            setTimeout(function () {
                                errorAlert.remove();
                            }, 150);
                        }, 3000);
                    }
                </script>
            </body>

            </html>