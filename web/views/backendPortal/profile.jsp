<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession, model.entity.User" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>User Profile</title>
        <%@ include file="/views/required/header.jsp" %>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4">
                    <h2 class="mb-4">User Profile</h2>

                    <div class="card">
                        <div class="card-header">
                            <h4>User Profile</h4>
                        </div>
                        <div class="card-body">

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

                            <form action="user?action=profile" method="post">
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">User ID</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" name="userId"
                                               value="<%= user.getUserId() %>" readonly required style="background-color: #e9ecef;">
                                    </div>
                                </div>

                                <!-- Username -->
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">Username</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" name="username"
                                               value="<%= user.getUsername() %>" readonly required style="background-color: #e9ecef;">
                                    </div>
                                </div>

                                <!-- Full Name -->
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">Full Name</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" name="name"
                                               value="<%= user.getName() %>" required>
                                    </div>
                                </div>

                                <!-- Position -->
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">Position</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" name="position"
                                               value="<%= user.getPosition() %>" readonly style="background-color: #e9ecef;">
                                    </div>
                                </div>

                                <!-- Password -->
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">Password</label>
                                    <div class="col-sm-10">
                                        <div class="password-container position-relative">
                                            <input type="password" class="form-control" id="password" name="password" 
                                                   value="<%= user.getPassword() %>" required>
                                            <span class="toggle-icon" id="toggleIcon" onclick="togglePassword(this)" 
                                                  style="position:absolute; top:50%; right:10px; transform:translateY(-50%); cursor:pointer;">
                                                <i class="fas fa-eye"></i>
                                            </span>
                                        </div>
                                    </div>
                                </div>                          

                                <!-- Confirm Password -->
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">Confirm Password</label>
                                    <div class="col-sm-10">
                                        <div class="password-container position-relative">
                                            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" 
                                                   value="<%= user.getPassword() %>" required>
                                            <span class="toggle-icon" id="toggleIconConfirm" onclick="togglePassword(this)" 
                                                  style="position:absolute; top:50%; right:10px; transform:translateY(-50%); cursor:pointer;">
                                                <i class="fas fa-eye"></i>
                                            </span>
                                        </div>
                                    </div>
                                </div>

                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">Security Question</label>
                                    <div class="col-sm-10">
                                        <select class="form-control" 
                                                <%= user.getResetPasswordId() == null ? "name='resetPasswordId' required" : "disabled" %>>
                                            <option value="" disabled style="background-color: #e9ecef;">Choose your security Question</option>
                                            <option value="1" <%= user.getResetPasswordId() != null && user.getResetPasswordId() == 1 ? "selected" : "" %>>What animals do you like?</option>
                                            <option value="2" <%= user.getResetPasswordId() != null && user.getResetPasswordId() == 2 ? "selected" : "" %>>What is your father's name?</option>
                                            <option value="3" <%= user.getResetPasswordId() != null && user.getResetPasswordId() == 3 ? "selected" : "" %>>What is your favorite hobby?</option>
                                        </select>

                                        <%-- Add hidden input if already selected, so servlet can still receive --%>
                                        <% if (user.getResetPasswordId() != null) { %>
                                            <input type="hidden" name="resetPasswordId" value="<%= user.getResetPasswordId() %>">
                                        <% } %>
                                    </div>
                                </div>


                                <!-- Security Answer -->
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">Answer</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" name="resetPasswordKeyword"
                                               value="<%= user.getResetPasswordKeyword() != null ? user.getResetPasswordKeyword() : "" %>"
                                               <%= user.getResetPasswordKeyword() == null ? "required" : "readonly" %>>
                                    </div>
                                </div>

                                <!-- Submit Button -->
                                <div class="row">
                                    <div class="col-12 text-end">
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fa fa-save me-2"></i> Update
                                        </button>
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
