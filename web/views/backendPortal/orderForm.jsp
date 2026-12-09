<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.entity.Orders"%>
<%@page import="model.entity.Product"%>
<%@page import="model.entity.OrderDetails"%>
<%@page import="java.util.List"%>
<%@page import="java.math.BigDecimal"%>

<!DOCTYPE html>
<% 
    String optional = (String) request.getAttribute("optional"); 
    Orders order = (Orders) request.getAttribute("order");
    List<Product> products = (List<Product>) request.getAttribute("productList");
    
    String customerId = "";
    String paymentMethod = "Select Method";
    BigDecimal totalAmount = BigDecimal.ZERO;
    BigDecimal discountAmount = BigDecimal.ZERO;
    BigDecimal shippingFee = new BigDecimal("25.00"); // Default shipping fee to 25.00
    String status = "edit".equals(optional) ? "Select Status" : "Pending"; // Default to Pending for add mode
    String remark = "";
    String address = "";
    String postcode = "";
    String city = "";
    String state = "Select state";
    
    HttpSession sess = request.getSession();
    
    if (sess.getAttribute("form_customer_id") != null) {
        customerId = (String) sess.getAttribute("form_customer_id");
    } else if (order != null) {
        customerId = String.valueOf(order.getCustomerId().getCustomerId());
    }
    
    if (sess.getAttribute("form_payment_method") != null) {
        paymentMethod = (String) sess.getAttribute("form_payment_method");
    } else if (order != null) {
        paymentMethod = order.getPaymentMethod();
    }
    
    if (sess.getAttribute("form_shipping_address") != null) {
        address = (String) sess.getAttribute("form_shipping_address");
    } else if (order != null) {
        address = order.getAddressPart();
    }
    
    if (sess.getAttribute("form_postcode") != null) {
        postcode = (String) sess.getAttribute("form_postcode");
    } else if (order != null) {
        postcode = order.getPostcode();
    }
    
    if (sess.getAttribute("form_city") != null) {
        city = (String) sess.getAttribute("form_city");
    } else if (order != null) {
        city = order.getCity();
    }
    
    if (sess.getAttribute("form_state") != null) {
        state = (String) sess.getAttribute("form_state");
    } else if (order != null) {
        state = order.getState();
    }
    
    if (sess.getAttribute("form_status") != null) {
        status = (String) sess.getAttribute("form_status");
    } else if (order != null) {
        status = order.getStatus();
    } else if (!"edit".equals(optional)) {
        status = "Pending"; // Always default to Pending for add mode
    }
    
    if (sess.getAttribute("form_remark") != null) {
        remark = (String) sess.getAttribute("form_remark");
    } else if (order != null) {
        remark = order.getRemark();
    }
    
    if (sess.getAttribute("form_total_amount") != null) {
        totalAmount = new BigDecimal(sess.getAttribute("form_total_amount").toString());
    } else if (order != null) {
        totalAmount = order.getTotalAmount();
    }
    
    if (sess.getAttribute("form_discount_amount") != null) {
        discountAmount = new BigDecimal(sess.getAttribute("form_discount_amount").toString());
    } else if (order != null) {
        discountAmount = order.getDiscountAmount();
    }
    
    if (sess.getAttribute("form_shipping_fee") != null) {
        shippingFee = new BigDecimal(sess.getAttribute("form_shipping_fee").toString());
    } else if (order != null) {
        shippingFee = order.getShippingFee();
    }
    
    List<OrderDetails> orderDetailsList = (List<OrderDetails>) request.getAttribute("orderDetailsList");
    
    String[] sessionProductIds = (String[]) sess.getAttribute("form_product_ids");
    String[] sessionQuantities = (String[]) sess.getAttribute("form_quantities");
    String[] sessionSubtotals = (String[]) sess.getAttribute("form_subtotals");
    
    // Check if the current order is in Pending status
    boolean isPending = "edit".equals(optional) && "Pending".equals(status);
    boolean isEdit = "edit".equals(optional);
%>

