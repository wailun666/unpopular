<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reset Password</title>
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <% String step = (String) request.getAttribute("step"); %>
    <!-- Centering the Form -->
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-4">
                <div class="card">
                    <div class="card-body">
                        <h3 class="text-center mb-4">Reset Your Password</h3>

                        <% if (session.getAttribute("errorMessage") != null) { %>
                            <div class="alert alert-danger" role="alert">
                                <%= session.getAttribute("errorMessage") %>
                            </div>
                            <% 
                                // Remove the errorMessage after displaying it
                                session.removeAttribute("errorMessage");
                            %>
                        <% } %>
                        <form action="user?action=resetPassword" method="post">
                            <% if (step == null || step.equals("check")) { %>
                                <!-- Step 1: Enter Username -->
                                <input type="hidden" name="step" value="check">
                                
                                <div class="form-group">
                                    <label for="username">Username:</label>
                                    <input type="text" class="form-control" name="username" required>
                                </div>

                                <button type="submit" class="btn btn-primary btn-block">Confirm</button>

                            <% } else if ("verify".equals(step)) { 
                                String question = (String) request.getAttribute("securityQuestion"); 
                                String username = (String) request.getAttribute("username"); %>

                                <!-- Step 2: Verify Security Question -->
                                <input type="hidden" name="step" value="verify">
                                <input type="hidden" name="username" value="<%= username %>">

                                <div class="form-group">
                                    <label>Security Question:</label>
                                    <input type="text" class="form-control" name="securityQuestion" value="<%= question %>" readonly>
                                </div>

                                <div class="form-group">
                                    <label for="resetPasswordKeyword">Answer:</label>
                                    <input type="text" class="form-control" name="resetPasswordKeyword" required>
                                </div>

                                <button type="submit" class="btn btn-primary btn-block">Verify</button>

                            <% } else if ("reset".equals(step)) { 
                                String username = (String) request.getAttribute("username"); %>

                                <!-- Step 3: Enter New Password -->
                                <input type="hidden" name="step" value="reset">
                                <input type="hidden" name="username" value="<%= username %>">

                                <div class="form-group">
                                    <label for="newPassword">New Password:</label>
                                    <input type="password" class="form-control" name="newPassword" required>
                                </div>

                                <div class="form-group">
                                    <label for="confirmPassword">Confirm Password:</label>
                                    <input type="password" class="form-control" name="confirmPassword" required>
                                </div>

                                <button type="submit" class="btn btn-success btn-block">Reset Password</button>
                            <% } %>
                        </form>

                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
