<%-- 
    Document   : add & edit Product 
    Created on : 2025年4月4日, 下午10:10:17
    Author     : wailu
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List,model.entity.Product,model.entity.Category,java.util.Map"%>
<%
Product product = (Product) request.getAttribute("product");
boolean isEdit = product != null;
String title = isEdit ? "Edit" : "Add New";
// Get form data from session if available (only for new product)
Map<String, String> formData = isEdit ? null : (Map<String, String>) request.getAttribute("formData");
%>

<%
List<Product> products = (List<Product>) request.getAttribute("products");
List<Category> categories = (List<Category>) request.getAttribute("categories");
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
  
    <title><%=title%> Product</title>
    <%@ include file="/views/required/header.jsp"%>
</head>
<body>
    

 <div class="container-fluid">
    <div class="row">
        <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
            <h2 class="mb-4"><%=title%> Product</h2>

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
                    <h4>Product Information</h4>
                </div>
                <div class="card-body">
                    <form action="product?action=<%=isEdit ? "update" : "new"%>" method="post" enctype="multipart/form-data">
                        <% if (isEdit) { %>
                            <input type="hidden" name="productId" value="<%=product.getProductId()%>" />
                        <% } %>
                        <div class="mb-3 row">
                            <label for="orderId" class="col-sm-2 col-form-label">Product ID</label>
                            <div class="col-sm-10">
                                <input type="text" class="form-control" id="productId" 
                                       value="<%=isEdit ? product.getProductId() : request.getAttribute("nextProductId")%>"
                                       readonly>
                            </div>
                        </div>
                        <div class="mb-3 row align-items-center">
                            <label for="productName" class="col-sm-2 col-form-label pe-0">Product Name</label>
                            <div class="col-sm-10">
                                <input type="text" class="form-control" id="productName" name="productName" value="<%=formData != null ? formData.get("productName") : (isEdit ? product.getProductName() : "")%>" required/>
                            </div>
                        </div>
                        <div class="mb-3 row align-items-center">
                            <label for="productAuthor" class="col-sm-2 col-form-label pe-0">Product Author/Brand</label>
                            <div class="col-sm-10">
                                <input type="text" class="form-control" id="productAuthor" name="productAuthor" value="<%=formData != null ? formData.get("productAuthor") : (isEdit ? product.getProductAuthor() : "")%>" required/>
                            </div>
                        </div>                     
                        <div class="mb-3 row align-items-center">
                            <label for="productPrice" class="col-sm-2 col-form-label pe-0">Product Price</label>
                            <div class="col-sm-10">
                                <input type="text" class="form-control" id="productPrice" name="productPrice" value="<%=formData != null ? formData.get("productPrice") : (isEdit ? product.getProductPrice() : "")%>" required/>
                            </div>
                        </div>
                        
                        <div class="mb-3 row align-items-center">
                            <label for="productQuantity" class="col-sm-2 col-form-label pe-0">Product Quantity</label>
                            <div class="col-sm-10">
                                <input type="text" class="form-control" id="productQuantity" name="productQuantity" value="<%=formData != null ? formData.get("productQuantity") : (isEdit ? product.getProductQuantity() : "")%>" <%=isEdit ? "readonly" : "required"%>/>
                            </div>
                        </div>
                            
                        <%if(isEdit){%>
                       <div class="mb-3 row align-items-center">              
                            <label class="col-sm-2 col-form-label pe-0">Stock</label>
                            <div class="col-sm-10 d-flex align-items-center">
                                <div class="form-check me-3">
                                    <input class="form-check-input" type="radio" name="stockType" id="stockIn" value="in" checked>
                                    <label class="form-check-label" for="stockIn">Stock In</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="stockType" id="stockOut" value="out">
                                    <label class="form-check-label" for="stockOut">Stock Out</label>
                                </div>
                            </div>
                            <div class="col-sm-2"></div>
                            <div class="col-sm-10">
                                <input type="number" class="form-control" id="stockValue" name="stockValue" placeholder="Enter quantity" />
                            </div>
                        </div>
                        <%}%>
   
                        <div class="mb-3 row align-items-center">
                            <label for="productCategory" class="col-sm-2 col-form-label pe-0">Product Category</label>
                            <div class="col-sm-10">
                                <select id="productCategory" name="productCategory" class="form-select" required>
                                        <option value="">--Select Category--</option>
                                        <% for (Category c : categories) { %>
                                            <option value="<%=c.getCategoryId()%>" 
                                                <%=formData != null && formData.get("productCategory") != null && 
                                                    Integer.parseInt(formData.get("productCategory")) == c.getCategoryId() ? "selected" : 
                                                    (isEdit && product.getCategoryId() == c.getCategoryId() ? "selected" : "")%>>
                                                <%=c.getCategoryName()%>
                                            </option>
                                        <% } %>
                                    </select>
                            </div>
                         </div>
                        <div class="mb-3 row align-items-center">
     		 			<label for="productImage" class="col-sm-2 col-form-label pe-0">Product Image</label>
   				 			<div class="col-sm-10">
                                <% if (isEdit && product.getProductImage() != null && !product.getProductImage().isEmpty()) { %>
                                    <div class="mb-2">
                                        <img src="${pageContext.request.contextPath}<%=product.getProductImage()%>" 
                                             alt="<%=product.getProductName()%>" 
                                             style="max-width: 150px; max-height: 150px; border: 1px solid #ddd; border-radius: 4px; cursor: pointer;"
                                             class="product-thumbnail">
                                        <p class="text-muted small mt-1">(Click to enlarge)</p>
                                    </div>
                                <% } %>
                                <input type="file" name="image" id="productImage" class="form-control" accept="image/jpeg,image/png" <%=isEdit ? "":"required"%>>    
                                <small class="form-text text-muted"><%=isEdit ? "Leave empty to keep the current image" : "Supported formats: JPG, JPEG, PNG"%></small>
   						 	</div>
						</div>
						
                        <div class="mb-3 row align-items-center">
                            <label for="productDescription" class="col-sm-2 col-form-label pe-0">Product Description</label>
                            <div class="col-sm-10">
                                <textarea class="form-control" id="productDescription" name="productDescription" rows="3"><%=formData != null ? formData.get("productDescription") : (isEdit ? product.getProductDescription() : "")%></textarea>
                            </div>
                        </div>
                        
                        <div class="row">
                            <div class="col-12 text-end">
                                <a href="product" class="btn btn-secondary me-2">
                                    <i class="fa fa-times me-2"></i>Back
                                </a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="fa fa-save me-2"></i></i><%=title%> Product
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>
</div>
    
    <!-- Image Modal -->
    <div class="modal fade" id="imageModal" tabindex="-1" aria-labelledby="imageModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="imageModalLabel">Image Preview</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body text-center">
                    <img id="modalImage" src="" alt="Full size image" style="max-width: 100%; max-height: 80vh;">
                </div>
            </div>
        </div>
    </div>
</body>
</html>
