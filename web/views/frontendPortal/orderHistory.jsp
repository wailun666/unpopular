<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@page import="java.util.List, java.util.Map, model.entity.Orders, model.entity.OrderDetails, model.entity.Product, java.math.BigDecimal, model.entity.Rating" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8" />
         <meta name="viewport" content="width=device-width, initial-scale=1.0">
         <title>Order History</title>
         <%@ include file="/views/required/storeHeader.jsp"%>
         <%@include file="/views/frontendPortal/sidebar.html" %>
         <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/orderHistory.css">
         <style>
         </style>

    </head>
    <body>
        <div class="main-content">
            <div class="py-2 row d-flex justify-content-center">
                    <div class="card border-0 px-4 px-sm-5 py-3 mb-4">
                    <h2 class="mb-0 px-2 text-center">Order History</h2>
                    
                    <% if (session.getAttribute("errorMessage") != null) { %>
                    <div class="alert-message alert-error" id="errorAlert">
                        <i class="fa fa-exclamation-circle me-2"></i><%= session.getAttribute("errorMessage") %>
                    </div>
                    <% session.removeAttribute("errorMessage"); %>
                    <% } %>

                    <% if (session.getAttribute("successMessage") != null) { %>
                    <div class="alert-message alert-success" id="successAlert">
                        <i class="fa fa-check-circle me-2"></i><%= session.getAttribute("successMessage") %>
                    </div>
                    <% session.removeAttribute("successMessage"); %>
                    <% } %>

                    <% 
                        List<Orders> orderList = (List<Orders>) request.getAttribute("orderList");
                        Map<Integer, List<OrderDetails>> orderDetailsMap = (Map<Integer, List<OrderDetails>>) request.getAttribute("orderDetailsMap");
                        
                        if(orderList == null || orderList.isEmpty()) {
                    %>
                    
                    <div class="no-orders mt-4 mb-4">
                        <i class="fa fa-shopping-cart fa-3x mb-3"></i>
                        <p>You don't have any orders yet.</p>
                        <a href="/unpopular/views/frontendPortal/homePage.html" class="btn btn-details mt-3">Start Shopping</a>
                    </div>
                    
                    <% } else { %>
                    
                    <div class="mt-4 mb-4">
                        <% for (Orders order : orderList) { %>
                        <div class="order-card">
                            <div class="order-header">
                                <div class="row align-items-center">
                                    <div class="col-8">
                                        <div class="d-flex align-items-center">
                                            <h5 class="mb-0 me-3">Order #<%= order.getOrderId() %></h5>
                                            <% if (order.getDiscountCode() != null && !order.getDiscountCode().isEmpty()) { %>
                                            <span class="badge bg-info">
                                                <i class="fa fa-tag me-1"></i><%= order.getDiscountCode() %>
                                            </span>
                                            <% } %>
                                            <% 
                                               String statusClass = "";
                                               if ("Delivered".equals(order.getStatus())) {
                                                   statusClass = "bg-success";
                                               } else if ("Cancelled".equals(order.getStatus())) {
                                                   statusClass = "bg-danger";
                                               } else {
                                                   statusClass = "bg-warning text-dark";
                                               }
                                            %>
                                            <span class="badge <%= statusClass %> ms-2">
                                                <i class="" style="font-size: 8px;"></i><%= order.getStatus() %>
                                            </span>
                                        </div>
                                    </div>
                                    <div class="col-4 text-end">
                                        <span class="order-date"><i class="fa fa-calendar-o me-2"></i><%= order.getCreatedAt() %></span>
                                        <form method="post" action="${pageContext.request.contextPath}/profile" style="display:inline; margin-left: 10px;" target="_blank">
                                            <input type="hidden" name="action" value="printInvoice">
                                            <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                                            <button type="submit" class="btn btn-sm btn-outline-secondary">
                                                <i class="fa fa-file-text-o me-1"></i> Invoice
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="row mb-3 px-3 pt-3">
                                <div class="col-md-6">
                                    <div class="address-box p-3">
                                        <h6 class="mb-2 fw-bold">Shipping Address</h6>
                                        <p class="mb-0">
                                            <%= order.getAddressPart()%><br>
                                            <%= order.getPostcode() %> <%= order.getCity() %>, <%= order.getState() %> 
                                        </p>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="payment-box p-3">
                                        <h6 class="mb-2 fw-bold">Payment Method</h6>
                                        <p class="mb-0"><%= order.getPaymentMethod() %></p>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="order-body">
                                <div class="row mb-3">
                                    <div class="col-md-12">
                                        <div class="order-summary-box p-3">
                                            <div class="d-flex justify-content-between align-items-center">
                                                <div>
                                                    <span class="text-muted">Total Amount:</span>
                                                    <span class="fw-bold fs-5 ms-2 text-primary">RM<%= order.getTotalAmount() %></span>
                                                </div>
                                                <div class="d-flex">
                                                    <div class="text-end me-4">
                                                        <div class="small text-muted">Subtotal</div>
                                                        <div>RM<%= order.getTotalAmount().subtract(order.getShippingFee()) %></div>
                                                    </div>
                                                    <div class="text-end me-4">
                                                        <div class="small text-muted">Shipping</div>
                                                        <div>RM<%= order.getShippingFee() %></div>
                                                    </div>
                                                    <% if (order.getDiscountCode() != null && !order.getDiscountCode().isEmpty()) { %>
                                                    <div class="text-end">
                                                        <div class="small text-muted">Discount</div>
                                                        <div class="text-danger">-RM<%= order.getDiscountAmount() != null ? order.getDiscountAmount() : "0.00" %></div>
                                                    </div>
                                                    <% } %>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <a class="collapse-toggle" href="javascript:void(0)" onclick="toggleOrderItems('<%= order.getOrderId() %>')" role="button">
                                    <h6 class="mb-0">Order Items</h6>
                                    <i class="fa fa-chevron-down ms-2" id="icon-<%= order.getOrderId() %>"></i>
                                </a>
                                
                                <div class="collapse-content" id="orderItems<%= order.getOrderId() %>" style="display: none;">
                                    <div class="order-items">
                                        <% 
                                            List<OrderDetails> orderDetailsList = orderDetailsMap.get(order.getOrderId());
                                            if (orderDetailsList != null) {
                                                for (OrderDetails orderDetail : orderDetailsList) {
                                                    Product product = orderDetail.getProductId();
                                        %>
                                        <div class="order-item">
                                            <img src="${pageContext.request.contextPath}<%= product.getProductImage() %>" alt="<%= product.getProductName() %>" class="item-image">
                                            <div class="item-details">
                                                <div class="item-title"><%= product.getProductName() %></div>
                                                <div class="row">
                                                    <div class="col-6">
                                                        <small>Qty: <%= orderDetail.getQuantity() %></small>
                                                    </div>
                                                    <div class="col-6 text-end">
                                                        <span>RM<%= orderDetail.getSubtotal() %></span>
                                                    </div>
                                                </div>
                                                <% 
                                                // Only show rating options for delivered orders
                                                boolean isDelivered = "Delivered".equals(order.getStatus());
                                                
                                                if (isDelivered && orderDetail.getIsRated() == false) { 
                                                %>
                                                <div class="rating-form mt-2">
                                                    <form action="${pageContext.request.contextPath}/rateOrder?action=submit" method="post" class="rating-product-form">
                                                        <input type="hidden" name="action" value="submitRating">
                                                        <input type="hidden" name="orderDetail" value="orderDetail">
                                                        <input type="hidden" name="orderDetailId" value="<%= orderDetail.getOrderDetailsId() %>">
                                                        <input type="hidden" name="productId" value="<%= product.getProductId() %>">
                                                        
                                                        <div class="mb-2">
                                                            <label class="form-label fw-bold mb-1">Rate this product:</label>
                                                            <div class="rating">
                                                                <input type="radio" id="star5-<%= orderDetail.getOrderDetailsId() %>" name="rating" value="5" />
                                                                <label for="star5-<%= orderDetail.getOrderDetailsId() %>"></label>
                                                                <input type="radio" id="star4-<%= orderDetail.getOrderDetailsId() %>" name="rating" value="4" />
                                                                <label for="star4-<%= orderDetail.getOrderDetailsId() %>"></label>
                                                                <input type="radio" id="star3-<%= orderDetail.getOrderDetailsId() %>" name="rating" value="3" />
                                                                <label for="star3-<%= orderDetail.getOrderDetailsId() %>"></label>
                                                                <input type="radio" id="star2-<%= orderDetail.getOrderDetailsId() %>" name="rating" value="2" />
                                                                <label for="star2-<%= orderDetail.getOrderDetailsId() %>"></label>
                                                                <input type="radio" id="star1-<%= orderDetail.getOrderDetailsId() %>" name="rating" value="1" />
                                                                <label for="star1-<%= orderDetail.getOrderDetailsId() %>"></label>
                                                            </div>
                                                        </div>
                                                        
                                                        <div class="mb-2">
                                                            <textarea class="form-control form-control-sm" name="comment" rows="2" placeholder="Write a comment" required></textarea>
                                                        </div>
                                                        
                                                        <div class="d-flex justify-content-end">
                                                            <button type="button" class="btn btn-sm btn-cancel me-2">Cancel</button>
                                                            <button type="submit" class="btn btn-sm btn-submit">Submit</button>
                                                        </div>
                                                    </form>
                                                </div>
                                                <% } else if (isDelivered && orderDetail.getIsRated() == true) { 
                                                    // Get rating information from ratingsMap
                                                    Map<Integer, Map<String, Object>> ratingsMap = (Map<Integer, Map<String, Object>>)request.getAttribute("ratingsMap");
                                                    Map<String, Object> ratingInfo = null;
                                                    if (ratingsMap != null) {
                                                        ratingInfo = ratingsMap.get(orderDetail.getOrderDetailsId());
                                                    }
                                                    int starRating = 0;
                                                    String comment = "";
                                                    if (ratingInfo != null) {
                                                        starRating = ratingInfo.get("rating") != null ? Integer.parseInt(ratingInfo.get("rating").toString()) : 0;
                                                        comment = ratingInfo.get("comment") != null ? ratingInfo.get("comment").toString() : "";
                                                    }
                                                %>
                                                <div class="rating-display mt-2">
                                                    <div class="d-flex justify-content-between align-items-start mb-2">
                                                        <div>
                                                            <div class="fw-bold mb-1">Rating:</div>
                                                            <div class="rating-stars">
                                                                <% for (int i = 1; i <= 5; i++) { %>
                                                                    <i class="fa fa-star<%= (starRating >= i) ? "" : "-o" %>" aria-hidden="true"></i>
                                                                <% } %>
                                                            </div>
                                                        </div>
                                                        <button class="btn btn-sm btn-outline-primary edit-rating-btn" 
                                                                data-order-detail-id="<%= orderDetail.getOrderDetailsId() %>"
                                                                data-product-id="<%= product.getProductId() %>"
                                                                data-rating="<%= starRating %>"
                                                                data-comment="<%= comment %>">
                                                            <i class="fa fa-pencil"></i> Edit
                                                        </button>
                                                    </div>
                                                    
                                                    <div class="comment-section">
                                                        <div class="fw-bold mb-1">Comment:</div>
                                                        <% if (comment != null && !comment.isEmpty()) { %>
                                                        <div class="comment-box p-2 mb-2" id="comment-display-<%= orderDetail.getOrderDetailsId() %>">
                                                            <p class="mb-0 small"><%= comment %></p>
                                                        </div>
                                                        <% } else { %>
                                                        <div class="comment-box p-2 mb-2" id="comment-display-<%= orderDetail.getOrderDetailsId() %>">
                                                            <p class="mb-0 small text-muted fst-italic">Your comment was deleted by staff due to inappropriate language. If you wish to comment again, please click the edit button. Your rating will remain unchanged.</p>
                                                        </div>
                                                        <% } %>
                                                        
                                                        <!-- Edit form is hidden initially -->
                                                        <div class="edit-comment-form mt-2" style="display: none;" id="edit-form-<%= orderDetail.getOrderDetailsId() %>">
                                                            <form action="${pageContext.request.contextPath}/rateOrder" method="post" class="edit-rating-product-form">
                                                                <input type="hidden" name="action" value="update">
                                                                <input type="hidden" name="orderDetailsId" value="<%= orderDetail.getOrderDetailsId() %>">
                                                                <input type="hidden" name="productId" value="<%= product.getProductId() %>">
                                                                <input type="hidden" name="rating" value="<%= starRating %>">
                                                                
                                                                <div class="mb-2">
                                                                    <textarea class="form-control form-control-sm" name="comment" rows="2" placeholder="Write a comment (optional)"><%= comment %></textarea>
                                                                </div>
                                                                
                                                                <div class="d-flex justify-content-end">
                                                                    <button type="submit" class="btn btn-sm btn-submit">Update</button>
                                                                </div>
                                                            </form>
                                                        </div>
                                                    </div>
                                                </div>
                                                <% } else if (!isDelivered) { %>
                                                <!-- For non-delivered orders, just display a message -->
                                                <div class="mt-2">
                                                    <p class="small text-muted fst-italic">
                                                        <% if ("Cancelled".equals(order.getStatus())) { %>
                                                            Order cancelled - rating unavailable
                                                        <% } else { %>
                                                            Rating will be available once order is delivered
                                                        <% } %>
                                                    </p>
                                                </div>
                                                <% } %>
                                            </div>
                                        </div>
                                        <% 
                                                }
                                            }
                                        %>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="order-footer">
                                <div class="row">
                                    <div class="col-12">
                                        <% if (order.getRemark() != null && !order.getRemark().isEmpty()) { %>
                                        <div class="order-remarks">
                                            <h6 class="mb-1 fw-bold">Order Remarks:</h6>
                                            <p class="mb-0 text-muted fst-italic"><%= order.getRemark() %></p>
                                        </div>
                                        <% } %>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <% } %>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>
 <%@ include file="/views/required/storeFooter.jsp"%>
        
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                // Auto-dismiss alerts after 5 seconds
                const alerts = document.querySelectorAll('.alert-message');
                if (alerts.length > 0) {
                    alerts.forEach(alert => {
                        setTimeout(function() {
                            alert.classList.add('alert-fade-out');
                            setTimeout(function() {
                                alert.style.display = 'none';
                            }, 1000); // Wait for fade out animation to complete
                        }, 5000); // 5 seconds
                    });
                }
                
                const menuItems = document.querySelectorAll('#profile-sidenav .item');
                
                menuItems.forEach(item => {
                    item.classList.remove('active');
                });
                
                const orderHistoryItem = document.querySelector('#profile-sidenav a[href="#about"]');
                if (orderHistoryItem) {
                    orderHistoryItem.classList.add('active');
                }
                
                // Rating form functionality
                const ratingForms = document.querySelectorAll('.rating-product-form');
                ratingForms.forEach(form => {
                    // Handle rating submission
                    form.addEventListener('submit', function(e) {
                        const ratingValue = form.querySelector('input[name="rating"]:checked');
                        if (!ratingValue) {
                            e.preventDefault();
                            alert('Please select a star rating');
                        }
                    });
                    
                    // Handle cancel button
                    const cancelBtn = form.querySelector('.btn-cancel');
                    if (cancelBtn) {
                        cancelBtn.addEventListener('click', function() {
                            // Clear form inputs
                            form.reset();
                        });
                    }
                });
                
                // Edit rating functionality
                const editButtons = document.querySelectorAll('.edit-rating-btn');
                editButtons.forEach(button => {
                    button.addEventListener('click', function() {
                        const orderDetailId = this.getAttribute('data-order-detail-id');
                        const commentDisplay = document.getElementById('comment-display-' + orderDetailId);
                        const editForm = document.getElementById('edit-form-' + orderDetailId);
                        
                        if (editForm && commentDisplay) {
                            if (editForm.style.display === 'none') {
                                // Show edit form, hide comment display
                                editForm.style.display = 'block';
                                commentDisplay.style.display = 'none';
                                
                                // Change button text
                                this.innerHTML = '<i class="fa fa-times"></i> Cancel';
                                this.classList.remove('btn-outline-primary');
                                this.classList.add('btn-outline-danger');
                            } else {
                                // Hide edit form, show comment display
                                editForm.style.display = 'none';
                                commentDisplay.style.display = 'block';
                                
                                // Change button text back
                                this.innerHTML = '<i class="fa fa-pencil"></i> Edit';
                                this.classList.remove('btn-outline-danger');
                                this.classList.add('btn-outline-primary');
                            }
                        }
                    });
                });
                
                // Edit form cancel buttons
                const cancelButtons = document.querySelectorAll('.btn-cancel-edit');
                cancelButtons.forEach(button => {
                    button.addEventListener('click', function() {
                        const form = this.closest('form');
                        const orderDetailId = form.querySelector('input[name="orderDetailsId"]').value;
                        const commentDisplay = document.getElementById('comment-display-' + orderDetailId);
                        const editForm = document.getElementById('edit-form-' + orderDetailId);
                        const editButton = document.querySelector(`.edit-rating-btn[data-order-detail-id="${orderDetailId}"]`);
                        
                        if (editForm && commentDisplay) {
                            // Hide edit form, show comment display
                            editForm.style.display = 'none';
                            commentDisplay.style.display = 'block';
                            
                            // Reset the form
                            form.reset();
                        }
                        
                        if (editButton) {
                            // Change button text back
                            editButton.innerHTML = '<i class="fa fa-pencil"></i> Edit';
                            editButton.classList.remove('btn-outline-danger');
                            editButton.classList.add('btn-outline-primary');
                        }
                    });
                });
            });
            
            // 原生JavaScript折叠功能，无需依赖Bootstrap
            function toggleOrderItems(orderId) {
                const content = document.getElementById('orderItems' + orderId);
                const icon = document.getElementById('icon-' + orderId);
                
                if (content.style.display === 'none') {
                    content.style.display = 'block';
                    icon.style.transform = 'rotate(180deg)';
                } else {
                    content.style.display = 'none';
                    icon.style.transform = 'rotate(0deg)';
                }
            }
        </script>
    </body>
</html> 