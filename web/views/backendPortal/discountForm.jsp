<%@ page language="java" contentType="text/html"
         pageEncoding="UTF-8"%>
<%@ page import="model.entity.Discounts"%>
<%@ page import="java.text.SimpleDateFormat"%>

<!DOCTYPE html>

<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Promotion Form</title>
        <%@ include file="/views/required/header.jsp"%>
    </head>
    <body>
        <%
            String optional = (String) request.getAttribute("optional");
            Discounts discount = (Discounts)    request.getAttribute("discount");
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
            boolean isEdit = "edit".equals(optional);
            String formTitle = isEdit ? "Edit Promotion" : "Add New Promotion";
            
            HttpSession sess = request.getSession();
            String formCode = (String) sess.getAttribute("form_code");
            String formDiscountType = (String) sess.getAttribute("form_discountType");
            String formValue = (String) sess.getAttribute("form_value");
            String formMinSpend = (String) sess.getAttribute("form_minSpend");
            String formDescription = (String) sess.getAttribute("form_description");
            String formStartDate = (String) sess.getAttribute("form_startDate");
            String formEndDate = (String) sess.getAttribute("form_endDate");
            String formIsActive = (String) sess.getAttribute("form_isActive");
            
            String code = formCode != null ? formCode : (isEdit && discount != null ? discount.getCode() : "");
            String discountType = formDiscountType != null ? formDiscountType : (isEdit && discount != null ? discount.getDiscountType() : "");
            String value = formValue != null ? formValue : (isEdit && discount != null ? String.valueOf(discount.getValue()) : "");
            String minSpend = formMinSpend != null ? formMinSpend : (isEdit && discount != null && discount.getMinSpend() != null ? String.valueOf(discount.getMinSpend()) : "0");
            String description = formDescription != null ? formDescription : (isEdit && discount != null && discount.getDescription() != null ? discount.getDescription() : "");
            String startDate = formStartDate != null ? formStartDate : (isEdit && discount != null ? dateFormat.format(discount.getStartDate()) : "");
            String endDate = formEndDate != null ? formEndDate : (isEdit && discount != null ? dateFormat.format(discount.getEndDate()) : "");
            String isActiveValue = formIsActive != null ? formIsActive : (isEdit && discount != null ? String.valueOf(discount.getIsActive()) : "true");
        %>
        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <h2 class="mb-3"><%=formTitle%></h2>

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

                    <div class="card">
                        <div class="card-header">
                            <h3 class="mb-0">Promotion Information</h3>
                        </div>
                        <div class="card-body">
                            <form action="<%= request.getContextPath()%>/cms/discount" method="post" id="discountForm">
                                <input type="hidden" name="action" value="<%= isEdit ? "edit" : "add" %>">
                                <% if (isEdit && discount != null) { %>
                                <input type="hidden" name="discountId" value="<%= discount.getDiscountId() %>">
                                <% } %>

                                <!-- Basic Info Section -->
                                <div class="card-body">
                                    <div class="row mb-6">
                                        <!-- Discount Code -->
                                        <div class="col-md-6">
                                            <label for="code" class="form-label">Promotion Code*</label>
                                            <input type="text" class="form-control" id="code" name="code" 
                                                   value="<%= code %>" required>
                                            <div class="form-text" style="font-size: 12px;">Enter a unique code for this discount</div>
                                        </div>

                                        <!-- Discount Type -->
                                        <div class="col-md-6">
                                            <label for="discountType" class="form-label">Promotion Type*</label>
                                            <select class="form-select" id="discountType" name="discountType" required>
                                                <option value="" <%= "".equals(discountType) ? "selected" : "" %> disabled hidden>Select Type</option>
                                                <option value="fixed" <%= "fixed".equals(discountType) ? "selected" : "" %>>Fixed Amount</option>
                                                <option value="percentage" <%= "percentage".equals(discountType) ? "selected" : "" %>>Percentage</option>
                                                <option value="birthday" <%= "birthday".equals(discountType) ? "selected" : "" %>>Birthday</option>
                                            </select>
                                        </div>
                                    </div>

                                    <!-- Value & Minimum Spend -->
                                    <div class="row mb-6">
                                        <div class="col-md-6">
                                            <label for="value" class="form-label">Value*</label>
                                            <div class="input-group">
                                                <span class="input-group-text" id="valuePrefix">RM</span>
                                                <input type="number" class="form-control" id="value" name="value" step="0.01" min="0.01" 
                                                       value="<%= value %>" required>
                                                <span class="input-group-text" id="valueSuffix" style="display:none;">%</span>
                                            </div>
                                            <div class="form-text" style="font-size: 12px;" id="valueHelp">Value must be greater than 0</div>
                                        </div>

                                        <div class="col-md-6">
                                            <label for="minSpend" class="form-label">Minimum Spend (RM)</label>
                                            <input type="number" class="form-control" id="minSpend" name="minSpend" step="0.01" min="0" 
                                                   value="<%= minSpend %>">
                                            <div class="form-text" style="font-size: 12px;">Minimum amount required</div>
                                        </div>
                                    </div>
                                            
                                                                    <!-- Dates Section -->
                                <div class="row mb-6">
                                    <div class="col-md-6">
                                        <label for="startDate" class="form-label">Start Date*</label>
                                        <input type="date" class="form-control" id="startDate" name="startDate" 
                                               value="<%= startDate %>" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="endDate" class="form-label">End Date*</label>
                                        <input type="date" class="form-control" id="endDate" name="endDate" 
                                               value="<%= endDate %>" required>
                                        <div class="form-text" style="font-size: 12px;">End date must be in the future</div>
                                    </div>
                                </div>

                                <!-- Description & Status -->
                                <div class="row mb-6">
                                    <div class="col-md-6">
                                        <label for="description" class="form-label">Description</label>
                                        <textarea class="form-control" id="description" name="description" rows="3"><%= description %></textarea>
                                    </div>

                                    <div class="col-md-6">
                                        <label for="isActive" class="form-label">Status</label>
                                        <select class="form-select" id="isActive" name="isActive">
                                            <option value="true" <%= "true".equals(isActiveValue) ? "selected" : "" %>>Active</option>
                                            <option value="false" <%= "false".equals(isActiveValue) ? "selected" : "" %>>Inactive</option>
                                        </select>
                                    </div>

                                </div>
                                </div>



                                <div class="row">
                                    <div class="col-12 text-end">
                                        <a href="<%=request.getContextPath()%>/cms/discount?action=list" class="btn btn-secondary me-2">
                                            <i class="fa fa-times me-2"></i>Back
                                        </a>
                                        <button type="submit" class="btn btn-primary">
                                            Save Discount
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
            $(document).ready(function () {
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

                function updateValueDisplay() {
                    var discountType = $("#discountType").val();
                    if (discountType === "percentage") {
                        $("#valuePrefix").hide();
                        $("#valueSuffix").show();
                    } else {
                        $("#valuePrefix").show();
                        $("#valueSuffix").hide();
                    }
                }

                updateValueDisplay();
                $("#discountType").change(updateValueDisplay);
            });
        </script>
    </body>
</html> 