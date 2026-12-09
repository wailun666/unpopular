package controller;

import jakarta.ejb.EJB;

import java.io.IOException;
import java.math.BigDecimal;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.dao.DiscountDAO;
import model.entity.Discounts;

@WebServlet(name = "DiscountServlet", urlPatterns = {"/cms/discount"})
public class DiscountServlet extends HttpServlet {

    @EJB
    private DiscountDAO discountDAO;

    private final SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            // Deactivate expired discounts on every request
            discountDAO.deactivateExpiredDiscounts();

            switch (action) {
                case "list":
                    listDiscounts(request, response);
                    break;
                case "add":
                    showAddForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                default:
                    listDiscounts(request, response);
                    break;
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Error: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/discount?action=list");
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
                    addDiscount(request, response);
                    break;
                case "edit":
                    updateDiscount(request, response);
                    break;
                case "deactivate":
                    updateDiscountStatus(request, response, false);
                    break;
                case "activate":
                    updateDiscountStatus(request, response, true);
                    break;
                default:
                    listDiscounts(request, response);
                    break;
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Error: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/discount?action=list");
        }
    }

    private void listDiscounts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String code = request.getParameter("code");
        String discountType = request.getParameter("discountType");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");
        String isActiveStr = request.getParameter("isActive");

        Boolean isActive = null;
        if (isActiveStr != null && !isActiveStr.isEmpty()) {
            isActive = Boolean.valueOf(isActiveStr);
        }

        List<Discounts> discounts = discountDAO.findDiscountsByCriteria(code, discountType, startDateStr, endDateStr, isActive);
        request.setAttribute("discounts", discounts);
        request.getRequestDispatcher("/views/backendPortal/discountList.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        clearFormSessionAttributes(request.getSession());

        request.setAttribute("optional", "add");
        request.getRequestDispatcher("/views/backendPortal/discountForm.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        clearFormSessionAttributes(request.getSession());

        request.setAttribute("optional", "edit");
        String discountId = request.getParameter("discountId");

        if (discountId != null && !discountId.isEmpty()) {
            Discounts discount = discountDAO.getDiscountById(Integer.parseInt(discountId));
            request.setAttribute("discount", discount);
        }

        request.getRequestDispatcher("/views/backendPortal/discountForm.jsp").forward(request, response);
    }

    private boolean validateDiscount(HttpServletRequest request, HttpSession session) {
        String code = request.getParameter("code");
        String discountType = request.getParameter("discountType");
        String value = request.getParameter("value");
        String minSpend = request.getParameter("minSpend");
        String description = request.getParameter("description");
        String startDate = request.getParameter("startDate");
        String endDate = request.getParameter("endDate");
        String isActiveStr = request.getParameter("isActive");

        session.setAttribute("form_code", code);
        session.setAttribute("form_discountType", discountType);
        session.setAttribute("form_value", value);
        session.setAttribute("form_minSpend", minSpend);
        session.setAttribute("form_description", description);
        session.setAttribute("form_startDate", startDate);
        session.setAttribute("form_endDate", endDate);
        session.setAttribute("form_isActive", isActiveStr);

        if (code == null || code.trim().isEmpty()) {
            session.setAttribute("errorMessage", "Discount code cannot be empty");
            return false;
        }

        if (discountType == null || discountType.trim().isEmpty()) {
            session.setAttribute("errorMessage", "Discount type cannot be empty");
            return false;
        }

        try {
            BigDecimal valueNum = new BigDecimal(value);
            if (valueNum.compareTo(BigDecimal.ZERO) <= 0) {
                session.setAttribute("errorMessage", "Discount value must be greater than 0");
                return false;
            }

            if ("percentage".equals(discountType) && valueNum.compareTo(new BigDecimal("100")) > 0) {
                session.setAttribute("errorMessage", "Percentage discount cannot exceed 100%");
                return false;
            }
        } catch (NumberFormatException e) {
            session.setAttribute("errorMessage", "Invalid discount value");
            return false;
        }

        if (startDate == null || startDate.trim().isEmpty() || endDate == null || endDate.trim().isEmpty()) {
            session.setAttribute("errorMessage", "Start and end dates cannot be empty");
            return false;
        }

        try {
            Date start = dateFormat.parse(startDate);
            Date end = dateFormat.parse(endDate);
            Date today = new Date();

            // Check if end date is in the past
            if (end.before(today)) {
                session.setAttribute("errorMessage", "End date cannot be in the past");
                return false;
            }

            if (start.after(end)) {
                session.setAttribute("errorMessage", "Start date cannot be after end date");
                return false;
            }
        } catch (ParseException e) {
            session.setAttribute("errorMessage", "Invalid date format");
            return false;
        }

        return true;
    }

    private void addDiscount(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        if (!validateDiscount(request, session)) {
            response.sendRedirect(request.getContextPath() + "/cms/discount?action=add");
            return;
        }
        String discountType = request.getParameter("discountType");
        String code = request.getParameter("code");
        int minSpend = Integer.parseInt(request.getParameter("minSpend"));
        int value = Integer.parseInt(request.getParameter("value"));
        Discounts existingDiscount = discountDAO.getDiscountByCode(code);
        if (!discountType.equals("percentage")) {
            if (value > minSpend) {
                session.setAttribute("errorMessage", "Discount value cannot exceed minimum spend");
                response.sendRedirect(request.getContextPath() + "/cms/discount?action=add");
                return;
            }
        }
        if (existingDiscount != null) {
            session.setAttribute("errorMessage", "Discount code already exists");
            response.sendRedirect(request.getContextPath() + "/cms/discount?action=add");
            return;
        }

        try {
            Discounts discount = new Discounts();
            discount.setCode(code);
            discount.setDescription(request.getParameter("description"));
            discount.setDiscountType(request.getParameter("discountType"));
            discount.setValue(new BigDecimal(request.getParameter("value")));
            discount.setMinSpend(new BigDecimal(request.getParameter("minSpend")));
            discount.setStartDate(dateFormat.parse(request.getParameter("startDate")));
            discount.setEndDate(dateFormat.parse(request.getParameter("endDate")));
            discount.setIsActive(true);

            discountDAO.addDiscount(discount);

            clearFormSessionAttributes(session);

            session.setAttribute("successMessage", "Discount added successfully");
            response.sendRedirect(request.getContextPath() + "/cms/discount?action=list");
        } catch (Exception e) {
            session.setAttribute("errorMessage", "Error adding discount: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/discount?action=add");
        }
    }

    private void updateDiscount(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        if (!validateDiscount(request, session)) {
            response.sendRedirect(request.getContextPath() + "/cms/discount?action=edit&discountId="
                    + request.getParameter("discountId"));
            return;
        }

        try {
            int discountId = Integer.parseInt(request.getParameter("discountId"));
            Discounts discount = discountDAO.getDiscountById(discountId);

            if (discount == null) {
                session.setAttribute("errorMessage", "Discount not found");
                response.sendRedirect(request.getContextPath() + "/cms/discount?action=list");
                return;
            }

            String code = request.getParameter("code");
            if (!code.equals(discount.getCode())) {
                Discounts existingDiscount = discountDAO.getDiscountByCode(code);
                if (existingDiscount != null) {
                    session.setAttribute("errorMessage", "Discount code already exists");
                    response.sendRedirect(request.getContextPath() + "/cms/discount?action=edit&discountId=" + discountId);
                    return;
                }
            }
            BigDecimal minSpend = new BigDecimal(request.getParameter("minSpend"));
            BigDecimal value = new BigDecimal(request.getParameter("value"));
            String discountType = request.getParameter("discountType");
            if (!discountType.equals("percentage")) {
                if (value.compareTo(minSpend) > 0) {
                    session.setAttribute("errorMessage", "Discount value cannot exceed minimum spend");
                    response.sendRedirect(request.getContextPath() + "/cms/discount?action=edit&discountId=" + discountId);
                    return;
                }
            }
            discount.setCode(code);
            discount.setDescription(request.getParameter("description"));
            discount.setDiscountType(request.getParameter("discountType"));
            discount.setValue(new BigDecimal(request.getParameter("value")));
            discount.setMinSpend(new BigDecimal(request.getParameter("minSpend")));
            discount.setStartDate(dateFormat.parse(request.getParameter("startDate")));
            discount.setEndDate(dateFormat.parse(request.getParameter("endDate")));

            String isActiveStr = request.getParameter("isActive");
            if (isActiveStr != null && !isActiveStr.isEmpty()) {
                discount.setIsActive(Boolean.valueOf(isActiveStr));
            }

            discountDAO.updateDiscount(discount);

            clearFormSessionAttributes(session);

            session.setAttribute("successMessage", "Discount updated successfully");
            response.sendRedirect(request.getContextPath() + "/cms/discount?action=list");
        } catch (Exception e) {
            session.setAttribute("errorMessage", "Error updating discount: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/discount?action=edit&discountId="
                    + request.getParameter("discountId"));
        }
    }

    private void updateDiscountStatus(HttpServletRequest request, HttpServletResponse response, boolean status)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        try {
            int discountId = Integer.parseInt(request.getParameter("discountId"));
            discountDAO.updateDiscountStatus(discountId, status);
            if (status) {
                session.setAttribute("successMessage", "Discount activated successfully");
            } else {
                session.setAttribute("successMessage", "Discount deactivated successfully");
            }
            response.sendRedirect(request.getContextPath() + "/cms/discount?action=list");
        } catch (Exception e) {
            session.setAttribute("errorMessage", "Error deactivating discount: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/discount?action=list");
        }
    }

    private void clearFormSessionAttributes(HttpSession session) {
        session.removeAttribute("form_code");
        session.removeAttribute("form_discountType");
        session.removeAttribute("form_value");
        session.removeAttribute("form_minSpend");
        session.removeAttribute("form_description");
        session.removeAttribute("form_startDate");
        session.removeAttribute("form_endDate");
        session.removeAttribute("form_isActive");
    }
}
