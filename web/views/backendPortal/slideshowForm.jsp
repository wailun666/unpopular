<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.entity.Slideshow"%>
<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>

<!DOCTYPE html>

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
        <title><%= "edit".equals(request.getAttribute("optional")) ? "Edit Slideshow" : "Add Slideshow" %></title>
        <%@ include file="/views/required/header.jsp"%>
    </head>
    <body>
        <%
            String optional = (String) request.getAttribute("optional"); 
            Slideshow slideshow = (Slideshow) request.getAttribute("slideshow");
            boolean isEdit = "edit".equals(optional);
    
            HttpSession sess = request.getSession();
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");

            String title = sess.getAttribute("form_title") != null 
                ? (String) sess.getAttribute("form_title") 
                : (slideshow != null ? slideshow.getTitle() : "");

            String description = sess.getAttribute("form_description") != null 
                ? (String) sess.getAttribute("form_description") 
                : (slideshow != null && slideshow.getDescription() != null ? slideshow.getDescription() : "");

            String imageUrl = sess.getAttribute("form_image_url") != null 
                ? (String) sess.getAttribute("form_image_url") 
                : (slideshow != null ? slideshow.getImageUrl() : "");

            String linkUrl = sess.getAttribute("form_link_url") != null 
                ? (String) sess.getAttribute("form_link_url") 
                : (slideshow != null && slideshow.getLinkUrl() != null ? slideshow.getLinkUrl() : "");

            String startDate = sess.getAttribute("form_start_date") != null 
                ? (String) sess.getAttribute("form_start_date") 
                : (slideshow != null && slideshow.getStartDate() != null ? dateFormat.format(slideshow.getStartDate()) : "");

            String endDate = sess.getAttribute("form_end_date") != null 
                ? (String) sess.getAttribute("form_end_date") 
                : (slideshow != null && slideshow.getEndDate() != null ? dateFormat.format(slideshow.getEndDate()) : "");

            boolean status = sess.getAttribute("form_status") != null 
                ? "true".equals(sess.getAttribute("form_status")) 
                : (slideshow != null ? slideshow.getStatus() : true);
        %>

        
        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h2 class="mb-4"><%= isEdit ? "Edit" : "Add New" %> Slideshow</h2>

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

                    <div class="card mb-4 content-inner">
                        <div class="card-header">
                            <h4>Slideshow Information</h4>
                        </div>
                        <div class="card-body">
                            <form action="<%=request.getContextPath()%>/cms/slideshow?action=<%= isEdit ? "edit" : "add" %>" 
                                  method="post" id="slideshowForm" enctype="multipart/form-data">
                                <% if (isEdit) { %>
                                <input type="hidden" name="id" value="<%=slideshow.getId()%>">
                                <% } %>

                                <div class="mb-3 row align-items-center">
                                    <label for="id" class="col-sm-2 col-form-label pe-0">Slideshow ID</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="id" 
                                               value="<%= isEdit ? slideshow.getId() : request.getAttribute("nextSlideshowId")%>" 
                                               readonly>
                                    </div>
                                </div>

                                <!-- Title -->
                                <div class="mb-3 row align-items-center">
                                    <label for="title" class="col-sm-2 col-form-label pe-0">Title*</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="title" name="title" 
                                               value="<%=title%>" required>
                                    </div>
                                </div>
                                
                                <!-- Description -->
                                <div class="mb-3 row align-items-center">
                                    <label for="description" class="col-sm-2 col-form-label pe-0">Description</label>
                                    <div class="col-sm-10">
                                        <textarea class="form-control" id="description" name="description" rows="3"><%=description%></textarea>
                                        <div class="form-text">Brief description about this slideshow. Optional.</div>
                                    </div>
                                </div>

                                <!-- Image Upload -->
                                <div class="mb-3 row align-items-center">
                                    <label for="image" class="col-sm-2 col-form-label pe-0">Image*</label>
                                    <div class="col-sm-10">
                                        <% if (isEdit && imageUrl != null && !imageUrl.isEmpty()) { %>
                                        <div class="mb-2">
                                            <img src="${pageContext.request.contextPath}<%=imageUrl%>" 
                                                 alt="<%=title%>" 
                                                 style="max-width: 150px; max-height: 150px; border: 1px solid #ddd; border-radius: 4px; cursor: pointer;"
                                                 onclick="openImageModal(this.src)"
                                                 class="slideshow-thumbnail">
                                            <p class="text-muted small mt-1">(Click to enlarge)</p>
                                        </div>
                                        <% } %>
                                        <input type="file" class="form-control" id="image" name="image" accept="image/jpeg, image/png, image/jpg">
                                        <small class="form-text text-muted"><%=isEdit ? "Leave empty to keep the current image" : "Supported formats: JPG, JPEG, PNG"%></small>
                                    </div>
                                </div>

                                <!-- Link URL -->
                                <div class="mb-3 row align-items-center">
                                    <label for="linkUrl" class="col-sm-2 col-form-label pe-0">Link URL</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="linkUrl" name="link_url" 
                                               value="<%=linkUrl%>">
                                        <div class="form-text">URL where the slideshow clicks to. Optional.</div>
                                    </div>
                                </div>

                                <!-- Start Date -->
                                <div class="mb-3 row align-items-center">
                                    <label for="startDate" class="col-sm-2 col-form-label pe-0">Start Date</label>
                                    <div class="col-sm-10">
                                        <input type="date" class="form-control" id="startDate" name="start_date" 
                                               value="<%=startDate%>">
                                        <div class="form-text">When this slideshow should start appearing. Leave empty for no start constraint.</div>
                                    </div>
                                </div>

                                <!-- End Date -->
                                <div class="mb-3 row align-items-center">
                                    <label for="endDate" class="col-sm-2 col-form-label pe-0">End Date</label>
                                    <div class="col-sm-10">
                                        <input type="date" class="form-control" id="endDate" name="end_date" 
                                               value="<%=endDate%>">
                                        <div class="form-text">When this slideshow should stop appearing. Leave empty for no end constraint.</div>
                                    </div>
                                </div>

                                <!-- Status -->
                                <div class="mb-3 row align-items-center">
                                    <label for="status" class="col-sm-2 col-form-label pe-0">Status</label>
                                    <div class="col-sm-10">
                                        <select class="form-control" id="status" name="status">
                                            <option value="true" <%=status ? "selected" : ""%>>Active</option>
                                            <option value="false" <%=!status ? "selected" : ""%>>Inactive</option>
                                        </select>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-12 text-end">
                                        <a href="<%=request.getContextPath()%>/cms/slideshow?action=list" class="btn btn-secondary me-2">
                                            <i class="fa fa-times me-2"></i>Back
                                        </a>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fa fa-save me-2"></i><%= isEdit ? "Update" : "Add" %> Slideshow
                                        </button>
                                    </div>
                                </div>
                                
                                <!-- Hidden field to pass edit mode to JavaScript -->
                                <input type="hidden" id="editModeFlag" value="<%= isEdit ? "true" : "false" %>">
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

        <script>
            document.addEventListener('DOMContentLoaded', function() {
                const fileInput = document.getElementById('image');
                const editModeFlag = document.getElementById('editModeFlag').value === 'true';
                
                // Image preview for upload
                fileInput.addEventListener('change', function() {
                    if (this.files && this.files[0]) {
                        const file = this.files[0];
                        const reader = new FileReader();
                        
                        reader.onload = function(e) {
                            if (!previewImageExists()) {
                                // Create preview elements
                                const previewDiv = document.createElement('div');
                                previewDiv.className = 'mb-2 file-preview';
                                
                                const previewImg = document.createElement('img');
                                previewImg.src = e.target.result;
                                previewImg.alt = 'Preview';
                                previewImg.style = 'max-width: 150px; max-height: 150px; border: 1px solid #ddd; border-radius: 4px; cursor: pointer;';
                                previewImg.className = 'slideshow-thumbnail';
                                previewImg.onclick = function() { openImageModal(this.src); };
                                
                                const previewText = document.createElement('p');
                                previewText.className = 'text-muted small mt-1';
                                previewText.textContent = '(Preview - Click to enlarge)';
                                
                                previewDiv.appendChild(previewImg);
                                previewDiv.appendChild(previewText);
                                
                                // Insert before file input
                                fileInput.parentNode.insertBefore(previewDiv, fileInput);
                            } else {
                                // Update existing preview
                                document.querySelector('.file-preview img').src = e.target.result;
                            }
                        };
                        
                        reader.readAsDataURL(file);
                    } else {
                        // Remove preview if file is removed
                        const preview = document.querySelector('.file-preview');
                        if (preview) {
                            preview.remove();
                        }
                    }
                });
                
                // Function to check if preview already exists
                function previewImageExists() {
                    return !!document.querySelector('.file-preview');
                }
                
                // Validate dates
                document.getElementById('slideshowForm').addEventListener('submit', function(event) {
                    const startDate = document.getElementById('startDate').value;
                    const endDate = document.getElementById('endDate').value;
                    
                    if (startDate && endDate && new Date(startDate) > new Date(endDate)) {
                        alert('End date cannot be earlier than start date.');
                        event.preventDefault();
                        return false;
                    }
                    
                    // In new mode, make sure file is selected
                    if (!editModeFlag) {
                        if (!fileInput.files || !fileInput.files[0]) {
                            alert('Please upload an image.');
                            event.preventDefault();
                            return false;
                        }
                    }
                    
                    return true;
                });
            });
            
            // Image modal functionality
            function openImageModal(imageSrc) {
                const modalImage = document.getElementById('modalImage');
                modalImage.src = imageSrc;
                const imageModal = new bootstrap.Modal(document.getElementById('imageModal'));
                imageModal.show();
            }
        </script>
    </body>
</html> 