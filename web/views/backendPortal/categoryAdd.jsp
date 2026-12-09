<%-- 
    Document   : categoryAdd
    Created on : 2025年4月4日, 下午10:10:17
    Author     : wailu
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="model.entity.Category,java.util.List"%>
<%
Category category = (Category) request.getAttribute("category");
List<Category> categories = (List<Category>) request.getAttribute("categories");
boolean isEdit = category != null;
String title = isEdit ? "Edit" : "Add New";
%>

<html>
    <head>
        <style>
        input[readonly] {
        background-color: #e9ecef !important;
        cursor: not-allowed;
         }
        </style>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title><%=title%> Category</title>
        <%@ include file="/views/required/header.jsp"%>
    </head>
    <body>


        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h2 class="mb-4"><%=title%> Category</h2>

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
                            <h4>Category Information</h4>
                        </div>
                        <div class="card-body">
                            <form action="category?action=<%=isEdit ? "update" : "new"%>" method="post">
                                <% if (isEdit) { %>
                                <input type="hidden" name="categoryId" value="<%=category.getCategoryId()%>" />
                                <% } %>
                                <div class="mb-3 row">
                                    <label for="orderId" class="col-sm-2 col-form-label">Category ID</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="categoryid" 
                                               value="<%=isEdit ? category.getCategoryId() : request.getAttribute("nextCategoryId")%>"
                                               readonly>
                                    </div>
                                </div>
                                <div class="mb-3 row align-items-center">
                                    <label for="categoryName" class="col-sm-2 col-form-label pe-0">Category Name</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="categoryName" name="categoryName" value="<%=isEdit ? category.getCategoryName() : ""%>" required/>
                                    </div>
                                </div>
                                <div class="mb-3 row align-items-center">
                                    <label for="category" class="col-sm-2 col-form-label pe-0">Category</label>
                                      <div class="col-sm-10">
                                    <select id="parentId" name="parentId" class="form-select" required>
                                        <option value="" disabled selected>--Select Main Category--</option>
                                        <% for (Category c : categories) {
                                         if (c.getParentId() == null) { %>
                                        <option value="<%=c.getCategoryId()%>"
                                            <%= (category != null && category.getParentId() != null && category.getParentId().getCategoryId().equals(c.getCategoryId())) ? "selected" : "" %>>
                                            <%=c.getCategoryName()%>
                                        </option>
                                        <% } } %>

                                    </select>
                                      </div>
                                </div>

                                <div class="mb-3 row align-items-center">
                                    <label for="categoryDescription" class="col-sm-2 col-form-label pe-0">Category Description</label>
                                    <div class="col-sm-10">
                                        <textarea class="form-control" id="categoryDescription" name="categoryDescription" rows="3"><%=isEdit ? category.getCategoryDescription() : ""%></textarea>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-12 text-end">
                                        <a href="category" class="btn btn-secondary me-2">
                                            <i class="fa fa-times me-2"></i>Back
                                        </a>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fa fa-save me-2"></i>Save Category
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
