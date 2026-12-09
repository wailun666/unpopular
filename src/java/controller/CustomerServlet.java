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
import model.dao.CustomerDAO;
import model.entity.Address;
import model.entity.Customer;

@WebServlet("/cms/customer")
public class CustomerServlet extends HttpServlet {

    @EJB
    private CustomerDAO custDAO;

    public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession();

        String action = req.getParameter("action");

        if (action == null) {
            session.removeAttribute("customer");

            String filterUsername = req.getParameter("filterUsername");
            String filterName = req.getParameter("filterName");
            String filterEmail = req.getParameter("filterEmail");
            String filterContactNumber = req.getParameter("filterContactNumber");
            String filterStatus = req.getParameter("filterStatus");

            int page = 1;
            int itemsPerPage = 10;

            try {
                String pageStr = req.getParameter("page");
                if (pageStr != null && !pageStr.isEmpty()) {
                    page = Integer.parseInt(pageStr);
                }
            } catch (NumberFormatException e) {

            }

            List<Customer> allCustomers = custDAO.getCustomerList(filterUsername, filterName, filterEmail, filterContactNumber, filterStatus);

            int totalItems = allCustomers.size();
            int totalPages = (int) Math.ceil((double) totalItems / itemsPerPage);
            int startIndex = (page - 1) * itemsPerPage;
            int endIndex = Math.min(startIndex + itemsPerPage, totalItems);

            List<Customer> paginatedCustomer = allCustomers.subList(startIndex, endIndex);

            req.setAttribute("filterUsername", filterUsername);
            req.setAttribute("filterName", filterName);
            req.setAttribute("filterEmail", filterEmail);
            req.setAttribute("filterContactNumber", filterContactNumber);
            req.setAttribute("filterStatus", filterStatus);
            req.setAttribute("currentPage", page);
            req.setAttribute("totalPages", totalPages);
            req.setAttribute("pageUrl",
                    "customer?"
                            + (filterUsername != null ? "filterUsername=" + filterUsername + "&" : "")
                            + (filterName != null ? "filterName=" + filterName + "&" : "")
                            + (filterEmail != null ? "filterEmail=" + filterEmail + "&" : "")
                            + (filterContactNumber != null ? "filterContactNumber=" + filterContactNumber + "&" : "")
                            + (filterStatus != null ? "filterStatus=" + filterStatus + "&" : "")
                            + "page=");
            req.setAttribute("customerList", paginatedCustomer);
            req.getRequestDispatcher("/views/backendPortal/customerList.jsp").forward(req, res);

        } else if (action.equals("add")) {
            Integer id = custDAO.getLastCustomerID();
            req.setAttribute("id", id == null ? 1 : id + 1);
            req.getRequestDispatcher("/views/backendPortal/addCustomer.jsp").include(req, res);

        } else if (action.equals("edit")) {
            // get id from URL
            int custId = Integer.parseInt(req.getParameter("id"));

            Customer cust = custDAO.getCustomerByID(custId);

            req.setAttribute("customer", cust);
            req.getRequestDispatcher("/views/backendPortal/editCustomer.jsp").forward(req, res);

        } else if (action.equals("delete")) {
            // get id from URL
            int id = Integer.parseInt(req.getParameter("id"));

            custDAO.deleteCustomer(id);

            session.setAttribute("successMessage", String.format("Customer %05d information deleted! ", id));
            res.sendRedirect(req.getContextPath() + "/cms/customer");

        } else if (action.equals("address")) {
            // get id from URL
            int id = Integer.parseInt(req.getParameter("id"));
            Customer customer = custDAO.getCustomerByID(id);

            List<Address> addressList = custDAO.findAddressByCustomer(customer);

            req.setAttribute("addressList", addressList);
            req.setAttribute("customer", customer);
            req.getRequestDispatcher("/views/backendPortal/addressList.jsp").include(req, res);

        } else if (action.equals("addAddress")) {
            // get id from URL
            int id = Integer.parseInt(req.getParameter("id"));
            Customer customer = custDAO.getCustomerByID(id);
            req.setAttribute("customer", customer);
            req.getRequestDispatcher("/views/backendPortal/addAddress.jsp").forward(req, res);

        } else if (action.equals("deleteAddress")) {
            // get id from URL
            int addressId = Integer.parseInt(req.getParameter("addressId"));
            int custId = Integer.parseInt(req.getParameter("custId"));
            custDAO.deleteAddress(addressId);

            session.setAttribute("successMessage", String.format("Address %05d deleted! ", addressId));
            req.getRequestDispatcher("/cms/customer?action=address&id=" + custId).forward(req, res);
        } else {
            res.sendRedirect(req.getContextPath() + "/404.jsp");
        }
    }

    public void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        // session
        HttpSession session = req.getSession();

        String action = req.getParameter("action");

        if (action.equals("add")) {

            // input parameter
            Customer cust = new Customer();
            cust.setGender(req.getParameter("gender"));
            cust.setName(req.getParameter("name"));
            cust.setBirthdate(Date.valueOf(req.getParameter("birthdate")));
            cust.setEmail(req.getParameter("email"));
            cust.setContactNumber(req.getParameter("contactNumber"));

            try {
                cust = this.custDAO.addCust(cust);

                session.setAttribute("successMessage", String.format("Customer %05d added! ", cust.getCustomerId()));
                res.sendRedirect(req.getContextPath() + "/cms/customer");
            } catch (Exception ex) {
                // keep data entered in fields
                session.setAttribute("customer", cust);

                session.setAttribute("errorMessage", ex.getMessage());
                res.sendRedirect(req.getContextPath() + "/cms/customer?action=add");
            }

        } else if (action.equals("edit")) {
            // get id from url
            int id = Integer.parseInt(req.getParameter("id"));
            // old details
            Customer oldCust = custDAO.getCustomerByID(id);
            // new details
            Customer newCust = new Customer();
            newCust.setGender(req.getParameter("gender"));
            newCust.setName(req.getParameter("name"));
            newCust.setBirthdate(Date.valueOf(req.getParameter("birthdate")));
            newCust.setContactNumber(req.getParameter("contactNumber"));
            newCust.setEmail(req.getParameter("email"));

            try {
                // update to db
                custDAO.editCustomer(oldCust, newCust);
                session.removeAttribute("customer");

                // session attribute
                session.setAttribute("successMessage", String.format("Customer %05d information updated! ", oldCust.getCustomerId()));
                res.sendRedirect("customer");
            } catch (Exception ex) {
                // keep data entered in fields
                session.setAttribute("customer", newCust);

                session.setAttribute("errorMessage", ex.getMessage());
                res.sendRedirect(req.getContextPath() + "/cms/customer?action=edit&id=" + oldCust.getCustomerId());
            }
        } else if (action.equals("addAddress")) {
            // get id from url
            int id = Integer.parseInt(req.getParameter("id"));
            // get customer
            Customer customer = custDAO.getCustomerByID(id);
            // input parameter
            Address address = new Address();
            address.setAddress(req.getParameter("address"));
            address.setPostcode(req.getParameter("postcode"));
            address.setCity(req.getParameter("city"));
            address.setState(req.getParameter("state"));
            address.setDefaultAddress((req.getParameter("defaultAddress") != null));

            // get customer
            address.setCustomerId(customer);

            try {
                address = custDAO.addAddress(address);
                session.removeAttribute("address");

                // success
                session.setAttribute("addSuccess", "true");
                session.setAttribute("successMessage", String.format("New address %05d added! ", address.getAddressId()));
                res.sendRedirect(req.getContextPath() + "/cms/customer?action=address&id=" + customer.getCustomerId());

            } catch (Exception ex) {
                // keep data entered in fields
                session.setAttribute("address", address);

                session.setAttribute("errorMessage", ex.getMessage());
                res.sendRedirect(req.getContextPath() + "/cms/customer?action=addAddress&id=" + customer.getCustomerId());
            }
        }
    }
}