<html>
    <head>
        <style>
            input[readonly] {
                background-color: #e9ecef !important;
                cursor: not-allowed;
            }

            select[disabled] {
                background-color: #e9ecef !important;
                cursor: not-allowed;
            }
        </style>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title><%= "edit".equals(optional) ? "Edit Order" : "Add Order" %></title>
        <%@ include file="/views/required/header.jsp"%>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <main class="col-md-12 col-lg-10 offset-md-2 offset-lg-2 p-4" id="main-content">
                    <% if ("edit".equals(optional)) { %>
                    <h2 class="mb-4">Edit Order</h2>
                    <% } else { %>
                    <h2 class="mb-4">Add New Order</h2>
                    <% } %>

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

                    <% if (isPending) { %>
                    <div class="alert alert-success">
                        <i class="fa fa-info-circle me-2"></i> This order is pending. You can modify address, remark and status.
                    </div>
                    <% } else if ("edit".equals(optional) && !isPending) { %>
                    <div class="alert alert-success">
                        <i class="fa fa-info-circle me-2"></i> This order is <%= status %>. All fields are read-only.
                    </div>
                    <% } %>

                    <div class="card mb-4 content-inner">
                        <div class="card-header">
                            <h4>Order Information</h4>
                        </div>

                        <div class="card-body">
                            <form action="<%=request.getContextPath()%><%= "edit".equals(optional) ? "/cms/order?action=edit" : "/cms/order?action=add" %>"  method="post">
                                <% if ("edit".equals(optional)) { %>
                                <input type="hidden" name="orderId" value="<%=order.getOrderId()%>">
                                <% } %>

                                <div class="mb-3 row">
                                    <label for="orderId" class="col-sm-2 col-form-label">Order ID</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="orderId" 
                                               value="<%= "edit".equals(optional) ? order.getOrderId() : request.getAttribute("nextOrderId")%>" 
                                               readonly>
                                    </div>
                                </div>

                                <!-- Customer ID -->
                                <div class="mb-3 row">
                                    <label for="customerId" class="col-sm-2 col-form-label">Customer ID</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="customerId" name="customer_id" 
                                               value="<%=customerId%>" 
                                               <%= isEdit ? "readonly" : "" %>>
                                    </div>
                                </div>

                                <!-- Payment Method -->
                                <div class="mb-3 row">
                                    <label for="paymentMethod" class="col-sm-2 col-form-label">Payment Method</label>
                                    <div class="col-sm-10">
                                        <select class="form-control" id="paymentMethod" name="payment_method" 
                                                <%= isEdit ? "disabled" : "" %> required>
                                            <% if (isEdit) { %>
                                            <option value="<%= paymentMethod %>" selected><%= paymentMethod %></option>
                                            <% } else { %>
                                            <option value="" disabled <%= "Select Method".equals(paymentMethod) ? "selected" : "" %>>Select Method</option>
                                            <option value="E-Wallets" <%= "E-Wallets".equals(paymentMethod) ? "selected" : "" %>>E-Wallets</option>
                                            <option value="Online Banking" <%= "Online Banking".equals(paymentMethod) ? "selected" : "" %>>Online Banking</option>
                                            <option value="Debit & Credit Cards" <%= "Debit & Credit Cards".equals(paymentMethod) ? "selected" : "" %>>Debit & Credit Cards</option>
                                            <option value="Cash On Delivery" <%= "Cash On Delivery".equals(paymentMethod) ? "selected" : "" %>>Cash On Delivery</option>
                                            <% } %>
                                        </select>

                                        <% if (isEdit){ %>
                                        <input type="hidden" name="payment_method" value="<%=paymentMethod%>">
                                        <% } %>
                                    </div>
                                </div>

                                <div class="mb-3 row">
                                    <label for="shippingAddress" class="col-sm-2 col-form-label">Address</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="shippingAddress" name="shipping_address" 
                                               value="<%=address%>" <%= isEdit && !isPending ? "readonly" : "" %> required>
                                    </div>
                                </div>

                                <div class="mb-3 row">
                                    <label for="postcode" class="col-sm-2 col-form-label">Postcode</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="postcode" name="postcode" 
                                               maxlength="5" value="<%=postcode%>" <%= isEdit && !isPending ? "readonly" : "" %> required>
                                    </div>
                                </div>

                                <div class="mb-3 row">
                                    <label for="city" class="col-sm-2 col-form-label">City</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="city" name="city" 
                                               maxlength="20" value="<%=city%>" <%= isEdit && !isPending ? "readonly" : "" %> required>
                                    </div>
                                </div>

                                <div class="mb-3 row">
                                    <label for="state" class="col-sm-2 col-form-label">State</label>
                                    <div class="col-sm-10">
                                        <select class="form-control" id="state" name="state"
                                                <%= isEdit && !isPending ? "disabled" : "" %> required>
                                            <option value="" disabled <%= (state == null || state.equals("Select state")) ? "selected" : "" %>>-- Select state --</option>
                                            <option value="Johor" <%= "Johor".equals(state) ? "selected" : "" %>>Johor</option>
                                            <option value="Kedah" <%= "Kedah".equals(state) ? "selected" : "" %>>Kedah</option>
                                            <option value="Kelantan" <%= "Kelantan".equals(state) ? "selected" : "" %>>Kelantan</option>
                                            <option value="Melaka" <%= "Melaka".equals(state) ? "selected" : "" %>>Melaka</option>
                                            <option value="Negeri Sembilan" <%= "Negeri Sembilan".equals(state) ? "selected" : "" %>>Negeri Sembilan</option>
                                            <option value="Pahang" <%= "Pahang".equals(state) ? "selected" : "" %>>Pahang</option>
                                            <option value="Penang" <%= "Penang".equals(state) ? "selected" : "" %>>Penang</option>
                                            <option value="Perak" <%= "Perak".equals(state) ? "selected" : "" %>>Perak</option>
                                            <option value="Perlis" <%= "Perlis".equals(state) ? "selected" : "" %>>Perlis</option>
                                            <option value="Sabah" <%= "Sabah".equals(state) ? "selected" : "" %>>Sabah</option>
                                            <option value="Sarawak" <%= "Sarawak".equals(state) ? "selected" : "" %>>Sarawak</option>
                                            <option value="Selangor" <%= "Selangor".equals(state) ? "selected" : "" %>>Selangor</option>
                                            <option value="Terengganu" <%= "Terengganu".equals(state) ? "selected" : "" %>>Terengganu</option>
                                            <option value="Wilayah Persekutuan" <%= "Wilayah Persekutuan".equals(state) ? "selected" : "" %>>Wilayah Persekutuan</option>
                                        </select>
                                        <% if (isEdit && !isPending) { %>
                                        <input type="hidden" name="state" value="<%=state%>">
                                        <% } %>
                                    </div>
                                </div>

                                <!-- Order Status -->
                                <div class="mb-3 row">
                                    <label for="status" class="col-sm-2 col-form-label">Order Status</label>
                                    <div class="col-sm-10">
                                        <% if ("edit".equals(optional)) { %>
                                        <% if (!isPending) { %>
                                        <input type="text" class="form-control" id="status" name="status" 
                                               value="<%=status%>" readonly>
                                        <% } else { %>
                                        <select class="form-control" id="status" name="status">
                                            <option selected><%=status%></option>
                                            <%
                                                        if (!"Pending".equals(status)) { %>
                                            <option value="Pending">Pending</option>
                                            <%  }
                                                        if (!"Delivered".equals(status)) { %>
                                            <option value="Delivered">Delivered</option>
                                            <%  }
                                                        if (!"Cancelled".equals(status)) { %>
                                            <option value="Cancelled">Cancelled</option>
                                            <%  }
                                            %>
                                        </select>
                                        <% } %>
                                        <% } else { %>
                                        <input type="text" class="form-control" id="status" name="status" 
                                               value="Pending" readonly>
                                        <% } %>
                                    </div>
                                </div>

                                <!-- Order Remark -->
                                <div class="mb-3 row">
                                    <label for="remark" class="col-sm-2 col-form-label">Remark</label>
                                    <div class="col-sm-10">
                                        <input type="text" class="form-control" id="remark" name="remark" 
                                               value="<%=remark%>" <%= isEdit && !isPending ? "readonly" : "" %>>
                                    </div>
                                </div>
                                <hr>

                                <!-- Order Details -->
                                <div class="card mb-4">
                                    <div class="card-header">
                                        <h5 class="mb-0">Order Details</h5>
                                    </div>
                                    <div class="card-body">
                                        <div id="orderDetailsContainer">
                                            <!-- Column Headers -->
                                            <div class="row mb-2">
                                                <div class="col-md-4">
                                                    <label>Product Name</label>
                                                </div>
                                                <div class="col-md-3">
                                                    <label>Quantity</label>
                                                </div>
                                                <div class="col-md-3">
                                                    <label>Subtotal</label>
                                                </div>
                                                <%if(!("edit".equals(optional))){%>
                                                <div class="col-md-2">
                                                    <label>Action</label>
                                                </div>
                                                <%}%>
                                            </div>

                                            <!-- Error message for products -->
                                            <div class="alert alert-danger d-none" id="productError">
                                                Please add at least one product
                                            </div>

                                            <% 
                                            if (sessionProductIds != null && sessionProductIds.length > 0) {
                                                for (int i = 0; i < sessionProductIds.length; i++) {
                                                    if (sessionProductIds[i] == null || sessionProductIds[i].trim().isEmpty()) {
                                                        continue;
                                                    }
                                                    
                                                    int productId = Integer.parseInt(sessionProductIds[i]);
                                                    String quantity = (sessionQuantities != null && i < sessionQuantities.length) ? sessionQuantities[i] : "1";
                                                    
                                                    String productPrice = "0.00";
                                                    String productName = "";
                                                    for (Product product : products) {
                                                        if (product.getProductId().equals(productId)) {
                                                            productPrice = product.getProductPrice().toString();
                                                            productName = product.getProductName();
                                                            break;
                                                        }
                                                    }
                                                    
                                                    // Calculate the subtotal based on quantity and price
                                                    BigDecimal bdQuantity = new BigDecimal(quantity);
                                                    BigDecimal bdPrice = new BigDecimal(productPrice);
                                                    String subtotal = bdQuantity.multiply(bdPrice).toString();
                                            %>
                                            <div class="order-detail row mb-2">
                                                <div class="col-md-4">
                                                    <input type="text" class="form-control product-name" 
                                                           name="product_name[]" 
                                                           value="<%=productName %>"
                                                           data-price="<%= productPrice %>"
                                                           readonly>
                                                    <input type="hidden" name="product_id[]" 
                                                           value="<%= productId %>">
                                                </div>
                                                <div class="col-md-3">
                                                    <input type="number" class="form-control quantity" name="quantity[]" 
                                                           value="<%= quantity %>" min="1" <%= isEdit ? "readonly" : "" %> required>
                                                </div>
                                                <div class="col-md-3">
                                                    <input type="text" class="form-control subtotal" name="subtotal[]" 
                                                           value="<%= subtotal %>" readonly>
                                                </div>
                                                <% if (!("edit".equals(optional))) { %>
                                                <div class="col-md-2 d-flex align-items-end">
                                                    <button type="button" class="btn btn-danger" onclick="removeProduct(this)">Remove</button>
                                                </div>
                                                <% } %>
                                            </div>
                                            <% 
                                                }
                                            } else if ("edit".equals(optional) && orderDetailsList != null && !orderDetailsList.isEmpty()) { 
                                                for (OrderDetails orderDetail : orderDetailsList) { 
                                            %>
                                            <div class="order-detail row mb-2">
                                                <div class="col-md-4">
                                                    <input type="text" class="form-control product-name" 
                                                           name="product_name[]" 
                                                           value="<%= orderDetail.getProductId().getProductName() %>"
                                                           data-price="<%= orderDetail.getProductId().getProductPrice() %>"
                                                           readonly>
                                                    <input type="hidden" name="product_id[]" 
                                                           value="<%= orderDetail.getProductId().getProductId() %>">
                                                </div>
                                                <div class="col-md-3">
                                                    <input type="number" class="form-control quantity" name="quantity[]" 
                                                           value="<%= orderDetail.getQuantity() %>" min="1" readonly >
                                                </div>
                                                <div class="col-md-3">
                                                    <input type="text" class="form-control subtotal" name="subtotal[]" 
                                                           value="<%= orderDetail.getSubtotal() %>" readonly>
                                                </div>

                                            </div>
                                            <%  } } %>

                                            <!-- Template for new row -->
                                            <div class="order-detail row mb-2 d-none" id="rowTemplate">
                                                <div class="col-md-4">
                                                    <select class="form-control product-name" name="product_id[]">
                                                        <option value="">Select a product</option>
                                                        <% if (products != null) {
                                                            for (Product product : products) { %>
                                                        <option value="<%= product.getProductId()%>"  data-price="<%= product.getProductPrice()%>">                                                          
                                                            <%= product.getProductName() %>
                                                        </option>
                                                        <% } } %>
                                                    </select>                                                 
                                                </div>
                                                <div class="col-md-3">
                                                    <input type="number" class="form-control quantity" name="quantity[]" min="1" value="1">
                                                </div>
                                                <div class="col-md-3">
                                                    <input type="text" class="form-control subtotal" name="subtotal[]" readonly >
                                                </div>
                                                <div class="col-md-2 d-flex align-items-end">
                                                    <button type="button" class="btn btn-danger" onclick="removeProduct(this)">Remove</button>
                                                </div>
                                            </div>



                                            <%if(!("edit".equals(optional))){%>
                                            <div class="row mt-3">
                                                <div class="col-12">
                                                    <button type="button" class="btn btn-success" onclick="addProductRow()">Add Product</button>
                                                </div>
                                            </div>
                                            <%}%>
                                        </div>
                                    </div>
                                </div>

                                <hr>

                                <!-- Order Summary -->
                                <h4>Order Summary</h4>
                                <div class="mb-3">
                                    <label>Total Amount</label>
                                    <input type="text" class="form-control" id="totalAmount" name="total_amount" value="<%=totalAmount%>" readonly>
                                </div>

                                <div class="mb-3">
                                    <label>Shipping Fee</label>
                                    <input type="text" class="form-control" id="shippingFee" name="shipping_fee" 
                                           value="<%=shippingFee%>" readonly>
                                </div>

                                <div class="mb-3">
                                    <label>Discount Amount</label>
                                    <input type="number" class="form-control" id="discountAmount" name="discount_amount" 
                                           value="<%=discountAmount%>" min="0" step="0.01" <%= isEdit ? "readonly" : "" %>>
                                </div>

                                <div class="mb-3">
                                    <label>Final Total</label>
                                    <input type="text" class="form-control" id="finalTotal" name="final_total" value="<%=totalAmount%>" readonly>
                                </div>

                                <div class="row">
                                    <div class="col-12 text-end">
                                        <a href="order?action=list" class="btn btn-secondary me-2">
                                            <i class="fa fa-times me-2"></i>Back
                                        </a>
                                        <button type="submit" class="btn btn-primary" <%= isEdit && !isPending ? "disabled" : "" %>>
                                            <%= "edit".equals(optional) ? "Update Order" : "Add Order" %>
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
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            // Add change event listener to all product selects
            document.querySelectorAll('select.product-name').forEach(select => {
                select.addEventListener('change', function () {
                    const selectedOption = this.options[this.selectedIndex];
                    const row = this.closest('.order-detail');
                    calculateSubtotal(row);
                });
            });

            // Add input event listener to all quantity inputs
            document.querySelectorAll('.quantity').forEach(input => {
                input.addEventListener('input', function () {
                    calculateSubtotal(this.closest('.order-detail'));
                });
            });

            // Add input event listener for discount amount
            document.getElementById('discountAmount').addEventListener('input', calculateTotal);

            // Initial calculation
            calculateTotal();
        });

        function addProductRow() {
            const container = document.getElementById('orderDetailsContainer');
            const template = document.getElementById('rowTemplate');
            const newRow = template.cloneNode(true);

            newRow.classList.remove('d-none');
            newRow.removeAttribute('id');

            const quantityInput = newRow.querySelector('.quantity');
            quantityInput.value = 1; // default value
            quantityInput.setAttribute('min', '1');
            quantityInput.setAttribute('required', 'required');

            quantityInput.addEventListener('input', function () {
                calculateSubtotal(this.closest('.order-detail'));
            });

            const select = newRow.querySelector('.product-name');
            select.addEventListener('change', function () {
                const selectedOption = this.options[this.selectedIndex];
                const row = this.closest('.order-detail');
                calculateSubtotal(row);
            });

            const addButtonRow = container.querySelector('.row.mt-3');
            container.insertBefore(newRow, addButtonRow);
        }

        function removeProduct(button) {
            const row = button.closest('.order-detail');
            row.remove();
            calculateTotal();
        }

        function calculateSubtotal(row) {
            const quantity = parseFloat(row.querySelector('.quantity').value) || 0;
            let price = 0;

            const productElement = row.querySelector('.product-name');
            if (productElement.tagName === 'INPUT') {
                price = parseFloat(productElement.dataset.price) || 0;
            } else {
                const selectedOption = productElement.options[productElement.selectedIndex];
                price = parseFloat(selectedOption.dataset.price) || 0;
            }

            const subtotal = quantity * price;
            row.querySelector('.subtotal').value = subtotal.toFixed(2);
            calculateTotal();
        }

        function calculateTotal() {
            let total = 0;
            document.querySelectorAll('.subtotal').forEach(input => {
                total += parseFloat(input.value) || 0;
            });

            const shippingFeeInput = document.getElementById('shippingFee');
            let shippingFee = 25.00; // Default shipping fee

            if (total > 1000) {
                shippingFee = 0.00;
            }

            shippingFeeInput.value = shippingFee.toFixed(2);

            const discountAmount = parseFloat(document.getElementById('discountAmount').value) || 0;
            const finalTotal = total + shippingFee - discountAmount;

            document.getElementById('totalAmount').value = total.toFixed(2);
            document.getElementById('finalTotal').value = finalTotal.toFixed(2);
        }


    </script>
</html>

