<%@page import="model.entity.Cart"%>
<%@page import="model.entity.Address"%>
<%@page import="model.entity.Customer"%>
<%@page import="java.util.List"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="model.dao.CustomerDAO"%>


<!DOCTYPE html>
<html lang="en">
    <head>
        <title>Checkout</title>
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
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet"
              integrity="sha384-4bw+/aepP/YC94hEpVNVgiZdgIC5+VKNBQNGCHeKRQN+PtmoHDEXuppvnDJzQIu9" crossorigin="anonymous">
    </head>
    <style>
        .set-as-default-btn {
            background-color: #C5A992 !important;
            color: white;
            border: 1px solid #C5A992;
            padding: 0.2rem 0.3rem;
            font-size: 0.7rem;
            border-radius: 0.25rem;
            line-height: 1;
            height: auto;
            min-width: 0;
        }

        .set-as-default-btn:hover {
            background-color: #b08a76 !important;
            border: 1px solid #b08a76;
        }
        .default-address {
            background-color: rgba(217, 196, 177, 0.15);
            border: 2px solid #d9c4b1 !important;
            box-shadow: 0 0 5px rgba(217, 196, 177, 0.3);
        }
        .address-card {
            position: relative;
            transition: all 0.3s ease;
        }
        .address-card:hover {
            box-shadow: 0 4px 8px rgba(217, 196, 177, 0.5);
            border-color: #d9c4b1;
        }
        .badge.bg-primary {
            background-color: #d9c4b1 !important;
            color: #5d4037;
        }
        .border-primary {
            border-color: #d9c4b1 !important;
        }
        .text-primary {
            color: #b39b88 !important;
        }
        .btn-primary {
            background-color: #d9c4b1;
            border-color: #d9c4b1;
            color: #5d4037;
        }
        .btn-primary:hover {
            background-color: #c8b09b;
            border-color: #c8b09b;
            color: #5d4037;
        }
        .btn-outline-primary {
            color: #b39b88;
            border-color: #d9c4b1;
        }
        .btn-outline-primary:hover {
            background-color: #d9c4b1;
            border-color: #d9c4b1;
            color: #5d4037;
        }
        .modal-header {
            border-bottom: 1px solid #f2ece6;
            background-color: #faf7f5;
        }
        .modal-footer {
            border-top: 1px solid #f2ece6;
            background-color: #faf7f5;
        }
        .set-default-btn:hover {
            background-color: #f2ece6;
            color: #b39b88;
        }
    </style>
    <body>

        <div id="alert-container"></div>

        <div class="checkout-container">
            <div class="container">
                <!-- Checkout Progress -->
                <div class="checkout-steps">
                    <div class="checkout-step completed">
                        <div class="step-number"><i class="fas fa-check"></i></div>
                        <div class="step-title">Cart</div>
                    </div>
                    <div class="checkout-step active">
                        <div class="step-number">2</div>
                        <div class="step-title">Shipping & Payment</div>
                    </div>
                    <div class="checkout-step">
                        <div class="step-number">3</div>
                        <div class="step-title">Review & Place Order</div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-8">
                        <div class="checkout-header">
                            <h2>Checkout</h2>
                            <p class="text-muted">Please fill in your shipping and payment details</p>
                        </div>

                        <form id="checkout-form" action="${pageContext.request.contextPath}/checkout?action=reviewOrder" method="post">
                            <input type="hidden" name="action" value="reviewOrder">

                            <!-- Shipping Information -->
                            <div class="checkout-card mb-4">
                                <h3 class="section-title">Shipping Information</h3>

                                <% 
                                   Customer customer = null;
                                   Address defaultAddress = null;
                                   
                                   Object custObj = session.getAttribute("customer");
                                   if (custObj != null && custObj instanceof Customer) {
                                       customer = (Customer)custObj;
                                   }
                                   
                                   Object addrObj = session.getAttribute("defaultAddress");
                                   if (addrObj != null && addrObj instanceof Address) {
                                       defaultAddress = (Address)addrObj;
                                   }
                                %>
                                <div class="p-3 bg-light rounded mb-3">
                                    <div class="mb-2">
                                        <strong id="customerName"><%= customer != null ? customer.getName() : "" %></strong>
                                    </div>
                                    <div class="mb-2" id="customerAddress">
                                        <%= defaultAddress != null ? defaultAddress.getAddress() : "No address available" %>
                                    </div>
                                    <div class="mb-2">
                                        <span id="customerPostcode"><%= defaultAddress != null ? defaultAddress.getPostcode() : ""%></span> 
                                        <span id="customerCity"><%= defaultAddress != null ? defaultAddress.getCity() + "," : ""%></span>
                                        <span id="customerState"><%= defaultAddress != null ? defaultAddress.getState() : ""%></span>
                                    </div>
                                    <button type="button" class="btn btn-sm btn-outline-secondary mt-3" data-bs-toggle="modal" data-bs-target="#addressModal" id="changeAddressBtn">
                                        Change Address
                                    </button>
                                </div>

                                <div class="mb-3">
                                    <label for="deliveryInstructions" class="form-label">Delivery Instructions (Optional)</label>
                                    <textarea class="form-control" id="orderRemark" name="orderRemark" rows="3" placeholder="Special instructions for delivery (optional)"></textarea>
                                </div>
                            </div>

                            <!-- Shipping Method -->
                            <div class="checkout-card mb-4">
                                <h3 class="section-title">Shipping Method</h3>

                                <%
                                    java.math.BigDecimal subtotal = (java.math.BigDecimal) session.getAttribute("subtotal");
                                    java.math.BigDecimal threshold = new java.math.BigDecimal("1000");
                                    boolean qualifyFreeShipping = (subtotal != null && subtotal.compareTo(threshold) >= 0);
                                %>

                                <div class="form-check mb-3">
                                    <input class="form-check-input" type="radio" name="shippingMethod" id="standardShipping" value="standard" checked>
                                    <label class="form-check-label" for="standardShipping">
                                        <div class="d-flex justify-content-between align-items-center w-100">
                                            <div>
                                                <strong>Standard Shipping - 
                                                    <% if (qualifyFreeShipping) { %>
                                                    <span class="text-success">FREE</span>
                                                    <% } else { %>
                                                    RM25
                                                    <% } %>
                                                </strong>
                                                <p class="text-muted mb-0">Estimated delivery: 3-5 business days</p>
                                            </div>
                                        </div>
                                    </label>
                                </div>

                                <div class="mt-2 alert  bg-light" id="shippingDiscountMessage">
                                    <% if (qualifyFreeShipping) { %>
                                    <i class="fas fa-check-circle me-2"></i> Free shipping granted for orders above RM1000.
                                    <% } else { %>
                                    <i class="fas fa-info-circle me-2"></i> Orders over <span id="freeShippingThreshold">RM 1000</span> qualify for FREE shipping!
                                    <% } %>
                                </div>
                            </div>

                            <!-- Payment Method -->
                            <div class="checkout-card mb-4">
                                <h3 class="section-title">Payment Method</h3>

                                <div class="payment-method active" data-method="card">
                                    <div class="payment-icon"><i class="fas fa-credit-card"></i></div>
                                    <div>
                                        <strong>Debit & Credit Cards</strong>
                                        <p class="text-muted mb-0">Visa, Mastercard, American Express</p>
                                    </div>
                                </div>

                                <div class="payment-method" data-method="online-banking">
                                    <div class="payment-icon"><i class="fas fa-university"></i></div>
                                    <div>
                                        <strong>Online Banking</strong>
                                        <p class="text-muted mb-0">FPX, Maybank2u, CIMB Clicks</p>
                                    </div>
                                </div>

                                <div class="payment-method" data-method="e-wallet">
                                    <div class="payment-icon"><i class="fas fa-wallet"></i></div>
                                    <div>
                                        <strong>E-Wallets</strong>
                                        <p class="text-muted mb-0">Touch 'n Go eWallet, GrabPay, Boost</p>
                                    </div>
                                </div>

                                <div class="payment-method" data-method="cod">
                                    <div class="payment-icon"><i class="fas fa-truck"></i></div>
                                    <div>
                                        <strong>Cash On Delivery</strong>
                                        <p class="text-muted mb-0">Pay when you receive your order</p>
                                    </div>
                                </div>

                                <input type="hidden" id="paymentMethod" name="paymentMethod" value="Debit & Credit Cards">

                                <div id="credit-card-form" class="mt-4">
                                    <div class="mb-3">
                                        <label for="cardHolder" class="form-label">Cardholder Name*</label>
                                        <input type="text" class="form-control" id="cardHolder" name="cardHolder" required>
                                    </div>

                                    <div class="mb-3">
                                        <label for="cardNumber" class="form-label">Card Number*</label>
                                        <input type="text" class="form-control" id="cardNumber" name="cardNumber" placeholder="XXXX XXXX XXXX XXXX" required>
                                    </div>

                                    <div class="row mb-3">
                                        <div class="col-md-6">
                                            <label for="expiryDate" class="form-label">Expiry Date*</label>
                                            <input type="text" class="form-control" id="expiryDate" name="expiryDate" placeholder="MM/YY" required>
                                        </div>
                                        <div class="col-md-6">
                                            <label for="cvv" class="form-label">CVV*</label>
                                            <input type="text" class="form-control" id="cvv" name="cvv" placeholder="XXX" required>
                                        </div>
                                    </div>
                                </div>

                                <!-- Bank Selection -->
                                <div id="bank-select-container" class="mt-4" style="display: none;">
                                    <div class="mb-3">
                                        <label for="bank" class="form-label">Select Your Bank*</label>
                                        <select name="bank" id="bank" class="form-select" required>
                                            <option value="">-- Select Your Bank --</option>
                                            <option value="ABB">Affin Bank</option>
                                            <option value="AGRONET">Agrobank</option>
                                            <option value="ALLIANCE">Alliance Bank</option>
                                            <option value="AMB">AmBank</option>
                                            <option value="BIMB">Bank Islam</option>
                                            <option value="BMMB">Bank Muamalat</option>
                                            <option value="BSN">Bank Simpanan Nasional (BSN)</option>
                                            <option value="CIMB">CIMB Bank</option>
                                            <option value="HLB">Hong Leong Bank</option>
                                            <option value="HSBC">HSBC Bank</option>
                                            <option value="KFH">Kuwait Finance House</option>
                                            <option value="MAYBANK">Maybank</option>
                                            <option value="OCBC">OCBC Bank</option>
                                            <option value="PBB">Public Bank</option>
                                            <option value="RHB">RHB Bank</option>
                                            <option value="SCB">Standard Chartered</option>
                                            <option value="UOB">UOB Bank</option>
                                        </select>
                                    </div>
                                </div>

                                <!-- E-Wallet Selection -->
                                <div id="ewallet-select-container" class="mt-4" style="display: none;">
                                    <div class="mb-3">
                                        <label for="ewallet" class="form-label">Select Your E-Wallet*</label>
                                        <select name="ewallet" id="ewallet" class="form-select" required>
                                            <option value="">-- Select Your E-Wallet --</option>
                                            <option value="TOUCHNGO">Touch 'n Go eWallet</option>
                                            <option value="BOOST">Boost</option>
                                            <option value="GRABPAY">GrabPay</option>
                                            <option value="SHOPEEPAY">ShopeePay</option>
                                            <option value="SETEL">Setel</option>
                                            <option value="MAE">MAE by Maybank2u</option>
                                            <option value="BIGPAY">BigPay</option>
                                        </select>
                                    </div>
                                </div>
                            </div>

                            <div class="d-flex justify-content-between mb-4">
                                <a href="cart" class="btn btn-secondary-action">
                                    <i class="fas fa-arrow-left me-2"></i> Return to Cart
                                </a>

                                <% if (defaultAddress != null) { %>
                                <input type="hidden" id="selectedAddressId" name="selectedAddressId" value="<%= defaultAddress.getAddressId() %>">
                                <% } %>

                            </div>
                        </form>
                    </div>

                    <div class="col-md-4">
                        <!-- Order Summary -->
                        <div class="sticky-sidebar">
                            <div class="summary-box">
                                <h3 class="section-title">Order Summary</h3>

                                <% List<Cart> cartItems = (List<Cart>) session.getAttribute("cartItems");
                                   if (cartItems != null && !cartItems.isEmpty()) { 
                                   for (Cart item : cartItems) { %>
                                <div class="order-item">
                                    <img src="${pageContext.request.contextPath}/<%= item.getProduct().getProductImage() %>" alt="<%= item.getProduct().getProductName() %>" class="order-item-img">
                                    <div class="order-item-details">
                                        <div class="order-item-title"><%= item.getProduct().getProductName() %></div>
                                        <div class="order-item-author"><%= item.getProduct().getProductAuthor() %></div>
                                        <div>Qty: <%= item.getQuantity() %></div>
                                    </div>
                                    <div class="order-item-price">RM <%= item.getProduct().getProductPrice().multiply(new BigDecimal(item.getQuantity())) %></div>
                                </div>
                                <% } } %>

                                <div class="summary-divider"></div>

                                <div class="summary-item">
                                    <span>Subtotal (<%= cartItems != null ? cartItems.size() : 0 %> items)</span>
                                    <span>RM ${sessionScope.subtotal}</span>
                                </div>

                                <div class="summary-item">
                                    <span>Shipping</span>
                                    <span>
                                        <% if (qualifyFreeShipping) { %>
                                        Shipping offered
                                        <% } else { %>
                                        RM 25.00
                                        <% } %> 
                                    </span>
                                </div>


                                <div class="summary-item">
                                    <span>Discount</span>
                                    <span>-RM ${sessionScope.discountAmount != null ? sessionScope.discountAmount : '0.00'}</span>
                                </div>
                                <div class="summary-item summary-total">
                                    <span>Total</span>
                                    <span>RM ${sessionScope.total}</span>
                                </div>
                                <button type="submit" form="checkout-form" class="btn-secondary-action w-100 mt-4">
                                    Review Order <i class="fas fa-arrow-right ms-2"></i>
                                </button>
                                <div class="secure-checkout">
                                    <i class="fas fa-lock me-2"></i> Secure Checkout
                                </div>
                            </div>

                            <!-- Need Help Section -->
                            <div class="checkout-card mt-4">
                                <h3 class="section-title">Need Help?</h3>
                                <p><i class="fas fa-phone me-2"></i> Call us: <%= application.getInitParameter("companyContactNumber") %></p>
                                <p><i class="fas fa-envelope me-2"></i> Email: <%= application.getInitParameter("companyEmail") %></p>
                                <p><i class="fas fa-clock me-2"></i> Hours: Mon-Fri, 9am-6pm</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Address Selection Modal -->
    <div class="modal fade" id="addressModal" tabindex="-1" aria-labelledby="addressModalLabel" aria-hidden="true" style="background: rgba(0,0,0,0.5);">
        <div class="modal-dialog modal-lg" style="margin-top: 50px; max-width: 800px;">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="addressModalLabel">Select Delivery Address</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div id="saved-addresses-container">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h6 class="mb-0">Your Addresses</h6>
                            <button type="button" class="btn btn-sm btn-primary" id="show-add-address-form">
                                <i class="fas fa-plus me-1"></i> Add New Address
                            </button>
                        </div>

                        <div class="row">
                            <%
                               List<Address> address = (List<Address>)session.getAttribute("addressList");
                               if (address != null) {
                                   int count = 1;
                                   for (Address addr : address) {
                            %>
                            <!-- Address Card -->
                            <div class="col-md-6 mb-3">
                                <div class="card address-card <%= addr.getDefaultAddress() != null && addr.getDefaultAddress() ? "border-primary default-address" : "" %>">
                                    <div class="card-body">
                                        <% if (addr.getDefaultAddress() == null || !addr.getDefaultAddress()) { %>
                                        <div class="position-absolute" style="top: 8px; right: 8px;">
                                            <button type="button" class="btn btn-sm btn-outline-primary set-default-btn" data-address-id="<%= addr.getAddressId() %>">
                                                Set as default
                                            </button>
                                        </div>
                                        <% } else { %>
                                        <div class="position-absolute" style="top: 8px; right: 8px;">
                                            <span class="badge bg-primary">Default</span>
                                        </div>
                                        <% } %>
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" name="selectedAddress" id="address<%= count %>" value="<%= addr.getAddressId() %>" <%= addr.getDefaultAddress() != null && addr.getDefaultAddress() ? "checked" : "" %>>
                                            <label class="form-check-label w-100" for="address<%= count %>">
                                                <h6 class="card-title <%= addr.getDefaultAddress() != null && addr.getDefaultAddress() ? "text-primary" : "" %>">
                                                    Address <%= count %>
                                                </h6>
                                                <p class="card-text address-details mb-0">
                                                    <%= addr.getAddress() %><br>
                                                    <%= addr.getPostcode() %> <%= addr.getCity() %>, <%= addr.getState() %>
                                                </p>
                                            </label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <%
                                        count++;
                                    }
                                } else {
                            %>
                            <p>No available address.</p>
                            <%
                                }
                            %>
                        </div>
                    </div>

                    <!-- New Address Form Container -->
                    <div id="new-address-form-container" style="display: none;">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h6 class="mb-0">Add New Address</h6>
                            <button type="button" class="btn btn-sm btn-outline-secondary" id="back-to-address-list">
                                <i class="fas fa-arrow-left me-1"></i> Back to Address List
                            </button>
                        </div>

                        <form id="new-address-form" action="${pageContext.request.contextPath}/profile" method="post">
                            <input type="hidden" name="action" value="addAddress">
                            <input type="hidden" name="redirectToCheckout" value="true">
                            <div class="mb-3">
                                <label for="newAddressLine" class="form-label">Detailed Address*</label>
                                <input type="text" class="form-control" id="address" name="address" required>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <label for="newCity" class="form-label">City*</label>
                                    <input type="text" class="form-control" id="city" name="city" required>
                                </div>
                                <div class="col-md-4">
                                    <label for="newState" class="form-label">State*</label>
                                    <select class="form-select" id="state" name="state" required>
                                        <option value="" selected disabled>Select State</option>
                                        <option value="Johor">Johor</option>
                                        <option value="Kedah">Kedah</option>
                                        <option value="Kelantan">Kelantan</option>
                                        <option value="Kuala Lumpur">Kuala Lumpur</option>
                                        <option value="Labuan">Labuan</option>
                                        <option value="Melaka">Melaka</option>
                                        <option value="Negeri Sembilan">Negeri Sembilan</option>
                                        <option value="Pahang">Pahang</option>
                                        <option value="Penang">Penang</option>
                                        <option value="Perak">Perak</option>
                                        <option value="Perlis">Perlis</option>
                                        <option value="Putrajaya">Putrajaya</option>
                                        <option value="Sabah">Sabah</option>
                                        <option value="Sarawak">Sarawak</option>
                                        <option value="Selangor">Selangor</option>
                                        <option value="Terengganu">Terengganu</option>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="newPostcode" class="form-label">Postcode*</label>
                                    <input type="text" class="form-control" id="postcode" name="postcode" required>
                                </div>
                            </div>

                            <div class="form-check mb-3">
                                <input class="form-check-input" type="checkbox" id="defaultAddress" name="defaultAddress">
                                <label class="form-check-label" for="defaultAddress">
                                    Set as default address
                                </label>
                            </div>

                            <div class="d-flex justify-content-end">
                                <button type="button" class="btn btn-secondary me-2" id="cancel-add-address">
                                    Cancel
                                </button>
                                <button type="submit" class="btn btn-primary">Save Address</button>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal" id="cancel-modal-btn">Cancel</button>
                    <button type="button" class="btn btn-primary" id="use-selected-address">
                        Use Selected Address
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            // Initialize the modal once, using jQuery for simpler handling
            var addressModal = $('#addressModal');

            // Helper function to forcefully clear any modal backdrop
            function clearModalBackdrop() {
                $('.modal-backdrop').remove();
                $('body').removeClass('modal-open');
                $('body').css({
                    'overflow': '',
                    'padding-right': ''
                });
            }

            // Check for success/error messages in the session
        <% if (session.getAttribute("successMessage") != null) { %>
            showAlert('<%= session.getAttribute("successMessage") %>', 'success');
        <% session.removeAttribute("successMessage"); %>
        <% } %>

        <% if (session.getAttribute("errorMessage") != null) { %>
            showAlert('<%= session.getAttribute("errorMessage") %>', 'danger');
        <% session.removeAttribute("errorMessage"); %>
        <% } %>

        <% 
            // Check if we need to show the address modal (e.g. after a failed form submission)
            String openAddressModal = request.getParameter("openAddressModal"); 
            if ("true".equals(openAddressModal)) { 
        %>
            setTimeout(() => {
                addressModal.modal('show');
                $('#saved-addresses-container').hide();
                $('#new-address-form-container').show();
            }, 300);
        <% } %>

            function showAlert(message, type = 'info', targetSelector = 'body') {
                const alertWrapper = document.createElement('div');
                alertWrapper.className = 'alert-wrapper';
                alertWrapper.style.marginTop = '20px';
                alertWrapper.style.marginBottom = '20px';
                alertWrapper.style.width = '100%';

                const alertBox = document.createElement('div');
                alertBox.style.padding = '15px';
                alertBox.style.borderRadius = '5px';
                alertBox.style.color = '#000';
                alertBox.style.fontSize = '18px';
                alertBox.style.position = 'relative';

                if (type === 'success') {
                    alertBox.style.backgroundColor = '#d4edda';
                    alertBox.style.border = '1px solid #c3e6cb';
                } else if (type === 'danger') {
                    alertBox.style.backgroundColor = '#f8d7da';
                    alertBox.style.border = '1px solid #f5c6cb';
                } else {
                    alertBox.style.backgroundColor = '#d1ecf1';
                    alertBox.style.border = '1px solid #bee5eb';
                }

                const titleText = document.createElement('strong');
                titleText.textContent = type === 'success' ? 'Success: ' :
                        type === 'danger' ? 'Error: ' : 'Info: ';

                const messageSpan = document.createElement('span');
                messageSpan.textContent = message;

                alertBox.appendChild(titleText);
                alertBox.appendChild(messageSpan);
                alertWrapper.appendChild(alertBox);

                const targetElement = document.querySelector(targetSelector);

                if (targetElement) {
                    if (targetElement.id === "new-address-form") {
                        targetElement.insertBefore(alertWrapper, targetElement.firstChild);
                    } else {
                        const includeElement = targetElement.querySelector("#header");
                        if (includeElement) {
                            includeElement.parentNode.insertBefore(alertWrapper, includeElement.nextSibling);
                        } else {
                            targetElement.appendChild(alertWrapper);
                        }
                    }
                } else {
                    document.body.appendChild(alertWrapper);
                }

                setTimeout(function () {
                    $(alertWrapper).fadeOut('slow', function () {
                        $(this).remove();
                    });
                }, 3000);
            }

            const paymentMethods = document.querySelectorAll('.payment-method');
            const paymentMethodInput = document.getElementById('paymentMethod');
            const creditCardForm = document.getElementById('credit-card-form');
            const bankSelectContainer = document.getElementById('bank-select-container');
            const ewalletSelectContainer = document.getElementById('ewallet-select-container');
            const checkoutForm = document.getElementById('checkout-form');

            const submitButton = document.querySelector('.btn-action[type="submit"]');
            let selectedPaymentMethod = 'card';

            // Fix for form validation errors with hidden fields
            const bankSelect = document.getElementById('bank');
            const ewalletSelect = document.getElementById('ewallet');

            // Set initial state
            if (bankSelect)
                bankSelect.disabled = true;
            if (ewalletSelect)
                ewalletSelect.disabled = true;

            if (paymentMethods && paymentMethods.length > 0) {
                paymentMethods.forEach(method => {
                    method.addEventListener('click', function () {
                        paymentMethods.forEach(m => m.classList.remove('active'));

                        this.classList.add('active');

                        const methodType = this.getAttribute('data-method');
                        selectedPaymentMethod = methodType;

                        if (methodType === 'card') {
                            document.getElementById('cardHolder').required = true;
                            document.getElementById('cardNumber').required = true;
                            document.getElementById('expiryDate').required = true;
                            document.getElementById('cvv').required = true;
                            document.getElementById('bank').required = false;
                            document.getElementById('ewallet').required = false;

                            document.getElementById('cardHolder').addEventListener('input', function () {
                                const cardHolder = this.value.trim();
                                if (cardHolder) {
                                    paymentMethodInput.value = 'Debit & Credit Cards - ' + cardHolder;
                                } else {
                                    paymentMethodInput.value = 'Debit & Credit Cards';
                                }
                            });

                            const cardHolder = document.getElementById('cardHolder').value.trim();
                            if (cardHolder) {
                                paymentMethodInput.value = 'Debit & Credit Cards - ' + cardHolder;
                            } else {
                                paymentMethodInput.value = 'Debit & Credit Cards';
                            }
                        } else if (methodType === 'online-banking') {
                            document.getElementById('cardHolder').required = false;
                            document.getElementById('cardNumber').required = false;
                            document.getElementById('expiryDate').required = false;
                            document.getElementById('cvv').required = false;
                            document.getElementById('bank').required = true;
                            document.getElementById('ewallet').required = false;

                            document.getElementById('bank').addEventListener('change', function () {
                                const selectedBank = this.options[this.selectedIndex].text;
                                paymentMethodInput.value = 'Online Banking - ' + selectedBank;
                            });
                            if (document.getElementById('bank').value) {
                                const selectedBank = document.getElementById('bank').options[document.getElementById('bank').selectedIndex].text;
                                paymentMethodInput.value = 'Online Banking - ' + selectedBank;
                            } else {
                                paymentMethodInput.value = 'Online Banking';
                            }
                        } else if (methodType === 'e-wallet') {
                            document.getElementById('cardHolder').required = false;
                            document.getElementById('cardNumber').required = false;
                            document.getElementById('expiryDate').required = false;
                            document.getElementById('cvv').required = false;
                            document.getElementById('bank').required = false;
                            document.getElementById('ewallet').required = true;

                            document.getElementById('ewallet').addEventListener('change', function () {
                                const selectedWallet = this.options[this.selectedIndex].text;
                                paymentMethodInput.value = 'E-Wallet - ' + selectedWallet;
                            });
                            if (document.getElementById('ewallet').value) {
                                const selectedWallet = document.getElementById('ewallet').options[document.getElementById('ewallet').selectedIndex].text;
                                paymentMethodInput.value = 'E-Wallet - ' + selectedWallet;
                            } else {
                                paymentMethodInput.value = 'E-Wallet';
                            }
                        } else if (methodType === 'cod') {
                            paymentMethodInput.value = 'Cash On Delivery';
                            document.getElementById('cardHolder').required = false;
                            document.getElementById('cardNumber').required = false;
                            document.getElementById('expiryDate').required = false;
                            document.getElementById('cvv').required = false;
                            document.getElementById('bank').required = false;
                            document.getElementById('ewallet').required = false;
                        }

                        creditCardForm.style.display = methodType === 'card' ? 'block' : 'none';
                        bankSelectContainer.style.display = methodType === 'online-banking' ? 'block' : 'none';
                        ewalletSelectContainer.style.display = methodType === 'e-wallet' ? 'block' : 'none';

                        // Enable/disable required fields based on visibility
                        if (bankSelect)
                            bankSelect.disabled = methodType !== 'online-banking';
                        if (ewalletSelect)
                            ewalletSelect.disabled = methodType !== 'e-wallet';

                        // Update payment method value
                        document.getElementById('paymentMethod').value = this.querySelector('strong').textContent;
                    });
                });
            }

            const cardNumberInput = document.getElementById('cardNumber');
            if (cardNumberInput) {
                cardNumberInput.addEventListener('input', function (e) {
                    let value = this.value.replace(/\D/g, '');
                    if (value.length > 16) {
                        value = value.slice(0, 16);
                    }
                    const formattedValue = value.replace(/(\d{4})(?=\d)/g, '$1 ');
                    this.value = formattedValue;
                });
            }

            const cardHolderInput = document.getElementById('cardHolder');
            if (cardHolderInput) {
                cardHolderInput.addEventListener('input', function (e) {
                    this.value = this.value.replace(/[^A-Za-z\s]/g, '');
                });
            }

            const expiryDateInput = document.getElementById('expiryDate');
            if (expiryDateInput) {
                expiryDateInput.addEventListener('input', function (e) {
                    let value = this.value.replace(/\D/g, '');
                    if (value.length > 4) {
                        value = value.slice(0, 4);
                    }
                    if (value.length > 2) {
                        value = value.slice(0, 2) + '/' + value.slice(2);
                    }
                    this.value = value;
                });
            }

            const cvvInput = document.getElementById('cvv');
            if (cvvInput) {
                cvvInput.addEventListener('input', function (e) {
                    let value = this.value.replace(/\D/g, '');
                    if (value.length > 4) {
                        value = value.slice(0, 4);
                    }
                    this.value = value;
                });
            }

            const changeAddressBtn = document.getElementById('changeAddressBtn');
            if (changeAddressBtn) {
                changeAddressBtn.addEventListener('click', function () {
                    // Clear any existing backdrops first
                    clearModalBackdrop();
                    // Show modal using jQuery
                    addressModal.modal('show');
                });
            }

            // Attach event handlers for other modal-related buttons
            document.getElementById('show-add-address-form').addEventListener('click', function () {
                $('#saved-addresses-container').hide();
                $('#new-address-form-container').show();
            });

            document.getElementById('back-to-address-list').addEventListener('click', function () {
                $('#new-address-form-container').hide();
                $('#saved-addresses-container').show();
            });

            document.getElementById('cancel-add-address').addEventListener('click', function () {
                $('#new-address-form-container').hide();
                $('#saved-addresses-container').show();
            });

            // Form validation code
            const addressForm = document.getElementById('new-address-form');
            const cityInput = document.getElementById('city');
            const postcodeInput = document.getElementById('postcode');

            if (cityInput) {
                cityInput.addEventListener('input', function () {
                    this.value = this.value.replace(/[^A-Za-z0-9\s]/g, ''); 
                });
            }

            // Postcode validation - only 5 digits
            if (postcodeInput) {
                postcodeInput.addEventListener('input', function () {
                    // Only allow digits
                    this.value = this.value.replace(/\D/g, '');

                    // Limit to 5 digits
                    if (this.value.length > 5) {
                        this.value = this.value.slice(0, 5);
                    }
                });
            }

            // Form submission validation
            if (addressForm) {
                addressForm.addEventListener('submit', function (e) {
                    let valid = true;

                    if (!/^[A-Za-z0-9\s]+$/.test(cityInput.value)) {
                        showAlert('City must contain only letters, numbers, and spaces', 'danger', "#new-address-form");
                        valid = false;
                    }

                    if (postcodeInput.value.length !== 5 || !/^\d{5}$/.test(postcodeInput.value)) {
                        showAlert('Postcode must be exactly 5 digits', 'danger', "#new-address-form");
                        valid = false;
                    }

                    if (!valid) {
                        e.preventDefault();
                    }
                });
            }

            // Set default address functionality
            $('.set-default-btn').on('click', function () {
                const addressId = $(this).data('address-id');
                const button = $(this);

                button.html('<i class="fas fa-spinner fa-spin"></i> Setting...');
                button.prop('disabled', true);

                $.ajax({
                    url: '${pageContext.request.contextPath}/profile',
                    type: 'GET',
                    data: {
                        action: 'setDefaultAddress',
                        id: addressId,
                        redirectToCheckout: true
                    },
                    headers: {
                        'X-Requested-With': 'XMLHttpRequest'
                    },
                    success: function (response) {
                        location.reload();
                    },
                    error: function () {
                        showAlert('Failed to set default address', 'danger');

                        button.html('Set as default');
                        button.prop('disabled', false);
                    }
                });
            });

            // Attach event handlers for modal closing
            document.querySelector('.btn-close').addEventListener('click', function () {
                addressModal.modal('hide');
                setTimeout(clearModalBackdrop, 150);
            });

            document.getElementById('cancel-modal-btn').addEventListener('click', function () {
                addressModal.modal('hide');
                setTimeout(clearModalBackdrop, 150);
            });

            // Also handle Bootstrap's modal events for complete coverage
            $('#addressModal').on('hidden.bs.modal', function () {
                clearModalBackdrop();
            });

            const useSelectedAddressBtn = document.getElementById('use-selected-address');
            if (useSelectedAddressBtn) {
                useSelectedAddressBtn.addEventListener('click', function () {
                    const selectedRadio = document.querySelector('input[name="selectedAddress"]:checked');
                    if (!selectedRadio) {
                        alert('Please select an address');
                        return;
                    }

                    const addressCard = selectedRadio.closest('.card');
                    const addressDetails = addressCard.querySelector('.address-details');
                    if (!addressDetails)
                        return;

                    const addressText = addressDetails.innerHTML;
                    const addressLines = addressText.split('<br>');
                    if (addressLines.length < 2)
                        return;

                    const addressLine = addressLines[0].trim();
                    const locationParts = addressLines[1].trim().split(',');
                    const postcodeCityParts = locationParts[0].trim().split(' ');
                    const postcode = postcodeCityParts[0].trim();
                    const city = postcodeCityParts.slice(1).join(' ').trim();
                    const state = locationParts.length > 1 ? locationParts[1].trim() : '';

                    document.getElementById('customerAddress').textContent = addressLine;
                    document.getElementById('customerPostcode').textContent = postcode;
                    document.getElementById('customerCity').textContent = city;
                    document.getElementById('customerState').textContent = state;

                    let addressIdInput = document.getElementById('selectedAddressId');
                    if (!addressIdInput) {
                        addressIdInput = document.createElement('input');
                        addressIdInput.type = 'hidden';
                        addressIdInput.id = 'selectedAddressId';
                        addressIdInput.name = 'selectedAddressId';
                        document.getElementById('checkout-form').appendChild(addressIdInput);
                    }
                    addressIdInput.value = selectedRadio.value;

                    // Hide modal using jQuery and ensure backdrop is removed
                    addressModal.modal('hide');
                    setTimeout(clearModalBackdrop, 150);
                });
            }

            if (checkoutForm) {
                checkoutForm.addEventListener('submit', function (e) {
                    const customerAddress = document.getElementById('customerAddress');
                    if (customerAddress && customerAddress.textContent.trim() === "No address available") {
                        e.preventDefault();
                        showAlert('Please add a delivery address before proceeding', 'danger');

                        // Clear any existing backdrops first
                        clearModalBackdrop();

                        setTimeout(() => {
                            addressModal.modal('show');
                        }, 200);
                        return;
                    }

                    if (selectedPaymentMethod === 'card') {
                        let valid = true;
                        const cardHolder = cardHolderInput.value.trim();
                        const cardNumber = cardNumberInput.value.replace(/\s/g, '');
                        const expiryDate = expiryDateInput.value;
                        const cvv = cvvInput.value;

                        if (cardHolder.length < 2 || !/^[A-Za-z\s]+$/.test(cardHolder)) {
                            showAlert('Please enter a valid cardholder name (letters only)', 'danger');
                            valid = false;
                        }

                        if (cardNumber.length < 13 || cardNumber.length > 16 || !/^\d+$/.test(cardNumber)) {
                            showAlert('Please enter a valid card number (13-16 digits)', 'danger');
                            valid = false;
                        }

                        if (!/^\d{2}\/\d{2}$/.test(expiryDate)) {
                            showAlert('Please enter a valid expiry date (MM/YY)', 'danger');
                            valid = false;
                        } else {
                            const month = parseInt(expiryDate.split('/')[0]);
                            if (month < 1 || month > 12) {
                                showAlert('Please enter a valid month (01-12)', 'danger');
                                valid = false;
                            }

                            const year = parseInt('20' + expiryDate.split('/')[1]);
                            const currentDate = new Date();
                            const currentYear = currentDate.getFullYear();
                            const currentMonth = currentDate.getMonth() + 1;

                            if (year < currentYear || (year === currentYear && month < currentMonth)) {
                                showAlert('Your card has expired', 'danger');
                                valid = false;
                            }
                        }

                        if (cvv.length < 3 || cvv.length > 4 || !/^\d+$/.test(cvv)) {
                            showAlert('Please enter a valid CVV (3-4 digits)', 'danger');
                            valid = false;
                        }

                        if (!valid) {
                            e.preventDefault();
                            return;
                        }
                    }

                    // Re-disable hidden fields before submission
                    if (bankSelectContainer.style.display === 'none' && bankSelect) {
                        bankSelect.disabled = true;
                    }
                    if (ewalletSelectContainer.style.display === 'none' && ewalletSelect) {
                        ewalletSelect.disabled = true;
                    }
                });
            }
        });
    </script>

</body>
<%@ include file="/views/required/storeFooter.jsp"%>
</html>