<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, model.entity.Orders, model.entity.OrderDetails, model.entity.Product, java.math.BigDecimal" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Invoice #${order.orderId}</title>

        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.1/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
        <style>
            body {
                font-family: Arial, sans-serif;
                font-size: 14px;
                line-height: 1.5;
                color: #333;
                background-color: #F3F2EC;
            }
            .invoice-header {
                text-align: center;
                margin-bottom: 30px;
                padding-bottom: 20px;
                border-bottom: 1px solid #ddd;
            }
            
            .invoice-header h2{
                font-size:2em;
            }
            
            .invoice-title {
                font-size: 24px;
                font-weight: bold;
                margin-top: 20px;
                margin-bottom: 10px;
            }
            .company-details {
                margin-bottom: 5px;
            }
            .order-info {
                margin-bottom: 20px;
            }
            .customer-info {
                margin-bottom: 20px;
            }
            .invoice-table {
                width: 100%;
                border-collapse: collapse;
                margin-bottom: 20px;
            }
            .invoice-table th, .invoice-table td {
                border: 1px solid #ddd;
                padding: 10px;
            }
            .invoice-table th {
                background-color: #f8f9fa;
                text-align: left;
            }
            .text-end {
                text-align: right;
            }
            .text-center {
                text-align: center;
            }
            .totals {
                margin-top: 20px;
                margin-bottom: 30px;
            }
            .footer {
                margin-top: 50px;
                text-align: center;
                font-size: 12px;
                color: #777;
                border-top: 1px solid #ddd;
                padding-top: 20px;
            }
            div#invoicePrint {
                border: 2px solid black;
                padding:0 100px;
                margin: 0 auto;
                max-width:1200px;
            }
            @media print {
                .no-print {
                    display: none !important;
                }
                body {
                    width: 100%;
                    height: 100%;
                    margin: 0;
                    padding: 15px;
                    background-color: #fff;
                }
                .container {
                    width: 100%;
                    padding: 0;
                }
            }
            .btn-print {
                background-color: #D6D4C9;
                color: black;
                border: none;
                padding: 8px 16px;
                font-size: 14px;
                cursor: pointer;
                border-radius: 4px;
                transition: background-color 0.3s;
            }

            .btn-print:hover {
                background-color: #A9A79D;
            }

        </style>
    </head>
    <body>
        <div class="no-print">
            <%@ include file="/views/required/storeHeader.jsp"%>
        </div>
        <div class="container py-4" id="invoicePrint">
            <div class="row mb-4 no-print">
                <div class="col-12 text-end">
                    <button class="btn-print" onclick="window.print();">
                        <i class="fa fa-print me-1"></i> Print Invoice
                    </button>
                </div>
            </div>

            <div class="invoice-header">
                <h2>${companyName}</h2>
                <p class="company-details"><i class="fa fa-envelope me-2"></i>${companyEmail}</p>
                <p class="company-details"><i class="fa fa-phone me-2"></i>${companyContactNumber}</p>
                    <% if(request.getAttribute("companyFax") != null) { %>
                <p class="company-details"><i class="fa fa-fax me-2"></i>${companyFax}</p>
                    <% } %>

                <h1 class="invoice-title">INVOICE</h1>
                <p><strong>Invoice #${order.orderId}</strong></p>
            </div>

            <div class="row">
                <div class="col-md-6">
                    <div class="order-info">
                        <h5>Order Information</h5>
                        <p><strong>Order ID:</strong> #${order.orderId}</p>
                        <p><strong>Date:</strong> ${order.createdAt}</p>
                        <p><strong>Status:</strong> ${order.status}</p>
                        <% Orders order = (Orders)request.getAttribute("order"); %>
                        <% if (order.getDiscountCode() != null && !order.getDiscountCode().isEmpty()) { %>
                        <p><strong>Discount Code:</strong> ${order.discountCode}</p>
                        <% } %>
                        <p><strong>Payment Method:</strong> ${order.paymentMethod}</p>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="customer-info">
                        <h5>Shipping Address</h5>
                        <p>${order.addressPart}<br>
                            ${order.postcode} ${order.city}, ${order.state}</p>
                    </div>
                </div>
            </div>

            <table class="invoice-table">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th class="text-center">Quantity</th>
                        <th class="text-end">Price</th>
                        <th class="text-end">Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                    List<OrderDetails> orderDetailsList = (List<OrderDetails>)request.getAttribute("orderDetailsList");
                    if (orderDetailsList != null) {
                        for (OrderDetails orderDetail : orderDetailsList) {
                            Product product = orderDetail.getProductId();
                    %>
                    <tr>
                        <td><%= product.getProductName() %></td>
                        <td class="text-center"><%= orderDetail.getQuantity() %></td>
                        <td class="text-end">RM<%= product.getProductPrice() %></td>
                        <td class="text-end">RM<%= orderDetail.getSubtotal() %></td>
                    </tr>
                    <% 
                        }
                    }
                    %>
                </tbody>
                <tfoot>
                    <tr>
                        <td colspan="3" class="text-end"><strong>Subtotal</strong></td>
                        <td class="text-end">RM${order.totalAmount.subtract(order.shippingFee)}</td>
                    </tr>
                    <tr>
                        <td colspan="3" class="text-end"><strong>Shipping Fee</strong></td>
                        <td class="text-end">RM${order.shippingFee}</td>
                    </tr>
                    <% if (order.getDiscountCode() != null && !order.getDiscountCode().isEmpty() && order.getDiscountAmount() != null) { %>
                    <tr>
                        <td colspan="3" class="text-end"><strong>Discount</strong></td>
                        <td class="text-end text-danger">-RM${order.discountAmount}</td>
                    </tr>
                    <% } %>
                    <tr>
                        <td colspan="3" class="text-end"><strong>Total</strong></td>
                        <td class="text-end"><strong>RM${order.totalAmount}</strong></td>
                    </tr>
                </tfoot>
            </table>

            <% if (order.getRemark() != null && !order.getRemark().isEmpty()) { %>
            <div class="remarks">
                <h5>Remarks</h5>
                <p>${order.remark}</p>
            </div>
            <% } %>

            <div class="footer">
                <p>${copyright}</p>
                <p>Thank you for your business!</p>
            </div>
        </div>

        <script>
            window.onload = function () {
                setTimeout(function () {
                }, 1000);
            };
        </script>

        <div class="no-print">
            <%@ include file="/views/required/storeFooter.jsp"%>
        </div>

    </body>
</html> 