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
import jakarta.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.List;
import model.dao.CartDAO;
import model.dao.CustomerDAO;
import model.dao.OrderDAO;
import model.dao.ProductDAO;
import model.entity.Address;
import model.entity.Cart;
import model.entity.Customer;
import model.entity.OrderDetails;
import model.entity.Orders;

/**
 *
 * @author Jeff
 */
@WebServlet("/reviewOrder")
public class ReviewOrderServlet extends HttpServlet {

    @EJB
    private OrderDAO orderDAO;

    @EJB
    private CustomerDAO customerDAO;

    @EJB
    private CartDAO cartDAO;

    @EJB
    private ProductDAO productDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/views/FrontEndPortal/ReviewOrder.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        try {
            Customer customer = (Customer) session.getAttribute("customer");
            List<Cart> cartItems = (List<Cart>) session.getAttribute("cartItems");
            Address selectedAddress = (Address) session.getAttribute("selectedAddress");

            if (selectedAddress == null) {
                selectedAddress = (Address) session.getAttribute("defaultAddress");
            }

            if (customer == null || cartItems == null || cartItems.isEmpty() || selectedAddress == null) {
                session.setAttribute("errorMessage", "Missing required information for checkout");
                response.sendRedirect(request.getContextPath() + "/CheckoutServlet");
                return;
            }

            String paymentMethod = (String) session.getAttribute("paymentMethod");
            String orderRemark = (String) session.getAttribute("orderRemark");
            BigDecimal subtotal = (BigDecimal) session.getAttribute("subtotal");
            BigDecimal discount = (BigDecimal) session.getAttribute("discountAmount");
            BigDecimal shippingFee = (BigDecimal) session.getAttribute("shippingFee");
            BigDecimal total = (BigDecimal) session.getAttribute("total");
            String discountCode = (String) session.getAttribute("discountCode");

            if (subtotal == null) {
                subtotal = BigDecimal.ZERO;
            }
            if (discount == null) {
                discount = BigDecimal.ZERO;
            }
            if (shippingFee == null) {
                shippingFee = BigDecimal.ZERO;
            }
            if (total == null) {
                total = subtotal.subtract(discount).add(shippingFee);
            }

            Orders order = new Orders();
            order.setCustomerId(customer);
            order.setPaymentMethod(paymentMethod != null ? paymentMethod : "Cash On Delivery");

            String fullAddress = String.format("%s, %s, %s, %s",
                    selectedAddress.getAddress(),
                    selectedAddress.getPostcode(),
                    selectedAddress.getCity(),
                    selectedAddress.getState());

            order.setShippingAddress(fullAddress);
            order.setStatus("Pending");
            order.setRemark(orderRemark);
            order.setShippingFee(shippingFee);
            order.setDiscountAmount(discount);
            order.setTotalAmount(total);
            order.setDiscountCode(discountCode);

            orderDAO.addOrder(order);
            int numOfBoughtItems = 0 ;
            
            for (Cart cartItem : cartItems) {
                OrderDetails detail = new OrderDetails();
                detail.setOrderId(order);
                detail.setProductId(cartItem.getProduct());
                detail.setQuantity(cartItem.getQuantity());
                int id = cartItem.getProduct().getProductId();
                productDAO.quantityDeduct(id, cartItem.getQuantity());

                BigDecimal itemPrice = cartItem.getProduct().getProductPrice();
                BigDecimal itemSubtotal = itemPrice.multiply(new BigDecimal(cartItem.getQuantity()));
                detail.setSubtotal(itemSubtotal);

                orderDAO.addOrderDetail(detail);
                numOfBoughtItems ++;
                cartDAO.removeItemFromCart(customer.getCustomerId(), cartItem.getProduct().getProductId());
            }

            session.removeAttribute("cartItems");
            session.removeAttribute("selectedProductIds");
            session.removeAttribute("subtotal");
            session.removeAttribute("discountAmount");
            session.removeAttribute("shippingFee");
            session.removeAttribute("total");
            session.removeAttribute("selectedAddress");
            int currentNumOfCartItems = (Integer) request.getSession().getAttribute("numOfCartItems");
            int newNumOfCartItems = currentNumOfCartItems -numOfBoughtItems;
            request.getSession().setAttribute("numOfCartItems", newNumOfCartItems);

            session.setAttribute("orderId", order.getOrderId());
            session.setAttribute("orderTotal", total);

            String redirectURL = request.getContextPath() + "/views/frontendPortal/reviewOrder.jsp?orderSuccess=true&orderId=" + order.getOrderId();
            response.sendRedirect(redirectURL);

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error placing order: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/views/FrontEndPortal/ReviewOrder.jsp");
        }
    }

}
