<%@page import="java.util.List"%>
<%@page import="model.entity.Cart"%>
<%@page import="model.entity.Product"%>
<%@page import="model.entity.Address"%>
<%@page import="model.entity.Customer"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="java.util.Date"%>
<%@page import="java.util.Calendar"%>
<%@page import="java.text.SimpleDateFormat"%>
<%
    List<Cart> cartList = null;
    Customer customer = null;
    Address shippingAddress = null;
    String estimatedDelivery = "";
    
    try {
        cartList = (List<Cart>) session.getAttribute("cartItems");
        customer = (Customer) session.getAttribute("customer");
        shippingAddress = (Address) session.getAttribute("selectedAddress");
        
        if (shippingAddress == null) {
            shippingAddress = (Address) session.getAttribute("defaultAddress");
        }
        
        Calendar cal = Calendar.getInstance();
        SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd");
        
        cal.add(Calendar.DAY_OF_MONTH, 3);
        String earliestDelivery = dateFormat.format(cal.getTime());
        
        cal.add(Calendar.DAY_OF_MONTH, 2); 
        String latestDelivery = dateFormat.format(cal.getTime());
        
        estimatedDelivery = earliestDelivery + " - " + latestDelivery;
    } catch (Exception e) {
    }
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <title>Review Order</title>
        <%@ include file="/views/required/storeHeader.jsp"%>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="format-detection" content="telephone=no">
        <meta name="apple-mobile-web-app-capable" content="yes">
        <meta name="author" content="">
        <meta name="keywords" content="">
        <meta name="description" content="">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/checkout-styles.css">
    </head>
    <body>
        <div class="review-container">
            <div class="container">
                <!-- Checkout Progress -->
                <div class="checkout-steps">
                    <div class="checkout-step completed">
                        <div class="step-number"><i class="fas fa-check"></i></div>
                        <div class="step-title">Cart</div>
                    </div>
                    <div class="checkout-step completed">
                        <div class="step-number"><i class="fas fa-check"></i></div>
                        <div class="step-title">Shipping & Payment</div>
                    </div>
                    <div class="checkout-step active">
                        <div class="step-number">3</div>
                        <div class="step-title">Review & Place Order</div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-8">
                        <div class="review-header">
                            <h2>Review Your Order</h2>
                            <p class="text-muted"></p>
                        </div>

                        <form id="place-order-form" action="${pageContext.request.contextPath}/reviewOrder" method="post">
                            <!-- Shipping Information -->
                            <div class="review-card mb-4">
                                <div class="d-flex justify-content-between align-items-center">
                                    <h3 class="section-title">Shipping Information</h3>
                                </div>

                                <div class="section-content">
                                    <div class="address-block">
                                        <div class="mb-2">
                                            <strong>
                                                <% if (customer != null && customer.getName() != null) { %>
                                                <%= customer.getName() %>
                                                <% } else { %>
                                                Customer
                                                <% } %>
                                            </strong>
                                        </div>
                                        <div class="mb-3">
                                            <span class="info-label">Address:</span> 
                                            <%= shippingAddress != null ? shippingAddress.getAddress() : "No address available" %>, 
                                            <%= shippingAddress != null ? shippingAddress.getPostcode() : "" %>
                                            <%= shippingAddress != null ? shippingAddress.getCity() : "" %>, 
                                            <%= shippingAddress != null ? shippingAddress.getState() : "" %> 
                                        </div>
                                        <div class="mb-2">
                                            <span class="info-label">Contact:</span> 
                                            <% if (customer != null && customer.getContactNumber() != null) { %>
                                            <%= customer.getContactNumber() %>
                                            <% } %>
                                        </div>
                                        <div>
                                            <span class="info-label">Email:</span> 
                                            <% if (customer != null && customer.getEmail() != null) { %>
                                            <%= customer.getEmail() %>
                                            <% } %>
                                        </div>
                                    </div>

                                    <div class="shipping-info">
                                        <div class="shipping-icon">
                                            <i class="fas fa-truck"></i>
                                        </div>
                                        <div>
                                            <div class="info-value">Standard Shipping (3-5 business days)</div>
                                            <div class="text-muted mt-1">Estimated delivery: <%= estimatedDelivery %></div>
                                        </div>
                                    </div>

                                    <div class="info-group mt-3">
                                        <div class="info-label">Delivery Instructions</div>
                                        <div class="info-value">${sessionScope.orderRemark}</div>
                                    </div>
                                </div>
                            </div>

                            <!-- Payment Information -->
                            <div class="review-card mb-4">
                                <div class="d-flex justify-content-between align-items-center">
                                    <h3 class="section-title">Payment Information</h3>
                                </div>

                                <div class="section-content">
                                    <div class="payment-info">
                                        <div class="payment-icon" style="padding: 15px; font-size: 1.5em;">
                                            <%
                                                String paymentMethod = "";
                                                String iconClass = "fa-credit-card"; 
                                                
                                                    paymentMethod = (String) session.getAttribute("paymentMethod");
                                                    
                                                    if (paymentMethod != null) {
                                                        if (paymentMethod.startsWith("Online Banking")) {
                                                            iconClass = "fa-university";
                                                        } else if (paymentMethod.startsWith("E-Wallet")) {
                                                            iconClass = "fa-wallet";
                                                        } else if (paymentMethod.startsWith("Cash On Delivery")) {
                                                            iconClass = "fa-truck";
                                                        }
                                                    }
                                             
                                            %>
                                            <i class="fas <%= iconClass %>"></i>
                                        </div>
                                        <div>
                                            <%
                                                    if (paymentMethod != null && paymentMethod.contains(" - ")) {
                                                        String[] parts = paymentMethod.split(" - ", 2);
                                                        String paymentType = parts[0];
                                                        String paymentDetail = parts[1];
                                                        
                                                        if (paymentType.equals("E-Wallet")) {
                                            %>
                                            <strong><%= paymentType %></strong>
                                            <div class="text-muted mt-1 small"><%= paymentDetail %></div>
                                            <%
                                                        } else if (paymentType.equals("Online Banking")) {
                                            %>
                                            <strong><%= paymentType %></strong>
                                            <div class="text-muted mt-1 small"><%= paymentDetail %></div>
                                            <%        
                                                        } else if (paymentType.equals("Debit & Credit Cards")) {
                                            %>
                                            <strong><%= paymentType %></strong>
                                            <div class="text-muted mt-1 small">Cardholder: <%= paymentDetail %></div>
                                            <%
                                                        } else {
                                            %>
                                            <div class="info-value">${sessionScope.paymentMethod}</div>
                                            <%
                                                        }
                                                    } else if (paymentMethod != null && paymentMethod.equals("Cash On Delivery")) {
                                            %>
                                            <div class="info-value fw-bold text-primary"></div>
                                            <strong>Cash On Delivery</strong>
                                            <div class="text-muted mt-1 small">Cash payment upon receiving your order</div>
                                            <%
                                                    } else {
                                            %>
                                            <div class="info-value">${sessionScope.paymentMethod}</div>
                                            <%
                                                    }
                                            %>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="d-flex justify-content-between mt-4">
                                <a href="<%= request.getContextPath() %>/checkout" class="btn btn-secondary-action">
                                    <i class="fas fa-arrow-left me-2"></i> Back to Payment
                                </a>
                            </div>
                        </form>
                    </div>

                    <div class="col-md-4">
                        <div class="sticky-sidebar">
                            <!-- Order Summary -->
                            <div class="summary-box">
                                <h3 class="section-title">Order Summary</h3>

                                <% if (cartList != null && !cartList.isEmpty()) { 
                                   for (Cart item : cartList) { 
                                       Product product = item.getProduct();
                                       if (product != null) {
                                %>
                                <div class="order-item">
                                    <img src="${pageContext.request.contextPath}/<%= item.getProduct().getProductImage() %>" alt="<%= item.getProduct().getProductName() %>" class="order-item-img">
                                    <div class="order-item-details">
                                        <div class="order-item-title"><%= product.getProductName() %></div>
                                        <div class="order-item-author"><%= product.getProductAuthor() %></div>
                                        <div>Qty: <%= item.getQuantity() %></div>
                                    </div>
                                    <div class="order-item-price">RM <%= product.getProductPrice().multiply(new BigDecimal(item.getQuantity())) %></div>
                                </div>
                                <% } } } %>

                                <div class="summary-divider"></div>

                                <div class="summary-item">
                                    <span>Subtotal (<%= cartList != null ? cartList.size() : 0 %> items)</span>
                                    <span>RM${sessionScope.subtotal}</span>
                                </div>

                                <div class="summary-item">
                                    <span>Discount</span>
                                    <span>-RM ${sessionScope.discountAmount != null ? sessionScope.discountAmount : '0.00'}</span>
                                </div>

                                <div class="summary-item">
                                    <span>Shipping</span>
                                    <span>RM${sessionScope.shippingFee}</span>
                                </div>

                                <div class="summary-divider"></div>

                                <div class="summary-item summary-total">
                                    <span>Total</span>
                                    <span>RM${sessionScope.total}</span>
                                </div>

                                <button type="button" class="btn btn-action w-100 mt-4" id="mobile-place-order" onclick="document.getElementById('place-order-form').submit();">
                                    Place Order <i class="fas fa-check ms-2"></i>
                                </button>

                                <div class="secure-checkout">
                                    <i class="fas fa-lock me-2"></i> Secure Checkout
                                </div>
                            </div>

                            <!-- Order Protection -->
                            <div class="review-card mt-4">
                                <h3 class="section-title">Buyer Protection</h3>
                                <div class="d-flex mb-3">
                                    <i class="fas fa-shield-alt me-3 mt-1 text-success"></i>
                                    <div>
                                        <strong>Shop with confidence</strong>
                                        <p class="text-muted mb-0">Your transaction is secure and your personal information is protected.</p>
                                    </div>
                                </div>

                                <div class="d-flex mb-3">
                                    <i class="fas fa-undo-alt me-3 mt-1 text-success"></i>
                                    <div>
                                        <strong>Easy returns</strong>
                                        <p class="text-muted mb-0">Return items within 30 days for a full refund.</p>
                                    </div>
                                </div>

                                <div class="d-flex">
                                    <i class="fas fa-headset me-3 mt-1 text-success"></i>
                                    <div>
                                        <strong>24/7 Customer support</strong>
                                        <p class="text-muted mb-0">Need help? We're just a message away.</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>



        <div class="modal fade" id="orderConfirmationModal" tabindex="-1" aria-labelledby="orderConfirmationModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header text-white" style="background-color: #c5a992;">
                        <h5 class="modal-title" id="orderConfirmationModalLabel">Order Placed Successfully!</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body text-center py-4">
                        <div class="mb-4">
                            <i class="fas fa-check-circle" style="font-size: 4rem; color: #c5a992;"></i>
                        </div>
                        <h4 class="mb-3">Thank You for Your Order!</h4>
                        <p>Your order has been successfully submitted.</p>
                        <div class="order-info my-4 p-3 border rounded bg-light">
                            <div class="mb-2"><strong>Order ID:</strong> <span id="orderIdDisplay"></span></div>
                        </div>
                        <% 
                            try {
                                Customer sessionCustomer = (Customer) session.getAttribute("customer");
                                String customerEmail = "";
                                if (sessionCustomer != null && sessionCustomer.getEmail() != null) {
                                    customerEmail = sessionCustomer.getEmail();
                                }
                        %>
                        <p class="mb-0">An email confirmation has been sent to <strong><%= customerEmail %></strong></p>
                        <% } catch (Exception e) { %>
                        <p class="mb-0">An email confirmation has been sent to your registered email.</p>
                        <% } %>
                    </div>
                    <div class="modal-footer justify-content-center">
                        <form method="post" action="${pageContext.request.contextPath}/profile" style="display:inline;" target="_blank">
                            <input type="hidden" name="action" value="printInvoice">
                            <input type="hidden" name="orderId" id="invoiceOrderId" value="">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-print me-2"></i> Print Invoice
                            </button>
                        </form>
                        <a href="<%= request.getContextPath()%>/profile?action=orderHistory" class="btn btn-primary">
                            <i class="fas fa-history me-2"></i> View Order History
                        </a>
                        <a href="<%= request.getContextPath() %>/index" class="btn btn-primary">
                            <i class="fas fa-home me-2"></i> Back to Home
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <script>
                                    document.addEventListener('DOMContentLoaded', function () {
                                        const placeOrderForm = document.getElementById('place-order-form');
                                        const placeOrderBtn = document.getElementById('mobile-place-order');
                                        placeOrderBtn.addEventListener('click', function (e) {
                                            placeOrderForm.submit();
                                        });

                                        try {
                                            const urlParams = new URLSearchParams(window.location.search);
                                            const orderSuccess = urlParams.get('orderSuccess');
                                            const orderId = urlParams.get('orderId');

                                            if (orderSuccess === 'true' && orderId) {
                                                document.getElementById('orderIdDisplay').textContent = orderId;
                                                document.getElementById('invoiceOrderId').value = orderId;
                                                const modal = new bootstrap.Modal(document.getElementById('orderConfirmationModal'));
                                                modal.show();

                                                const closeButton = document.querySelector('#orderConfirmationModal .btn-close');
                                                if (closeButton) {
                                                    closeButton.addEventListener('click', function () {
                                                        window.location.href = '<%= request.getContextPath() %>/index';
                                                    });
                                                }

                                                const confirmationModal = document.getElementById('orderConfirmationModal');
                                                confirmationModal.addEventListener('hidden.bs.modal', function () {
                                                    window.location.href = '<%= request.getContextPath() %>/index';
                                                });
                                            }
                                        } catch (e) {
                                            console.error("Error checking order success:", e);
                                        }
                                    });
        </script>

            <%@ include file="/views/required/storeFooter.jsp"%>

    </body>
</html> 