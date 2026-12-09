<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.entity.Securityquestion, model.entity.Customer" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8" />
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

        <%@ include file="/views/required/storeHeader.jsp"%>

        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css" />

        <title>Create Account</title>
    </head>
    <body>

        <% if(session.getAttribute("verify")==null){%>

        <form action="account?action=register" method="post">
            <div class="container-fluid px-1 px-md-2 px-lg-4 py-5 mx-auto">
                <div class="row d-flex justify-content-center">
                    <div class="col-xl-7 col-lg-8 col-md-9 col-sm-11">
                        <div class="card border-0 px-4 px-sm-5 py-3 w-100">

                            <h2 class="mb-0 px-2 text-center">Create Account</h2>
                            <p class="mb-4 px-2 text-sm text-center">Already have an account? <a href="account?action=login"><u>Login here. </u></a></p>

                            <% if (session.getAttribute("errorMessage") != null) { %>
                            <p style="color:#DD5C46" class="m-0 p-0 px-2 text-center"><%= session.getAttribute("errorMessage") %></p>
                            <% session.removeAttribute("errorMessage"); %>
                            <% } %>

                            <div class="row mt-3">
                                <div class="col-md-6 px-3">
                                    <label class="mb-0 px-3"><h4 class="mb-0 text-md">Full Name</h4></label>
                                    <input type="text" id="name" name="name" class="ml-2" value="${customer.name != null ? customer.name : '' }" required />
                                </div>
                                <div class="col-md-6">
                                    <label class="mb-3 px-3"><h4 class="mb-0 text-md">Gender</h4></label>
                                    <div class="d-flex align-items-center gap-3 mb-0 px-3">
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" id="female" name="gender" value="F"
                                                   ${customer.gender == null || customer.gender == 'F' ? 'checked' : ''} />
                                            <label class="form-check-label " for="female">Female</label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" id="male" name="gender" value="M"
                                                   ${customer.gender == 'M' ? 'checked' : ''} />
                                            <label class="form-check-label" for="male">Male</label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Username</h4></label>
                                <input type="text" id="username"  name="username" value="${customer.username != null ? customer.username : '' }" required />
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Birth Date</h4></label>
                                <input type="date" id="birthdate" name="birthdate" value="${customer.birthdate != null ? customer.birthdate : '' }" required />
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Email Address</h4></label>
                                <input type="email" id="email" name="email" value="${customer.email != null ? customer.email : '' }" required/>
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Contact Number</h4></label>
                                <input type="text" id="contactNumber" name="contactNumber" value="${customer.contactNumber != null ? customer.contactNumber : '' }" required/>
                            </div>
                            <div class="row">
                                <div class="col-md-6 px-3">
                                    <label class="mb-0 px-3"><h4 class="mb-0 text-md">Password</h4></label>
                                    <div class="password-container">
                                        <input type="password" id="password" name="password" value="${customer.password != null ? customer.password : '' }" required/>
                                        <span class="toggle-icon" id="toggleIcon" onclick="togglePassword(this)">
                                            <i class="fas fa-eye"></i>
                                        </span>  
                                    </div>
                                </div>
                                <div class="col-md-6 px-3">
                                    <label class="mb-0 px-3"><h4 class="mb-0 text-md">Confirm Password</h4></label>
                                    <div class="password-container">
                                        <input type="password" id="confirmPassword" name="confirmPassword" value="${confirmPassword != null ? confirmPassword : '' }" required/>
                                        <span class="toggle-icon" id="toggleIcon" onclick="togglePassword(this)">
                                            <i class="fas fa-eye"></i>
                                        </span> 
                                    </div>
                                </div>
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Security Question</h4></label>
                                <select name="securityQuestion" id="securityQuestion" class="form-xl form-select" required>
                                    <% 			
                                        Customer customer = (Customer) session.getAttribute("customer");
                                            List<Securityquestion> questions = (List<Securityquestion>) session.getAttribute("questions");
                                            for(Securityquestion q : questions){
                                    %>
                                    <option value="<%=q.getQuestionId() %>" 
                                            <%= customer !=null && customer.getQuestionId() !=null && customer.getQuestionId().getQuestionId() == q.getQuestionId()? "selected" : "" %> ><%=q.getQuestion()%></option> 
                                    <% 
                                            } 
                                    %>
                                </select>
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Security Answer</h4></label>
                                <input type="text"  id="securityAnswer" name="securityAnswer" value="${customer.securityAnswer}" required/>
                            </div>

                            <div class="d-flex justify-content-end gap-2 mb-2">
                                <button type="button" class="btn text-center mb-1 py-2" onClick="window.location.href = '<%= request.getContextPath() %>/account?action=login';">Cancel</button>
                                <button type="submit" class="btn text-center mb-1 py-2">Confirm</button>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </form>
        <% } else {%>
        <form action="account?action=verifyInformation" method="post">
            <div class="container-fluid px-1 px-md-2 px-lg-4 py-5 mx-auto">
                <div class="row d-flex justify-content-center">
                    <div class="col-xl-7 col-lg-8 col-md-9 col-sm-11">
                        <div class="card border-0 px-4 px-sm-5 py-3 w-100">

                            <h2 class="mb-0 px-2 text-center">Create Account</h2>
                            <p class="mb-4 px-2 text-sm text-center">Please verify your information before registration proceed. </p>

                            <% if (session.getAttribute("errorMessage") != null) { %>
                            <p style="color:#DD5C46" class="m-0 p-0 px-2 text-center"><%= session.getAttribute("errorMessage") %></p>
                            <% session.removeAttribute("errorMessage"); %>
                            <% } %>

                            <div class="row px-3">
                                <label class="mb-0 px-3"><h4 class="mb-0 text-md">Full Name</h4></label>
                                <input type="text" id="name" name="name" class="ml-2" value="${customer.name}" disabled />
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Username</h4></label>
                                <input type="text" id="username"  name="username" value="${customer.username}" disabled/>
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Gender</h4></label>
                                <input type="text" id="gender"  name="gender" value="${customer.gender == 'F' ? 'Female' : 'Male'}" disabled/>
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Birth Date</h4></label>
                                <input type="date" id="birthdate" name="birthdate" value="${customer.birthdate}" disabled/>
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Email Address</h4></label>
                                <input type="email" id="email" name="email" value="${customer.email}" disabled/>
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Contact Number</h4></label>
                                <input type="text" id="contactNumber" name="contactNumber" value="${customer.contactNumber}" disabled/>
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Security Question</h4></label>
                                <input type="text"  id="securityQuestion" name="securityQuestion" value="${customer.questionId.question}" disabled/>
                            </div>
                            <div class="row px-3">
                                <label class="mb-0"><h4 class="mb-0 text-md">Security Answer</h4></label>
                                <input type="text"  id="securityAnswer" name="securityAnswer" value="${customer.securityAnswer}" disabled/>
                            </div>

                            <div class="d-flex justify-content-end gap-2 mb-2">
                                <button type="button" class="btn text-center mb-1 py-2" onclick="document.getElementById('cancelForm').submit();">Cancel</button>
                                <button type="submit" class="btn text-center mb-1 py-2">Create Account</button>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </form>
        <% } %>
        <form id="cancelForm" action="<%= request.getContextPath() %>/account?action=register" method="post" style="display:none;"></form>

            <%@ include file="/views/required/storeFooter.jsp"%>
    </body>
</html>
