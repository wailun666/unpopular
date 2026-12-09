package controller;


import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import model.dao.CartDAO;
import model.dao.CustomerDAO;
import model.entity.Address;
import model.entity.Cart;
import model.entity.Customer;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    @EJB
    private CartDAO cartDAO;
    @EJB
    private CustomerDAO customerDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        //(for now using a default value, should be from session)
    
        Customer customer = (Customer) session.getAttribute("loginCust");
        int customerId= customer.getCustomerId();
      

        List<Integer> selectedProductIds = new ArrayList<>();

        String selectedProductsStr = (String) session.getAttribute("selectedProductIds");

        if (selectedProductsStr != null && !selectedProductsStr.isEmpty()) {
            String[] productIdArray = selectedProductsStr.split(",");
            for (String productIdStr : productIdArray) {
                try {
                    selectedProductIds.add(Integer.parseInt(productIdStr.trim()));
                } catch (NumberFormatException e) {
                    // Ignore invalid formats
                }
            }
        }

        if (selectedProductIds.isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        session.setAttribute("selectedProductIds", selectedProductsStr);

        List<Cart> allCartItems = cartDAO.getCartItemsByCustomer(customerId);

        List<Cart> selectedCartItems = new ArrayList<>();
        BigDecimal subtotal = BigDecimal.ZERO;

        for (Cart item : allCartItems) {
            if (selectedProductIds.contains(item.getProduct().getProductId())) {
                selectedCartItems.add(item);
                // calculate subtotal
                BigDecimal itemPrice = item.getProduct().getProductPrice();
                int quantity = item.getQuantity();
                subtotal = subtotal.add(itemPrice.multiply(new BigDecimal(quantity)));
            }
        }

        BigDecimal discount = session.getAttribute("discountAmount") == null ? BigDecimal.ZERO : (BigDecimal) session.getAttribute("discountAmount");
        BigDecimal threshold = new BigDecimal("1000");
        BigDecimal shippingFee = new BigDecimal("25.00");

        if (((subtotal.subtract(discount)).compareTo(threshold)) > 0) {
            shippingFee = BigDecimal.ZERO;
        }
        BigDecimal total = subtotal.subtract(discount).add(shippingFee);
        List<Address> addressList = customerDAO.findAddressByCustomer(customer);
        session.setAttribute("cartItems", selectedCartItems);
        session.setAttribute("subtotal", subtotal);
        session.setAttribute("shippingFee", shippingFee);
        session.setAttribute("total", total);
        session.setAttribute("customer", customer);
        session.setAttribute("addressList", addressList);
        session.setAttribute("defaultAddress", customerDAO.getDefaultAddressByCustomerId(customerId));

        request.getRequestDispatcher("/views/frontendPortal/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        HttpSession session = request.getSession();

        if (action != null) {
            switch (action) {
                case "reviewOrder":
                    reviewOrder(request, response);
                    break;
                default:
                    response.sendRedirect("CheckoutServlet");
                    break;
            }
        } else {
            response.sendRedirect("CheckoutServlet");
        }
    }

    private void reviewOrder(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();

            session.setAttribute("paymentMethod", request.getParameter("paymentMethod"));
            session.setAttribute("orderRemark", request.getParameter("orderRemark"));

            String selectedAddressIdStr = request.getParameter("selectedAddressId");
            if (selectedAddressIdStr != null && !selectedAddressIdStr.isEmpty()) {
                try {
                    int selectedAddressId = Integer.parseInt(selectedAddressIdStr);
                    Address selectedAddress = customerDAO.getAddressById(selectedAddressId);
                    if (selectedAddress != null) {
                        session.setAttribute("selectedAddress", selectedAddress);
                    }
                } catch (NumberFormatException e) {
                    // Invalid address ID format
                }
            }

            response.sendRedirect(request.getContextPath() + "/views/frontendPortal/reviewOrder.jsp");
        } catch (Exception e) {
            response.sendRedirect("checkout?error=true");
        }
    }
}
