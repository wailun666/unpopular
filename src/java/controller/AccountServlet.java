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
import java.util.List;
import model.dao.CartDAO;
import model.dao.CustomerDAO;
import model.entity.Cart;
import model.entity.Customer;
import model.entity.Securityquestion;

@WebServlet("/account")
public class AccountServlet extends HttpServlet {

    @EJB
    private CustomerDAO custDAO;
    @EJB
    private CartDAO cartDAO;

    public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession();
        String action = req.getParameter("action");

        if (action.equals("register")) {

            List<Securityquestion> questions = this.custDAO.getSecurityQuestionList();
            session.setAttribute("questions", questions);
            req.getRequestDispatcher("/views/frontendPortal/register.jsp").forward(req, res);

        } else if (action.equals("login")) {
            session.removeAttribute("customer");
            session.removeAttribute("confirmPassword");
            req.getRequestDispatcher("/views/frontendPortal/login.jsp").forward(req, res);

        } else if (action.equals("forgotPassword")) {
            req.getRequestDispatcher("/views/frontendPortal/forgotPassword.jsp").forward(req, res);

        } else if (action.equals("resetPassword")) {
            req.getRequestDispatcher("/views/frontendPortal/resetPassword.jsp").forward(req, res);
        } else {
            res.sendRedirect(req.getContextPath() + "/404.jsp");
        }

    }

    public void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        HttpSession session = req.getSession();

        String action = req.getParameter("action");

        if (action.equals("register")) {
            if (session.getAttribute("verify") != null) {
                session.removeAttribute("verify");
                res.sendRedirect(req.getContextPath() + "/account?action=register");
            } else {
                // input parameter
                Customer cust = new Customer();
                cust.setUsername(req.getParameter("username"));
                cust.setGender(req.getParameter("gender"));
                cust.setPassword(req.getParameter("password"));
                cust.setName(req.getParameter("name"));
                cust.setBirthdate(
                        req.getParameter("birthdate") != null && !req.getParameter("birthdate").isEmpty()
                        ? Date.valueOf(req.getParameter("birthdate")) : null);
                cust.setContactNumber(req.getParameter("contactNumber"));
                cust.setEmail(req.getParameter("email"));
                String confirmPassword = req.getParameter("confirmPassword");
                try {
                    int questionID = Integer.parseInt((String) req.getParameter("securityQuestion"));
                    Securityquestion question = custDAO.getSecurityQuestionByID(questionID);
                    cust.setQuestionId(question);
                    cust.setSecurityAnswer(req.getParameter("securityAnswer"));

                    custDAO.register(cust, confirmPassword);
                    session.setAttribute("customer", cust);
                    session.setAttribute("confirmPassword", confirmPassword);
                    session.setAttribute("verify", "verify");
                    res.sendRedirect(req.getContextPath() + "/account?action=register");

                } catch (Exception ex) {
                    // keep data entered in fields
                    session.setAttribute("customer", cust);
                    session.setAttribute("confirmPassword", req.getParameter("confirmPassword"));

                    session.setAttribute("errorMessage", ex.getMessage());
                    res.sendRedirect(req.getContextPath() + "/account?action=register");
                }
            }

        } else if (action.equals("verifyInformation")) {
            try {
                Customer cust = (Customer) session.getAttribute("customer");
                custDAO.saveCust(cust);

                session.removeAttribute("verify");
                session.setAttribute("successMessage", "Account created! Login to get started! ");
                res.sendRedirect(req.getContextPath() + "/account?action=login");

            } catch (Exception ex) {
                session.removeAttribute("verify");
                session.setAttribute("errorMessage", ex.getMessage());
                res.sendRedirect(req.getContextPath() + "/account?action=register");
            }

        } else if (action.equals("login")) {
            int attempt = 0;
            if (session.getAttribute("loginAttempt") != null) {
                attempt = (int) session.getAttribute("loginAttempt");
            }
            if (attempt < 5) {
                // parameter
                String username = req.getParameter("username");
                String password = req.getParameter("password");

                Customer customer = custDAO.login(username, password);
                if (customer != null) {
                    List<Cart> cartList = cartDAO.getCartItemsByCustomer(customer.getCustomerId());
                    int numOfCartItems = cartList.size();
                    // store role & customer's info in session
                    session.setAttribute("loginCust", customer);
                    session.setAttribute("role", "customer");
                    session.setAttribute("numOfCartItems", numOfCartItems);
                    if (session.getAttribute("lastVisited") != null) {
                        res.sendRedirect((String) session.getAttribute("lastVisited"));
                    } else {
                        res.sendRedirect("index");
                    }

                } else {
                    attempt++;
                    session.setAttribute("loginAttempt", attempt);

                    if (attempt == 5) {
                        session.setAttribute("errorMessage", "Login failed. You have exceeded login attempts. Please try again later.");

                    } else {
                        session.setAttribute("errorMessage", "Incorrect username or password. ");
                    }
                    res.sendRedirect(req.getContextPath() + "/account?action=login");
                }
            } else {
                session.setAttribute("errorMessage", "You have exceeded login attempts. Please try again later.");
                res.sendRedirect(req.getContextPath() + "/account?action=login");
            }
        } else if (action.equals("verifyUser")) {
            String username = req.getParameter("username");

            // keep data in field
            session.setAttribute("username", username);

            Customer customer = custDAO.getCustomerByUsername(username);
            if (customer != null) {
                session.setAttribute("customer", customer);
            } else {
                session.setAttribute("errorMessage", "The username does not exist. ");
            }
            res.sendRedirect(req.getContextPath() + "/account?action=forgotPassword");

        } else if (action.equals("verifySecurityQuestion")) {
            Customer customer = (Customer) session.getAttribute("customer");

            String answer = req.getParameter("securityAnswer");

            if (answer.equals(customer.getSecurityAnswer())) {
                res.sendRedirect(req.getContextPath() + "/account?action=resetPassword");
            } else {
                session.setAttribute("errorMessage", "Incorrect answer. Please try again. ");
                res.sendRedirect(req.getContextPath() + "/account?action=forgotPassword");
            }
        } else if (action.equals("resetPassword")) {

            Customer customer = (Customer) session.getAttribute("customer");

            // input parameter
            String newPassword = req.getParameter("newPassword");
            String confirmPassword = req.getParameter("confirmPassword");

            try {
                custDAO.resetPassword(customer, newPassword, confirmPassword);

                session.setAttribute("successMessage", "Password has been reset successfully! ");
                res.sendRedirect(req.getContextPath() + "/account?action=login");

            } catch (Exception ex) {

                session.setAttribute("errorMessage", ex.getMessage());

                res.sendRedirect(req.getContextPath() + "/account?action=resetPassword");
            }
        }
    }
}
