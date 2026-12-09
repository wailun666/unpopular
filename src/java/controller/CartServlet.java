/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import jakarta.ejb.EJB;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Date;
import java.util.List;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.Calendar;
import model.dao.CartDAO;
import model.dao.CustomerDAO;
import model.dao.DiscountDAO;
import model.dao.OrderDAO;
import model.dao.ProductDAO;
import model.entity.Cart;
import model.entity.Customer;
import model.entity.Discounts;
import model.entity.Orders;
import model.entity.Product;

/**
 *
 * @author Jeff
 */
@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @EJB
    private CartDAO cartdao;

    @EJB
    private DiscountDAO discountDAO;

    @EJB
    private CustomerDAO customerDAO;

    @EJB
    private OrderDAO orderDAO;

    @EJB
    private ProductDAO productDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Customer customer = (Customer) session.getAttribute("loginCust");
        int customerId = customer.getCustomerId();

        List<Cart> originalCartList = cartdao.getCartItemsByCustomer(customerId);

        List<Cart> validItems = new ArrayList<>();
        List<Cart> invalidItems = new ArrayList<>();

        for (Cart cartItem : originalCartList) {
            Product product = cartItem.getProduct();
            if (cartItem.getQuantity() <= product.getProductQuantity()) {
                validItems.add(cartItem);
            } else {
                invalidItems.add(cartItem);
            }
        }

        session.setAttribute("validCartItems", validItems);
        session.setAttribute("invalidCartItems", invalidItems);
        session.setAttribute("allCartItems", originalCartList);

        request.getRequestDispatcher("/views/frontendPortal/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        Customer customer = (Customer) session.getAttribute("loginCust");
        int customerId = customer.getCustomerId();

        if (action != null) {
            switch (action) {
                case "updateQuantity":
                    updateCartItemQuantity(request, response, customerId);
                    break;
                case "removeItem":
                    removeCartItem(request, response, customerId);
                    break;
                case "checkout":
                    processCheckout(request, response, customerId);
                    break;
                case "addToCart":
                    addProductToCart(request, response, customerId);
                    break;
                case "clearCart":
                    clearCart(request, response, customerId);
                    break;
                case "applyDiscount":
                    applyDiscountCode(request, response, customerId);
                    break;
                case "removeDiscount":
                    removeDiscountCode(request, response);
                    break;
                default:
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    break;
            }
        } else {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
        }
    }

    private void updateCartItemQuantity(HttpServletRequest request, HttpServletResponse response, int customerId)
            throws ServletException, IOException {

        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            if (quantity <= 0) {
                quantity = 1;
            }

            if (!productDAO.checkQuantity(productId, quantity)) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\": false, \"message\": \"Product out of stock\"}");
                return;
            }

            cartdao.updateCartItemQuantity(customerId, productId, quantity);
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"success\": true}");
        } catch (Exception e) {
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"success\": false, \"message\": \"Error updating quantity\"}");
        }
    }

    private void removeCartItem(HttpServletRequest request, HttpServletResponse response, int customerId)
            throws ServletException, IOException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        cartdao.removeItemFromCart(customerId, productId);
        int numOfCartItems = (Integer) (request.getSession().getAttribute("numOfCartItems"));
        numOfCartItems -= 1;
        request.getSession().setAttribute("numOfCartItems", numOfCartItems);
        response.sendRedirect("cart");

    }

    private void processCheckout(HttpServletRequest request, HttpServletResponse response, int customerId)
            throws ServletException, IOException {
        try {
            String selectedProductsStr = request.getParameter("selectedProducts");

            if (selectedProductsStr != null && !selectedProductsStr.isEmpty()) {
                HttpSession session = request.getSession();
                session.setAttribute("selectedProductIds", selectedProductsStr);

                response.sendRedirect("checkout");
            } else {
                response.sendRedirect("cart");
            }
        } catch (Exception e) {
            response.sendRedirect("cart");
        }
    }

    private void addProductToCart(HttpServletRequest request, HttpServletResponse response, int customerId)
            throws ServletException, IOException {

        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = 1;

        String quantityParam = request.getParameter("quantity");
        if (quantityParam != null && !quantityParam.isEmpty()) {
            quantity = Integer.parseInt(quantityParam);
        }

        Product product = productDAO.findByProductId(productId);

        List<Cart> cartItems = cartdao.getCartItemsByCustomer(customerId);

        int currentQuantityInCart = 0;
        boolean productExists = false;

        for (Cart cartItem : cartItems) {
            if (cartItem.getProduct().getProductId() == productId) {
                currentQuantityInCart = cartItem.getQuantity();
                productExists = true;
                break;
            }
        }

        int totalQuantityAfterAdding = currentQuantityInCart + quantity;

        if (totalQuantityAfterAdding > product.getProductQuantity()) {
            request.getSession().setAttribute("errorMessage", "Cannot add more. Only " + product.getProductQuantity()
                    + " available and you already have " + currentQuantityInCart + " in your cart.");
            response.sendRedirect("store?action=viewProduct&id=" + productId);
            return;
        }

        if (productExists) {
            cartdao.updateCartItemQuantity(customerId, productId, totalQuantityAfterAdding);
            request.getSession().setAttribute("successMessage", "Successfully added to cart!");
            response.sendRedirect("store?action=viewProduct&id=" + productId);
        } else {
            Cart newCartItem = new Cart(customerId, productId);
            newCartItem.setProduct(product);
            newCartItem.setQuantity(quantity);
            newCartItem.setCustomer(customerDAO.getCustomerByID(customerId));
            cartdao.addItemToCart(newCartItem);
            int numOfCartItems = (Integer) (request.getSession().getAttribute("numOfCartItems"));
            numOfCartItems += 1;
            request.getSession().setAttribute("numOfCartItems", numOfCartItems);
            request.getSession().setAttribute("successMessage", "Successfully added to cart!");
            response.sendRedirect("store?action=viewProduct&id=" + productId);
        }
    }

    private void clearCart(HttpServletRequest request, HttpServletResponse response, int customerId)
            throws ServletException, IOException {
        cartdao.clearCartByCustomer(customerId);
        int numOfCartItems = 0;
        request.getSession().setAttribute("numOfCartItems", numOfCartItems);
        response.sendRedirect("cart");

    }

    private void applyDiscountCode(HttpServletRequest request, HttpServletResponse response, int customerId)
            throws ServletException, IOException {
        try {
            String discountCode = request.getParameter("discountCode").trim();
            HttpSession session = request.getSession();

            String selectedProductIds = request.getParameter("selectedProducts");
            if (selectedProductIds != null && !selectedProductIds.isEmpty()) {
                session.setAttribute("selectedProductIds", selectedProductIds);
            }

            if (discountCode == null || discountCode.trim().isEmpty()) {
                session.setAttribute("discountMessage", "Please enter a discount code");
                session.setAttribute("messageType", "danger");
            } else {
                String currentCode = (String) session.getAttribute("discountCode");
                if (discountCode.equals(currentCode)) {
                    session.setAttribute("discountMessage", "This discount code is already applied");
                    session.setAttribute("messageType", "warning");
                } else {
                    List<Orders> orderList = orderDAO.getOrdersByCustomerId(customerId);
                    boolean codeAlreadyUsed = false;
                    for (Orders order : orderList) {
                        if (discountCode.equals(order.getDiscountCode())) {
                            codeAlreadyUsed = true;
                            break;
                        }
                    }

                    if (codeAlreadyUsed) {
                        session.setAttribute("discountMessage", "This discount code has already been used and cannot be reused");
                        session.setAttribute("messageType", "danger");

                        session.removeAttribute("discountCode");
                        session.removeAttribute("discountAmount");

                        List<Cart> cartList = cartdao.getCartItemsByCustomer(customerId);
                        java.math.BigDecimal subtotal = java.math.BigDecimal.ZERO;
                        for (Cart item : cartList) {
                            java.math.BigDecimal itemPrice = item.getProduct().getProductPrice();
                            int quantity = item.getQuantity();
                            subtotal = subtotal.add(itemPrice.multiply(new java.math.BigDecimal(quantity)));
                        }

                        session.setAttribute("subtotal", subtotal);
                        session.setAttribute("total", subtotal);
                    } else {
                        List<Cart> cartList = cartdao.getCartItemsByCustomer(customerId);

                        java.math.BigDecimal subtotal = java.math.BigDecimal.ZERO;
                        for (Cart item : cartList) {
                            java.math.BigDecimal itemPrice = item.getProduct().getProductPrice();
                            int quantity = item.getQuantity();
                            subtotal = subtotal.add(itemPrice.multiply(new java.math.BigDecimal(quantity)));
                        }

                        Discounts discount = discountDAO.getDiscountByCode(discountCode);

                        java.math.BigDecimal discountAmount = java.math.BigDecimal.ZERO;
                        boolean validCode = false;
                        String message = "";

                        if (discount != null && discount.getIsActive()) {
                            Date currentDate = new Date();
                            if (currentDate.after(discount.getStartDate()) && currentDate.before(discount.getEndDate())) {
                                validCode = true;

                                String discountType = discount.getDiscountType();
                                java.math.BigDecimal discountValue = discount.getValue();

                                if (discount.getMinSpend() != null && subtotal.compareTo(discount.getMinSpend()) < 0) {
                                    validCode = false;
                                    message = "Your subtotal does not meet the minimum spend requirement of RM" + discount.getMinSpend();
                                } else if ("percentage".equalsIgnoreCase(discountType)) {
                                    discountAmount = subtotal.multiply(discountValue.divide(new java.math.BigDecimal("100"))).setScale(2, java.math.RoundingMode.HALF_UP);
                                    message = discountValue + "% discount applied!";
                                } else if ("fixed".equalsIgnoreCase(discountType)) {
                                    discountAmount = discountValue;
                                    message = "RM" + discountValue + " discount applied!";
                                } else if ("birthday".equalsIgnoreCase(discountType)) {
                                    Customer customer = customerDAO.getCustomerByID(customerId);
                                    Calendar today = Calendar.getInstance();
                                    Calendar birthdate = Calendar.getInstance();
                                    birthdate.setTime(customer.getBirthdate());

                                    if (today.get(Calendar.MONTH) == birthdate.get(Calendar.MONTH)) {
                                        if ("percentage".equalsIgnoreCase(discountType)) {
                                            discountAmount = subtotal.multiply(discountValue.divide(new java.math.BigDecimal("100")));
                                        } else {
                                            discountAmount = discountValue;
                                        }
                                        message = "Birthday discount of " + (discount.getDiscountType().equals("percentage") ? discountValue + "%" : "RM" + discountValue) + " applied!";
                                    } else {
                                        validCode = false;
                                        message = "Birthday discount can only be used during your birth month";
                                    }
                                }

                                if (discountAmount.compareTo(subtotal) > 0) {
                                    validCode = false;
                                    message = "Discount amount cannot be greater than subtotal";
                                    discountAmount = java.math.BigDecimal.ZERO;
                                }
                            } else {
                                message = "This discount code has expired.";
                            }
                        } else {
                            message = "Invalid discount code";
                        }

                        if (validCode) {
                            java.math.BigDecimal total = subtotal.subtract(discountAmount);

                            session.setAttribute("discountCode", discountCode);
                            session.setAttribute("discountAmount", discountAmount);
                            session.setAttribute("subtotal", subtotal);
                            session.setAttribute("total", total);

                            session.setAttribute("discountMessage", message);
                            session.setAttribute("messageType", "success");
                        } else {
                            session.setAttribute("discountMessage", message);
                            session.setAttribute("messageType", "danger");

                            session.removeAttribute("discountCode");
                            session.removeAttribute("discountAmount");

                            session.setAttribute("subtotal", subtotal);
                            session.setAttribute("total", subtotal);
                        }
                    }
                }
            }
            response.sendRedirect("cart");

        } catch (Exception e) {        
            response.sendRedirect("cart");
        }
    }

    private void removeDiscountCode(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        session.removeAttribute("discountCode");
        session.removeAttribute("discountAmount");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write("{\"success\": true, \"message\": \"Discount code removed\"}");
    }
}
