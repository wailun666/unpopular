package controller;

import jakarta.ejb.EJB;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.dao.CustomerDAO;
import model.dao.OrderDAO;
import model.dao.ProductDAO;
import model.entity.Customer;
import model.entity.OrderDetails;
import model.entity.Orders;
import model.entity.Product;

@WebServlet(name = "OrderServlet", urlPatterns = {"/cms/order"})
public class OrderServlet extends HttpServlet {

    @EJB
    private OrderDAO orderDAO;

    @EJB
    private ProductDAO productDAO;

    @EJB
    private CustomerDAO customerDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "list":
                    listOrders(request, response);
                    break;
                case "add":
                    showAddForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                default:
                    listOrders(request, response);
                    break;
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Error: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/order?action=list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "add":
                    addOrder(request, response);
                    break;
                case "edit":
                    editOrder(request, response);
                    break;
                case "cancel":
                    cancelOrder(request, response);
                    break;
                default:
                    listOrders(request, response);
                    break;
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Error: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/order?action=list");
        }
    }

    private void listOrders(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String customerName = request.getParameter("custName");
        String paymentMethod = request.getParameter("paymentMethod");
        String status = request.getParameter("status");
        String remark = request.getParameter("remark");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");

        int page = 1;
        int itemsPerPage = 10;  // Default items per page for admin table

        try {
            String pageStr = request.getParameter("page");
            if (pageStr != null && !pageStr.isEmpty()) {
                page = Integer.parseInt(pageStr);
            }
        } catch (NumberFormatException e) {
            // Keep default values if parsing fails
        }
        List<Orders> allOrders = orderDAO.findOrdersByCriteria(customerName, paymentMethod, status, remark, startDateStr, endDateStr);

        int totalItems = allOrders.size();
        int totalPages = (int) Math.ceil((double) totalItems / itemsPerPage);
        int startIndex = (page - 1) * itemsPerPage;
        int endIndex = Math.min(startIndex + itemsPerPage, totalItems);

        List<Orders> paginatedOrders = allOrders.subList(startIndex, endIndex);

        request.setAttribute("orders", paginatedOrders);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("pageUrl", "order?action=list&page=");
        request.setAttribute("pageUrl",
                "order?action=list&"
                + (customerName != null ? "custName=" + customerName + "&" : "")
                + (paymentMethod != null ? "paymentMethod=" + paymentMethod + "&" : "")
                + (status != null ? "status=" + status + "&" : "")
                + (remark != null ? "remark=" + remark + "&" : "")
                + (startDateStr != null ? "startDate=" + startDateStr + "&" : "")
                + (endDateStr != null ? "endDate=" + endDateStr + "&" : "")
                + "page=");
        request.getRequestDispatcher("/views/backendPortal/orderList.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Product> products = productDAO.getProductList();
        int nextOrderId = orderDAO.getLatestOrderId() + 1;

        request.setAttribute("productList", products);
        request.setAttribute("optional", "add");
        request.setAttribute("nextOrderId", nextOrderId);
        request.getRequestDispatcher("/views/backendPortal/orderForm.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        clearFormSessionAttributes(request.getSession());
        List<Product> productList = productDAO.getProductList();
        request.setAttribute("productList", productList);
        request.setAttribute("optional", "edit");

        String orderId = request.getParameter("orderId");
        if (orderId != null && !orderId.isEmpty()) {
            Orders order = orderDAO.getOrderById(Integer.parseInt(orderId));
            List<OrderDetails> orderDetailsList = orderDAO.getOrderDetailsByOrderId(Integer.parseInt(orderId));
            request.setAttribute("order", order);
            request.setAttribute("orderDetailsList", orderDetailsList);
        }

        request.getRequestDispatcher("/views/backendPortal/orderForm.jsp").forward(request, response);
    }

    private void addOrder(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        boolean addedOrder = false;
        try {
            int customerId = Integer.parseInt(request.getParameter("customer_id"));
            String paymentMethod = request.getParameter("payment_method");
            String shippingAddress = request.getParameter("shipping_address");
            String postcode = request.getParameter("postcode");
            String city = request.getParameter("city");
            String state = request.getParameter("state");
            String status = "Pending";
            String remark = request.getParameter("remark");
            BigDecimal shippingFee = new BigDecimal(request.getParameter("shipping_fee"));
            BigDecimal discountAmount = new BigDecimal(request.getParameter("discount_amount"));
            BigDecimal totalAmount = new BigDecimal(request.getParameter("total_amount"));

            session.setAttribute("form_customer_id", String.valueOf(customerId));
            session.setAttribute("form_payment_method", paymentMethod);
            session.setAttribute("form_shipping_address", shippingAddress);
            session.setAttribute("form_postcode", postcode);
            session.setAttribute("form_city", city);
            session.setAttribute("form_state", state);
            session.setAttribute("form_status", status);
            session.setAttribute("form_remark", remark);
            session.setAttribute("form_shipping_fee", shippingFee.toString());
            session.setAttribute("form_discount_amount", discountAmount.toString());
            session.setAttribute("form_total_amount", totalAmount.toString());

            session.setAttribute("form_product_ids", request.getParameterValues("product_id[]"));
            session.setAttribute("form_quantities", request.getParameterValues("quantity[]"));
            session.setAttribute("form_subtotals", request.getParameterValues("subtotal[]"));

            if (discountAmount.compareTo(totalAmount) > 0) {
                session.setAttribute("errorMessage", "Discount amount cannot be greater than total amount");
                response.sendRedirect(request.getContextPath() + "/cms/order?action=add");
                return;
            }

            if (!validateInput(postcode, city, session)) {
                response.sendRedirect(request.getContextPath() + "/cms/order?action=add");
                return;
            }

            Customer customer = customerDAO.getActiveCustomerByID(customerId);
            if (customer == null) {
                session.setAttribute("errorMessage", "Customer Id not found. ");
                response.sendRedirect(request.getContextPath() + "/cms/order?action=add");
                return;
            }

            String fullAddress = String.format("%s, %s, %s, %s",
                    shippingAddress.trim(),
                    postcode.trim(),
                    city.trim(),
                    state.trim());

            Orders order = new Orders();
            order.setCustomerId(customer);
            order.setPaymentMethod(paymentMethod);
            order.setShippingAddress(fullAddress);
            order.setStatus(status);
            order.setRemark(remark);
            order.setShippingFee(shippingFee);
            order.setDiscountAmount(discountAmount);
            order.setTotalAmount(totalAmount);

            String[] productIds = request.getParameterValues("product_id[]");
            String[] quantities = request.getParameterValues("quantity[]");
            String[] subtotals = request.getParameterValues("subtotal[]");

            if (productIds == null || productIds.length == 0 || allEmpty(productIds)
                    || quantities == null || quantities.length == 0 || allEmpty(quantities)) {
                session.setAttribute("errorMessage", "Please Fill In Order Details");
                response.sendRedirect(request.getContextPath() + "/cms/order?action=add");
                return;
            }

            if (productIds != null && quantities != null && subtotals != null) {
                for (int i = 0; i < productIds.length; i++) {
                    if (productIds[i] != null && !productIds[i].trim().isEmpty()) {
                        OrderDetails detail = new OrderDetails();
                        detail.setOrderId(order);
                        Product product = productDAO.findByProductId(Integer.parseInt(productIds[i]));
                        if (product != null) {
                            if (quantities[i] == null || quantities[i].trim().isEmpty()) {
                                session.setAttribute("errorMessage", "Quantity cannot be empty for " + product.getProductName());
                                response.sendRedirect(request.getContextPath() + "/cms/order?action=add");
                                return;
                            }

                            int quantity;
                            try {
                                quantity = Integer.parseInt(quantities[i]);
                            } catch (NumberFormatException e) {
                                session.setAttribute("errorMessage", "Invalid quantity format for " + product.getProductName());
                                response.sendRedirect(request.getContextPath() + "/cms/order?action=add");
                                return;
                            }

                            if (!productDAO.checkQuantity(product.getProductId(), quantity)) {
                                session.setAttribute("errorMessage", "Stock for " + product.getProductName() + " only remain " + product.getProductQuantity());
                                response.sendRedirect(request.getContextPath() + "/cms/order?action=add");
                                return;
                            }
                            orderDAO.addOrder(order);
                            detail.setProductId(product);
                            detail.setQuantity(quantity);
                            detail.setSubtotal(new BigDecimal(subtotals[i]));
                            productDAO.quantityDeduct(Integer.parseInt(productIds[i]), quantity);
                            orderDAO.addOrderDetail(detail);
                            addedOrder = true;
                        }
                    }
                }
            }
            clearFormSessionAttributes(session);
            session.setAttribute("successMessage", "Order added successfully");
            response.sendRedirect(request.getContextPath() + "/cms/order?action=list");

        } catch (Exception e) {
            session.setAttribute("errorMessage", "Error adding order: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/order?action=add");
        }
    }

    private void editOrder(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        try {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            String paymentMethod = request.getParameter("payment_method");
            String shippingAddress = request.getParameter("shipping_address");
            String postcode = request.getParameter("postcode");
            String city = request.getParameter("city");
            String state = request.getParameter("state");
            String status = request.getParameter("status");
            String remark = request.getParameter("remark");
            BigDecimal shippingFee = new BigDecimal(request.getParameter("shipping_fee"));
            BigDecimal discountAmount = new BigDecimal(request.getParameter("discount_amount"));
            BigDecimal totalAmount = new BigDecimal(request.getParameter("total_amount"));

            session.setAttribute("form_payment_method", paymentMethod);
            session.setAttribute("form_shipping_address", shippingAddress);
            session.setAttribute("form_postcode", postcode);
            session.setAttribute("form_city", city);
            session.setAttribute("form_state", state);
            session.setAttribute("form_status", status);
            session.setAttribute("form_remark", remark);
            session.setAttribute("form_shipping_fee", shippingFee.toString());
            session.setAttribute("form_discount_amount", discountAmount.toString());
            session.setAttribute("form_total_amount", totalAmount.toString());

            if (discountAmount.compareTo(totalAmount) > 0) {
                session.setAttribute("errorMessage", "Discount amount cannot be greater than total amount");
                response.sendRedirect(request.getContextPath() + "/cms/order?action=edit&orderId=" + orderId);
                return;
            }

            if (!validateInput(postcode, city, session)) {
                response.sendRedirect(request.getContextPath() + "/cms/order?action=edit&orderId=" + orderId);
                return;
            }

            String fullAddress = shippingAddress + ", " + postcode + ", " + city + ", " + state;

            Orders order = orderDAO.getOrderById(orderId);
            order.setPaymentMethod(paymentMethod);
            order.setShippingAddress(fullAddress);
            order.setStatus(status);
            order.setRemark(remark);
            order.setShippingFee(shippingFee);
            order.setDiscountAmount(discountAmount);
            order.setUpdatedAt(new Date());

            if (status.equals("Cancelled")) {
                List<OrderDetails> orderDetails = orderDAO.getOrderDetailsByOrderId(orderId);
                for (OrderDetails od : orderDetails) {
                    int id = od.getProductId().getProductId();
                    int qty = od.getQuantity();
                    productDAO.quantityAdd(id, qty);
                }
            }
            orderDAO.editOrder(order);
            clearFormSessionAttributes(session);

            request.getSession().setAttribute("successMessage", "Order ID: " + orderId + " has been successfully updated!");
            response.sendRedirect(request.getContextPath() + "/cms/order?action=list");

        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Error updating order: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/order?action=list");
        }
    }

    private void clearFormSessionAttributes(HttpSession session) {
        session.removeAttribute("form_customer_id");
        session.removeAttribute("form_payment_method");
        session.removeAttribute("form_shipping_address");
        session.removeAttribute("form_postcode");
        session.removeAttribute("form_city");
        session.removeAttribute("form_state");
        session.removeAttribute("form_status");
        session.removeAttribute("form_remark");
        session.removeAttribute("form_shipping_fee");
        session.removeAttribute("form_discount_amount");
        session.removeAttribute("form_total_amount");
        session.removeAttribute("form_product_ids");
        session.removeAttribute("form_quantities");
        session.removeAttribute("form_subtotals");
    }

    private boolean validateInput(String postcode, String city, HttpSession session) {
        if (!postcode.matches("\\d{5}")) {
            session.setAttribute("errorMessage", "Postcode must be exactly 5 digits");
            return false;
        }

        if (!city.matches("[A-Za-z0-9\\s]+")) {
            session.setAttribute("errorMessage", "City name can only contain letters, digits, and spaces");
            return false;
        }

        return true;
    }

    private void cancelOrder(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String orderId = request.getParameter("orderId");
        try {
            orderDAO.cancelOrder(Integer.parseInt(orderId));
            List<OrderDetails> orderDetails = orderDAO.getOrderDetailsByOrderId(Integer.parseInt(orderId));
            for (OrderDetails od : orderDetails) {
                int id = od.getProductId().getProductId();
                int qty = od.getQuantity();
                productDAO.quantityAdd(id, qty);
            }
            request.getSession().setAttribute("successMessage", "Order ID: " + orderId + " has been successfully cancelled!");
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Failed to delete order: " + e.getMessage());
        }

        String queryString = request.getQueryString();
        String redirectUrl = request.getContextPath() + "/cms/order?action=list";
        if (queryString != null && !queryString.isEmpty()) {
            redirectUrl += "&" + queryString.replaceAll("action=delete", "");
        }

        response.sendRedirect(redirectUrl);
    }

    private boolean allEmpty(String[] arr) {
        for (String s : arr) {
            if (s != null && !s.trim().isEmpty()) {
                return false;
            }
        }
        return true;
    }

}
