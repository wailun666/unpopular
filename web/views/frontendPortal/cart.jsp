<%@page import="model.entity.Cart"%>
<%@page import="java.util.List"%>


<%
   List<Cart> cartList = (List<Cart>)session.getAttribute("allCartItems");
   List<Cart> validCartItems = (List<Cart>)session.getAttribute("validCartItems");
   List<Cart> invalidCartItems = (List<Cart>)session.getAttribute("invalidCartItems");   
%>
<html lang="en">
    <head>
        <title>Shopping Cart</title>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width,initial-scale=1.0">
        <meta name="format-detection" content="telephone=no">
        <meta name="apple-mobile-web-app-capable" content="yes">
        <meta name="author" content="">
        <meta name="keywords" content="">
        <meta name="description" content="">
        <%@ include file="/views/required/storeHeader.jsp"%>
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/checkout-styles.css">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet"
              integrity="sha384-4bw+/aepP/YC94hEpVNVgiZdgIC5+VKNBQNGCHeKRQN+PtmoHDEXuppvnDJzQIu9" crossorigin="anonymous">
    </head>
    <body>

        <div class="cart-container">
            <div class="container">
                <div class="row">
                    <div class="col-md-8">
                          <!-- Success Alert -->
                    <%
                        String successMessage = (String) session.getAttribute("successMessage");
                        if (successMessage != null) {
                    %>
                    <div class="alert alert-success alert-dismissible fade show" role="alert" id="successAlert">
                        <%= successMessage %>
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
                    </div>
                    <%
                        session.removeAttribute("errorMessage");
                        }
                    %>

                        <div class="cart-header">
                            <h2>Your Shopping Cart</h2>
                            <p class="text-muted">You have <%=cartList.size()%> items in your cart</p>

                            <!-- Add a separate container for stock messages -->
                            <div id="stock-message" class="alert alert-danger" style="display: none;"></div>

                            <% if (cartList != null && !cartList.isEmpty()) { %>
                            <div class="form-check mb-3">
                                <input type="checkbox" class="form-check-input" id="select-all">
                                <label class="form-check-label" for="select-all">Select All Items</label>
                            </div>
                            <% } %>
                        </div>

                        <!-- Cart Items -->
                        <% if (cartList != null && !cartList.isEmpty()) { %>
                        <div class="cart-headers row mb-3 px-4">
                            <div class="col-md-1 text-center"><strong>Select</strong></div>
                            <div class="col-md-2 text-center"><strong>Image</strong></div>
                            <div class="col-md-2"><strong>Product</strong></div>
                            <div class="col-md-2"><strong>Quantity</strong></div>
                            <div class="col-md-2 text-center"><strong>Price</strong></div>
                            <div class="col-md-2 text-center"><strong>Subtotal</strong></div>
                            <div class="col-md-1 text-center"><strong>Action</strong></div>
                        </div>
                        <%-- First show valid items --%>
                        <% for (Cart cartItem : validCartItems) { %>
                        <div class="cart-card">
                            <div class="card-body p-4">
                                <div class="row d-flex align-items-center">
                                    <div class="col-md-1 text-center">
                                        <input type="checkbox" class="form-check-input item-checkbox" 
                                               data-product-id="<%= cartItem.getProduct().getProductId() %>"
                                               style="width: 20px; height: 20px;">
                                    </div>
                                    <div class="col-md-2 text-center">
                                        <img src="${pageContext.request.contextPath}/<%=cartItem.getProduct().getProductImage()%>" alt="<%=cartItem.getProduct().getProductName()%>" style="max-width: 100px; max-height: 100px; border: 1px solid #ddd; border-radius: 4px;">
                                    </div>
                                    <div class="col-md-2">
                                        <h5 class="cart-item-title"><%= cartItem.getProduct().getProductName() %></h5>
                                        <p class="cart-item-meta"><%= cartItem.getProduct().getProductAuthor() %></p>
                                    </div>
                                    <div class="col-md-2">
                                        <div class="d-flex align-items-center">
                                            <button class="btn-quantity">
                                                <i class="fas fa-minus"></i>
                                            </button>
                                            <input class="form-control quantity-input mx-2" min="1" value="<%= cartItem.getQuantity() %>" 
                                                   type="number" data-product-id="<%= cartItem.getProduct().getProductId() %>"
                                                   style="display: block; width: 70px; text-align:center; border: 1px solid #ddd; background-color: white;">
                                            <button class="btn-quantity">
                                                <i class="fas fa-plus"></i>
                                            </button>
                                        </div>
                                    </div>
                                    <div class="col-md-2 text-center">
                                        <div class="item-price">RM<%= cartItem.getProduct().getProductPrice() %></div>
                                    </div>
                                    <div class="col-md-2 text-center">
                                        <div class="item-subtotal" data-product-id="<%= cartItem.getProduct().getProductId() %>">
                                            RM<%= cartItem.getProduct().getProductPrice().multiply(new java.math.BigDecimal(cartItem.getQuantity())) %>
                                        </div>
                                    </div>
                                    <div class="col-md-1 text-center">
                                        <form action="${pageContext.request.contextPath}/cart" method="post" class="d-inline">
                                            <input type="hidden" name="action" value="removeItem">
                                            <input type="hidden" name="productId" value="<%= cartItem.getProduct().getProductId() %>">
                                            <button type="submit" class="btn btn-link p-0 border-0" onclick="return confirm('Are you sure you want to remove this item from your cart?');">
                                                <i class="fas fa-trash text-danger"></i>
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <% } %>
                        <%-- Then show invalid items with warning style --%>
                        <% if (!invalidCartItems.isEmpty()) { %>
                        <div class="alert alert-warning mb-3">
                            <i class="fas fa-exclamation-triangle me-2"></i>
                            The following items exceed available stock. Please adjust quantities or remove it.
                        </div>

                        <% for (Cart cartItem : invalidCartItems) { %>
                        <div class="cart-card" style="border: 2px  red; background-color: #ffe6e6;">
                            <div class="card-body p-4">
                                <div class="row d-flex align-items-center">
                                    <div class="col-md-1 text-center">
                                        <input type="checkbox" class="form-check-input invalid-item-checkbox" disabled
                                               data-product-id="<%= cartItem.getProduct().getProductId() %>"
                                               style="width: 20px; height: 20px;">
                                    </div>

                                    <div class="col-md-2 text-center">
                                        <img src="${pageContext.request.contextPath}/<%=cartItem.getProduct().getProductImage()%>" alt="<%=cartItem.getProduct().getProductName()%>" style="max-width: 100px; max-height: 100px; border: 1px solid #ddd; border-radius: 4px;">
                                    </div>
                                    <div class="col-md-2">
                                        <h5 class="cart-item-title"><%= cartItem.getProduct().getProductName() %></h5>
                                        <p class="cart-item-meta"><%= cartItem.getProduct().getProductAuthor() %></p>
                                        <div class="text-danger small mt-1">
                                            <i class="fas fa-exclamation-circle"></i>
                                            <% if (cartItem.getProduct().getProductQuantity() == 0) { %>
                                            No stock available
                                            <% } else { %>
                                            Only <%= cartItem.getProduct().getProductQuantity() %> available
                                            <% } %>
                                        </div>
                                    </div>
                                    <div class="col-md-2">
                                        <div class="d-flex align-items-center">
                                            <input 
                                                 onchange="if (this.value <= <%= cartItem.getProduct().getProductQuantity() %>) {
                                                               window.location.href = '${pageContext.request.contextPath}/cart';
                                                           }"
                                                   class="form-control quantity-input mx-2"
                                                   min="1"
                                                   max="<%= cartItem.getProduct().getProductQuantity() %>"
                                                   value="<%= cartItem.getQuantity() %>"
                                                   data-product-id="<%= cartItem.getProduct().getProductId() %>"
                                                   style="width: 80px; border: 1px solid #ccc; background-color: white;">
                                        </div>
                                    </div>
                                    <div class="col-md-2 text-center">
                                        <div class="item-price">RM<%= cartItem.getProduct().getProductPrice() %></div>
                                    </div>
                                    <div class="col-md-2 text-center">
                                        <div class="item-subtotal" data-product-id="<%= cartItem.getProduct().getProductId() %>">
                                            RM<%= cartItem.getProduct().getProductPrice().multiply(new java.math.BigDecimal(cartItem.getQuantity())) %>
                                        </div>
                                    </div>
                                    <div class="col-md-1 text-center">
                                        <form action="${pageContext.request.contextPath}/cart" method="post" class="d-inline">
                                            <input type="hidden" name="action" value="removeItem">
                                            <input type="hidden" name="productId" value="<%= cartItem.getProduct().getProductId() %>">
                                            <button type="submit" class="btn btn-link p-0 border-0" onclick="return confirm('Are you sure you want to remove this item from your cart?');">
                                                <i class="fas fa-trash text-danger"></i>
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <% } %>
                        <% } %>
                        <% } else { %>
                        <!-- Empty Cart State -->
                        <div class="empty-cart">
                            <div class="empty-cart-icon">
                                <i class="fas fa-shopping-cart"></i>
                            </div>
                            <h3>Your cart is empty</h3>
                            <p class="text-muted">Looks like you haven't added anything to your cart yet.</p>
                            <a href="${pageContext.request.contextPath}/index" class="btn btn-action mt-3">Start Shopping</a>
                        </div>
                        <% } %>

                        <% if (cartList != null && !cartList.isEmpty()) { %>
                        <div class="mt-4 mb-4 d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/index" 
                               class="btn btn-secondary-action" >        
                                <i class="fas fa-arrow-left"></i>
                                Continue Shopping
                            </a>
                            <form action="${pageContext.request.contextPath}/cart?action=clearCart" method="post" style="display:inline;">
                                <input type="hidden" name="action" value="clearCart">
                                <button type="submit" class="btn btn-outline-danger" onclick="return confirm('Are you sure you want to clear all items from your cart?');">
                                    <i class="fas fa-trash me-2"></i> Clear Cart
                                </button>
                            </form>
                        </div>
                        <% } %>
                    </div>

                    <% if (cartList != null && !cartList.isEmpty()) { %>
                    <div class="col-md-4">
                        <!-- Sticky Sidebar Container -->
                        <div class="sticky-sidebar">
                            <!-- Order Summary Section -->
                            <div class="summary-box">
                                <h4 class="mb-3">Order Summary</h4>

                                <div class="summary-item">
                                    <span>Subtotal (<%= cartList.size() %> items)</span>
                                    <span id="subtotal">RM<%= session.getAttribute("subtotal") != null ? session.getAttribute("subtotal") : "0.00" %></span>
                                </div>

                                <div class="summary-item">
                                    <span>Discount</span>
                                    <span id="discount">RM<%= session.getAttribute("discountAmount") != null ? session.getAttribute("discountAmount") : "0.00" %></span>
                                </div>

                                <div class="summary-item summary-total">
                                    <span>Total</span>
                                    <span id="total">RM<%= session.getAttribute("total") != null ? session.getAttribute("total") : "0.00" %></span>
                                </div>

                                <form id="checkout-form" method="POST" action="cart">
                                    <input type="hidden" name="action" value="checkout">
                                    <input type="hidden" id="selectedProductsInput" name="selectedProducts" value="">
                                    <button type="submit" class="btn-secondary-action w-100 mt-4" id="checkout-btn">
                                        Proceed to Checkout <i class="fas fa-arrow-right ms-2"></i>
                                    </button>
                                </form>

                                <p class="text-muted mt-2 text-center">Only selected items will be processed</p>
                            </div>

                            <!-- Discount Code Section -->
                            <div class="discount-box">
                                <h4 class="mb-3">Apply Discount Code</h4>
                                <form action="${pageContext.request.contextPath}/cart" method="post" id="discount-form">
                                    <input type="hidden" name="action" value="applyDiscount">
                                    <input type="hidden" id="selected-products-for-discount" name="selectedProducts" value="">
                                    <div class="input-group mb-3">
                                        <input type="text" class="form-control" id="discount-code" name="discountCode" 
                                               placeholder="Enter code" 
                                               <%= session.getAttribute("discountCode") != null ? "readonly" : "" %> 
                                               value="<%= session.getAttribute("discountCode") != null ? session.getAttribute("discountCode") : "" %>">
                                        <% if (session.getAttribute("discountCode") != null) { %>
                                        <button class="btn btn-outline-secondary" type="button" id="edit-discount-btn">
                                            <i class="fas fa-pencil-alt"></i>
                                        </button>
                                        <% } %>
                                        <button class="btn btn-action" type="submit" id="apply-discount-btn">Apply</button>
                                    </div>
                                </form>
                                <% 
                                    String discountMessage = (String) session.getAttribute("discountMessage");
                                    String messageType = (String) session.getAttribute("messageType");
                                    if (discountMessage != null) {
                                %>
                                <div class="text-center mt-2 text-<%= messageType %>"><%= discountMessage %></div>
                                <% } %>
                                <div id="discount-message" class="text-center mt-2" style="display: none;"></div>
                            </div>

                            <!-- Secure Checkout Info -->
                            <div class="d-flex align-items-center justify-content-center mt-4">
                                <i class="fas fa-lock me-2 text-secondary"></i>
                                <span class="text-secondary">Secure Checkout</span>
                            </div>
                        </div>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                const quantityInputs = document.querySelectorAll('.quantity-input');
                const itemCheckboxes = document.querySelectorAll('.item-checkbox');
                const selectAllCheckbox = document.getElementById('select-all');
                const checkoutBtn = document.getElementById('checkout-btn');

                // Initialize apply discount button state
                const applyDiscountBtn = document.getElementById('apply-discount-btn');
                if (applyDiscountBtn) {
                    const subtotalElement = document.getElementById('subtotal');
                    if (subtotalElement) {
                        const subtotalText = subtotalElement.textContent.trim();
                        const subtotal = parseFloat(subtotalText.replace('RM', '')) || 0;

                        if (subtotal <= 0) {
                            applyDiscountBtn.disabled = true;
                            applyDiscountBtn.classList.add('btn-secondary');
                            applyDiscountBtn.classList.remove('btn-action');
                        }
                    }
                }

                // Store original values when page loads
                quantityInputs.forEach(input => {
                    input.setAttribute('data-original-value', input.value);
                });

                initializeCartCalculations();

                calculateTotal();

                if (selectAllCheckbox) {
                    selectAllCheckbox.addEventListener('change', function () {
                        const isChecked = this.checked;

                        itemCheckboxes.forEach(checkbox => {
                            checkbox.checked = isChecked;
                        });

                        calculateTotal();
                    });
                }
                itemCheckboxes.forEach(checkbox => {
                    checkbox.addEventListener('change', function () {
                        calculateTotal();

                        if (selectAllCheckbox) {
                            const allChecked = Array.from(itemCheckboxes).every(cb => cb.checked);
                            selectAllCheckbox.checked = allChecked;
                        }
                    });
                });

                if (checkoutBtn) {
                    checkoutBtn.addEventListener('click', function (e) {
                        const selectedProductIds = Array.from(itemCheckboxes)
                                .filter(checkbox => checkbox.checked)
                                .map(checkbox => checkbox.getAttribute('data-product-id'));

                        if (selectedProductIds.length === 0) {
                            alert('Please select at least one item to checkout.');
                            e.preventDefault();
                            return;
                        }

                        document.getElementById('selectedProductsInput').value = selectedProductIds.join(',');
                    });
                }

                quantityInputs.forEach(input => {
                    const row = input.closest('.row');
                    const productId = input.getAttribute('data-product-id');
                    const price = row.querySelector('.item-price').textContent;
                    input.addEventListener('change', function () {
                        if (this.value < 1) {
                            this.value = 1;
                        }
                        updateCartItem(this);
                    });

                    input.addEventListener('input', function () {
                        if (this.value > 0) {
                            updateCartItem(this);
                        }
                    });
                });

                document.querySelectorAll('.btn-quantity:first-child').forEach(button => {
                    button.addEventListener('click', function () {
                        const input = this.parentNode.querySelector('input');
                        if (input.value > 1) {
                            input.value = parseInt(input.value) - 1;
                            updateCartItem(input);
                        }
                    });
                });

                document.querySelectorAll('.btn-quantity:last-child').forEach(button => {
                    button.addEventListener('click', function () {
                        const input = this.parentNode.querySelector('input');
                        input.value = parseInt(input.value) + 1;
                        updateCartItem(input);
                    });
                });

                function initializeCartCalculations() {
                    document.querySelectorAll('.quantity-input').forEach(input => {
                        calculateSubtotal(input.closest('.row'));
                    });

                    calculateTotal();
                }

                function updateCartItem(input) {
                    const productId = input.getAttribute('data-product-id');
                    const quantity = input.value;

                    // Save original value in case we need to revert
                    const originalValue = input.getAttribute('data-original-value') || input.defaultValue;

                    // First, update the UI to show the new subtotal
                    calculateSubtotal(input.closest('.row'));
                    calculateTotal();

                    // Then send the update to the server
                    updateCartItemQuantity(productId, quantity, input, originalValue);
                }

                function calculateSubtotal(row) {
                    const quantity = parseInt(row.querySelector('.quantity-input').value) || 0;
                    const priceText = row.querySelector('.item-price').textContent.trim();
                    const price = parseFloat(priceText.replace('RM', '')) || 0;

                    const subtotal = quantity * price;
                    const subtotalElement = row.querySelector('.item-subtotal');
                    if (subtotalElement) {
                        subtotalElement.textContent = 'RM' + subtotal.toFixed(2);

                        subtotalElement.style.transition = 'background-color 0.5s ease';
                        subtotalElement.style.backgroundColor = '#ffffcc';
                        setTimeout(() => {
                            subtotalElement.style.backgroundColor = 'transparent';
                        }, 500);
                    }

                    calculateTotal();
                }

                function calculateTotal() {
                    let subtotal = 0;
                    let selectedIds = [];

                    const cartItems = document.querySelectorAll('.cart-card');

                    cartItems.forEach(item => {
                        const checkbox = item.querySelector('.item-checkbox');
                        if (!checkbox || !checkbox.checked) {
                            return;
                        }

                        selectedIds.push(checkbox.getAttribute('data-product-id'));

                        const subtotalElement = item.querySelector('.item-subtotal');
                        if (subtotalElement) {
                            const itemSubtotalText = subtotalElement.textContent.trim();
                            const itemSubtotal = parseFloat(itemSubtotalText.replace('RM', '')) || 0;
                            subtotal += itemSubtotal;
                        }
                    });

                    document.getElementById('selected-products-for-discount').value = selectedIds.join(',');
                    document.getElementById('selectedProductsInput').value = selectedIds.join(',');

                    const discountElement = document.getElementById('discount');
                    let discount = 0;

                    // Only apply discount if subtotal is greater than zero
                    if (subtotal > 0) {
                        const discountText = discountElement.textContent.trim();
                        discount = parseFloat(discountText.replace('RM', '')) || 0;
                    } else {
                        // Reset discount to zero when subtotal is zero
                        discount = 0;
                        discountElement.textContent = 'RM0.00';

                        // Remove discount code from session when subtotal is zero
                        const xhr = new XMLHttpRequest();
                        xhr.open('POST', '${pageContext.request.contextPath}/cart', true);
                        xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
                        xhr.onreadystatechange = function () {
                            if (xhr.readyState === 4 && xhr.status === 200) {
                                try {
                                    const response = JSON.parse(xhr.responseText);
                                    if (response.success) {
                                        console.log('Discount code removed from session');
                                    }
                                } catch (e) {
                                    console.error('Error parsing response:', e);
                                }
                            }
                        };
                        xhr.send('action=removeDiscount');

                        // Clear discount code field and show edit button if exists
                        const discountCodeInput = document.getElementById('discount-code');
                        if (discountCodeInput) {
                            discountCodeInput.value = '';
                            discountCodeInput.readOnly = false;
                        }

                        const editDiscountBtn = document.getElementById('edit-discount-btn');
                        if (editDiscountBtn) {
                            editDiscountBtn.style.display = 'none';
                        }
                    }

                    const total = subtotal - discount;

                    const subtotalElement = document.getElementById('subtotal');
                    const totalElement = document.getElementById('total');

                    // Disable apply discount button when subtotal is zero
                    const applyDiscountBtn = document.getElementById('apply-discount-btn');
                    if (applyDiscountBtn) {
                        if (subtotal <= 0) {
                            applyDiscountBtn.disabled = true;
                            applyDiscountBtn.classList.add('btn-secondary');
                            applyDiscountBtn.classList.remove('btn-action');
                        } else {
                            applyDiscountBtn.disabled = false;
                            applyDiscountBtn.classList.add('btn-action');
                            applyDiscountBtn.classList.remove('btn-secondary');
                        }
                    }

                    if (subtotalElement && totalElement) {
                        subtotalElement.textContent = 'RM' + subtotal.toFixed(2);
                        totalElement.textContent = 'RM' + total.toFixed(2);

                        [subtotalElement, discountElement, totalElement].forEach(el => {
                            el.style.transition = 'background-color 0.5s ease';
                            el.style.backgroundColor = '#ffffcc';
                            setTimeout(() => {
                                el.style.backgroundColor = 'transparent';
                            }, 500);
                        });
                    } else {
                        console.error('Summary elements not found');
                    }

                    console.log('Total calculation: ', {subtotal, discount, total});

                    return {
                        subtotal: subtotal,
                        discount: discount,
                        total: total
                    };
                }

                function updateCartItemQuantity(productId, quantity, inputElement, originalValue) {
                    const xhr = new XMLHttpRequest();
                    xhr.open('POST', '<%=request.getContextPath()%>/cart', true);
                    xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
                    xhr.onreadystatechange = function () {
                        if (xhr.readyState === 4) {
                            if (xhr.status === 200) {
                                try {
                                    const response = JSON.parse(xhr.responseText);
                                    if (!response.success) {
                                        // Show error message in the stock message container
                                        showStockMessage(response.message);

                                        // Revert to original value
                                        if (inputElement) {
                                            inputElement.value = originalValue;
                                            // Recalculate subtotal with original value
                                            calculateSubtotal(inputElement.closest('.row'));
                                            calculateTotal();
                                        }
                                    } else {
                                        // Hide stock message if successful
                                        hideStockMessage();

                                        // Store current value as original for future reverts
                                        if (inputElement) {
                                            inputElement.setAttribute('data-original-value', quantity);
                                        }
                                    }
                                } catch (e) {
                                    console.error('Error parsing response:', e);
                                }
                            }
                        }
                    };
                    xhr.send('action=updateQuantity&productId=' + productId + '&quantity=' + quantity);
                }

                document.getElementById('apply-discount-btn').addEventListener('click', function () {
                    const discountCode = document.getElementById('discount-code').value.trim();
                    const discountMessage = document.getElementById('discount-message');

                    if (!discountCode) {
                        showDiscountMessage('Please enter a discount code', 'danger');
                        return;
                    }

                    const currentDiscountCode = '<%= session.getAttribute("discountCode") %>';
                    if (discountCode === currentDiscountCode) {
                        showDiscountMessage('This discount code is already applied', 'warning');
                        return;
                    }

                    showDiscountMessage('Validating discount code...', 'info');

                    const xhr = new XMLHttpRequest();
                    xhr.open('POST', '${pageContext.request.contextPath}/cart', true);
                    xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
                    xhr.onreadystatechange = function () {
                        if (xhr.readyState === 4) {
                            if (xhr.status === 200) {
                                try {
                                    const response = JSON.parse(xhr.responseText);

                                    if (response.success) {
                                        document.getElementById('discount').textContent = 'RM' + response.discountAmount;
                                        document.getElementById('total').textContent = 'RM' + response.total;

                                        showDiscountMessage(response.message, 'success');
                                    } else {
                                        showDiscountMessage(response.message, 'danger');
                                    }
                                } catch (e) {
                                    console.error('Error parsing response:', e);
                                    showDiscountMessage('Error processing discount code', 'danger');
                                }
                            } else {
                                showDiscountMessage('Error processing request', 'danger');
                            }
                        }
                    };
                    xhr.send('action=validateDiscountAjax&discountCode=' + encodeURIComponent(discountCode));
                });

                function showDiscountMessage(message, type) {
                    const messageDiv = document.getElementById('discount-message');
                    messageDiv.textContent = message;
                    messageDiv.className = 'text-center mt-2 text-' + type;
                    messageDiv.style.display = 'block';

                    if (type === 'success' || type === 'info') {
                        setTimeout(function () {
                            messageDiv.style.display = 'none';
                        }, 5000);
                    }
                }

                // Handle edit discount code button
                const editDiscountBtn = document.getElementById('edit-discount-btn');
                if (editDiscountBtn) {
                    editDiscountBtn.addEventListener('click', function () {
                        const discountCodeInput = document.getElementById('discount-code');
                        discountCodeInput.readOnly = false;
                        discountCodeInput.focus();
                        discountCodeInput.select();
                        // Hide edit button when editing
                        this.style.display = 'none';
                    });
                }

                // Reset discount code input when the form is submitted after editing
                const discountForm = document.getElementById('discount-form');
                if (discountForm) {
                    discountForm.addEventListener('submit', function () {
                        const discountCodeInput = document.getElementById('discount-code');
                        // Make sure the input is not read-only when submitting
                        discountCodeInput.readOnly = false;
                    });
                }

                // Add new functions to show/hide stock messages
                function showStockMessage(message) {
                    const messageDiv = document.getElementById('stock-message');
                    messageDiv.textContent = message;
                    messageDiv.style.display = 'block';

                    // Auto-hide after 5 seconds
                    setTimeout(function () {
                        hideStockMessage();
                    }, 5000);
                }

                function hideStockMessage() {
                    const messageDiv = document.getElementById('stock-message');
                    messageDiv.style.display = 'none';
                }
            });

            function restoreSelectedProducts() {
                const selectedProductsStr = '<%= session.getAttribute("selectedProductIds") %>';
                if (selectedProductsStr && selectedProductsStr !== 'null') {
                    const selectedProductIds = selectedProductsStr.split(',');

                    document.querySelectorAll('.item-checkbox').forEach(checkbox => {
                        const productId = checkbox.getAttribute('data-product-id');
                        if (selectedProductIds.includes(productId)) {
                            checkbox.checked = true;
                        }
                    });

                    calculateTotal();

                    const allChecked = Array.from(document.querySelectorAll('.item-checkbox')).every(cb => cb.checked);
                    if (document.getElementById('select-all')) {
                        document.getElementById('select-all').checked = allChecked;
                    }
                }
            }
            restoreSelectedProducts();
        </script>
        <%@ include file="/views/required/storeFooter.jsp"%>
    </body>
</html>