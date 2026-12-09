<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession, model.entity.User" %>
<%
    User user1 = (User) request.getAttribute("staff"); // for manager and staff to update so update nabian yao set staff

    boolean isEdit = (user1 != null); // editing if user exists
    String title = isEdit ? "Edit" : "Register"; // dynamic title
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title><%= title %> User</title>
        <%@ include file="/views/required/header.jsp"%>
    </head>
    <body>

        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4">
                    <h2 class="mb-4"><%= title %></h2>

                    <div class="card">
                        <div class="card-header">
                            <h4><%= title %> Staff</h4>
                        </div>

                        <div class="card-body">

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



                            <%-- User Registration & Edit Form --%>
                            <form action="user?action=<%= isEdit ? "update" : "register" %>" method="post">

                                <% if (isEdit) { %>
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">User ID</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" name="userId" value="<%= user1.getUserId() %>" readonly style="background-color: #f0f0f0;">
                                    </div>
                                </div>
                                <% } else { %>
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">User ID</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" name="userId" value="<%= request.getAttribute("latestUserId") %>" readonly style="background-color: #f0f0f0;">
                                    </div>
                                </div>
                                <% } %>

                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">Username</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" name="username" 
                                               value="<%= isEdit ? user1.getUsername() : "" %>" required <%= isEdit ? "disabled" : "" %>>
                                    </div>
                                </div>

                                <!-- Full Name -->
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">Full Name</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" name="name" 
                                               value="<%= isEdit ? user1.getName() : "" %>" required <%= isEdit ? "disabled" : "" %>>
                                    </div>
                                </div>

                                <!-- Position -->
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">Position</label>
                                    <div class="col-sm-10">
                                        <select name="position" class="form-control" required <%= user1 != null && ((isEdit && user1.getTrash()) || user1.getRole() == 'M') ? "disabled" : "" %>>
                                            <option value="" disabled <%= isEdit ? "" : "selected" %>>Choose your position</option>
                                            <option value="Manager" <%= isEdit && "Manager".equals(user1.getPosition()) ? "selected" : "disabled" %>>Manager</option>
                                            <option value="Digital Marketing Analyst" <%= isEdit && "Digital Marketing Analyst".equals(user1.getPosition()) ? "selected" : "" %>>Digital Marketing Analyst</option>
                                            <option value="IT Support Specialist" <%= isEdit && "IT Support Specialist".equals(user1.getPosition()) ? "selected" : "" %>>IT Support Specialist</option>
                                            <option value="Systems Administrator" <%= isEdit && "Systems Administrator".equals(user1.getPosition()) ? "selected" : "" %>>Systems Administrator</option>
                                            <option value="Recruitment Specialist" <%= isEdit && "Recruitment Specialist".equals(user1.getPosition()) ? "selected" : "" %>>Recruitment Specialist</option>
                                            <option value="Supply Chain Coordinator" <%= isEdit && "Supply Chain Coordinator".equals(user1.getPosition()) ? "selected" : "" %>>Supply Chain Coordinator</option>
                                            <option value="Customer Support Representative" <%= isEdit && "Customer Support Representative".equals(user1.getPosition()) ? "selected" : "" %>>Customer Support Representative</option>
                                            <option value="Accountant" <%= isEdit && "Accountant".equals(user1.getPosition()) ? "selected" : "" %>>Accountant</option>
                                            <option value="Financial Analyst" <%= isEdit && "Financial Analyst".equals(user1.getPosition()) ? "selected" : "" %>>Financial Analyst</option>
                                        </select>
                                    </div>
                                </div>

                                <% if (isEdit && user1.getRole() != 'M') { %>
                                <div class="mb-3 row align-items-center">
                                    <label class="col-sm-2 col-form-label">Status</label>
                                    <div class="col-sm-10">
                                        <select name="status" class="form-control" required>
                                            <option value="false" <%= isEdit && user1.getTrash()? "" : "selected" %>>Active</option>
                                            <option value="true" <%= isEdit && user1.getTrash()? "selected" : "" %>>Deactivated</option>
                                        </select>
                                    </div>
                                </div>
                                <% } %>

                                <% if (!isEdit) { %>
                                <div class="mb-3 row">
                                    <div class="col-sm-2"></div> <!-- Empty column for alignment -->
                                    <div class="col-sm-10">
                                        <p class="text-muted">Password will be defaulted as username.</p>
                                    </div>
                                </div>
                                <% } %>

                                <!-- Submit Button -->
                                <div class="row">
                                    <div class="col-12 text-end">
                                        <a href="${pageContext.request.contextPath}/cms/user?action=retrieve" class="btn btn-secondary me-2">
                                            <i class="fa fa-times me-2"></i>Back
                                        </a>
                                            <% if (!isEdit || user1.getRole() != 'M') { %>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fa fa-save me-2"></i> <%= title %> User
                                        </button>
                                        <% }%>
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
