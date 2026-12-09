package controller;

import jakarta.ejb.EJB;
import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import model.dao.CustomerDAO;
import model.dao.OrderDAO;
import model.entity.Address;
import model.entity.Customer;
import model.entity.OrderDetails;
import model.entity.Orders;
import model.entity.Securityquestion;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    @EJB
    private CustomerDAO custDAO;
    @EJB
    private OrderDAO orderDAO;

    public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession();

        Customer loginCust = (Customer) session.getAttribute("loginCust");

        String action = req.getParameter("action");

        if (action == null) {
            req.setAttribute("customer", loginCust);
            req.getRequestDispatcher("/views/frontendPortal/editProfile.jsp").forward(req, res);

        } else if (action.equals("deactivate")) {

            custDAO.deleteCustomer(loginCust);

            session.removeAttribute("loginCust");
            res.sendRedirect("/index");

        } else if (action.equals("resetPassword")) {

            session.setAttribute("reset", "reset");
            req.getRequestDispatcher("/views/frontendPortal/resetPassword.jsp").forward(req, res);

        } else if (action.equals("resetSecurityAnswer")) {
            List<Securityquestion> questions = this.custDAO.getSecurityQuestionList();
            session.setAttribute("questions", questions);
            req.getRequestDispatcher("/views/frontendPortal/resetSecurityAnswer.jsp").forward(req, res);

        } else if (action.equals("logout")) {

            session.removeAttribute("loginCust");

            res.sendRedirect(req.getContextPath() + "/index");

        } else if (action.equals("address")) {
            session.removeAttribute("address");
            List<Address> addressList = custDAO.findAddressByCustomer(loginCust);

            session.setAttribute("customer", loginCust);
            req.setAttribute("addressList", addressList);
            req.getRequestDispatcher("/views/frontendPortal/addressList.jsp").include(req, res);

        } else if (action.equals("addAddress")) {

            req.getRequestDispatcher("/views/frontendPortal/addAddress.jsp").include(req, res);

        } else if (action.equals("deleteAddress")) {
            // get id from URL
            int addressId = Integer.parseInt(req.getParameter("id"));

            custDAO.deleteAddress(addressId);

            session.setAttribute("successMessage", "Address deleted! ");

            res.sendRedirect(req.getContextPath() + "/profile?action=address");

        } else if (action.equals("setDefaultAddress")) {

            int addressId = Integer.parseInt(req.getParameter("id"));
            Address defaultAddress = custDAO.setDefaultAddress(addressId, loginCust);

            if (defaultAddress != null) {
                session.setAttribute("defaultAddress", defaultAddress);
            }
            if (req.getParameter("redirectToCheckout") != null) {
                res.sendRedirect(req.getContextPath() + "/checkout");
            } else {
                res.sendRedirect(req.getContextPath() + "/profile?action=address");
            }

        } else if (action.equals("orderHistory")) {
            List<Orders> personalOrders = orderDAO.getOrdersByCustomerId(loginCust.getCustomerId());
            req.setAttribute("orderList", personalOrders);

            Map<Integer, List<OrderDetails>> orderDetailsMap = new HashMap<>();
            Map<Integer, Map<String, Object>> ratingsMap = new HashMap<>();

            for (Orders orders : personalOrders) {
                int orderId = orders.getOrderId();
                List<OrderDetails> orderDetails = orderDAO.getOrderDetailsByOrderId(orderId);
                orderDetailsMap.put(orderId, orderDetails);

                for (OrderDetails detail : orderDetails) {
                    if (detail.getIsRated() && detail.getIsRated()) {
                        Map<String, Object> ratingInfo = orderDAO.getRatingByOrderDetailId(detail.getOrderDetailsId());
                        if (ratingInfo != null) {
                            ratingsMap.put(detail.getOrderDetailsId(), ratingInfo);
                        }
                    }
                }
            }

            req.setAttribute("orderDetailsMap", orderDetailsMap);
            req.setAttribute("ratingsMap", ratingsMap);

            req.getRequestDispatcher("/views/frontendPortal/orderHistory.jsp").forward(req, res);
        } else {
            res.sendRedirect(req.getContextPath() + "/404.jsp");
        }
    }

    public void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        HttpSession session = req.getSession();

        Customer loginCust = (Customer) session.getAttribute("loginCust");

        String action = req.getParameter("action");

        if (action == null) {
            // old details
            Customer oldCust = (Customer) session.getAttribute("loginCust");
            // new details
            Customer newCust = (Customer) session.getAttribute("loginCust");
            newCust.setGender(req.getParameter("gender"));
            newCust.setName(req.getParameter("name"));
            newCust.setBirthdate(Date.valueOf(req.getParameter("birthdate")));
            newCust.setContactNumber(req.getParameter("contactNumber"));
            newCust.setEmail(req.getParameter("email"));

            try {
                // update to db
                custDAO.editCustomer(oldCust, newCust);

                // session attribute
                session.setAttribute("successMessage", "Profile updated! ");
                res.sendRedirect(req.getContextPath() + "/profile");
            } catch (Exception ex) {
                // keep data entered in fields
                session.setAttribute("customer", newCust);

                session.setAttribute("errorMessage", ex.getMessage());
                res.sendRedirect(req.getContextPath() + "/profile");
            }

        } else if (action.equals("resetPassword")) {

            Customer customer = (Customer) session.getAttribute("loginCust");

            // input parameter
            String currentPassword = req.getParameter("currentPassword");
            String newPassword = req.getParameter("newPassword");
            String confirmPassword = req.getParameter("confirmPassword");

            try {
                custDAO.resetPassword(customer, currentPassword, newPassword, confirmPassword);

                session.setAttribute("successMessage", "Password has been reset successfully! ");
                res.sendRedirect(req.getContextPath() + "/profile?action=resetPassword");

            } catch (Exception ex) {
                session.setAttribute("errorMessage", ex.getMessage());
                res.sendRedirect(req.getContextPath() + "/profile?action=resetPassword");
            }

        } else if (action.equals("resetSecurityAnswer")) {

            Customer customer = (Customer) session.getAttribute("loginCust");

            try {
                // input parameter
                int questionID = Integer.parseInt((String) req.getParameter("securityQuestion"));
                Securityquestion question = custDAO.getSecurityQuestionByID(questionID);
                customer.setQuestionId(question);
                customer.setSecurityAnswer(req.getParameter("securityAnswer"));

                custDAO.resetSecurityAnswer(customer);

                session.setAttribute("securitySuccessMessage", "Security answer has been reset successfully! ");
                res.sendRedirect(req.getContextPath() + "/profile?action=resetSecurityAnswer");

            } catch (Exception ex) {
                session.setAttribute("securityErrorMessage", ex.getMessage());
                res.sendRedirect(req.getContextPath() + "/profile?action=resetSecurityAnswer");
            }

        } else if (action.equals("addAddress")) {
            // input parameter
            Address address = new Address();
            address.setAddress(req.getParameter("address"));
            address.setPostcode(req.getParameter("postcode"));
            address.setCity(req.getParameter("city"));
            address.setState(req.getParameter("state"));
            address.setDefaultAddress((req.getParameter("defaultAddress") != null));
            // get customer
            address.setCustomerId(loginCust);

            try {
                address = custDAO.addAddress(address);

                // success
                session.setAttribute("successMessage", "New address added! ");

                if (req.getParameter("redirectToCheckout") != null) {
                    if (address.getDefaultAddress()) {
                        session.setAttribute("defaultAddress", address);
                    }

                    res.sendRedirect(req.getContextPath() + "/checkout");
                } else {
                    res.sendRedirect(req.getContextPath() + "/profile?action=address");
                }

            } catch (Exception ex) {
                // keep data entered in fields
                session.setAttribute("address", address);

                session.setAttribute("errorMessage", ex.getMessage());
                res.sendRedirect(req.getContextPath() + "/profile?action=addAddress");
            }

        } else if (action.equals("printInvoice")) {
            try {
                int orderId = Integer.parseInt(req.getParameter("orderId"));
                Orders order = orderDAO.getOrderById(orderId);

                if (order == null) {
                    res.sendRedirect(req.getContextPath() + "/views/frontendPortal/orderHistory.jsp");
                    return;
                }

                List<OrderDetails> orderDetailsList = orderDAO.getOrderDetailsByOrderId(orderId);

                // set attributes for the invoice JSP
                req.setAttribute("order", order);
                req.setAttribute("orderDetailsList", orderDetailsList);

                // set company information
                req.setAttribute("companyName", getServletContext().getInitParameter("companyName"));
                req.setAttribute("companyEmail", getServletContext().getInitParameter("companyEmail"));
                req.setAttribute("companyContactNumber", getServletContext().getInitParameter("companyContactNumber"));
                req.setAttribute("companyFax", getServletContext().getInitParameter("companyFax"));
                req.setAttribute("copyright", getServletContext().getInitParameter("copyright"));

                req.getRequestDispatcher("/views/frontendPortal/invoice.jsp").forward(req, res);

            } catch (Exception e) {
                res.sendRedirect(req.getContextPath() + "/views/frontendPortal/orderHistory.jsp");
            }
        }

    }
}
