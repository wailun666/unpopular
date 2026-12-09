/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import jakarta.ejb.EJB;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.util.List;
import model.dao.RatingDAO;
import model.entity.Rating;
import model.entity.User;

/**
 *
 * @author Wong Yan Thong
 */
//bu yong kan session 
@WebServlet("/cms/rating")
public class RatingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    @EJB
    private RatingDAO ratingDao;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        String action = req.getParameter("action");
        if (null != action) {
            switch (action) {
                case "retrieve":
                    try {
                        String productName = req.getParameter("prodName"); 
                        String customerUsername = req.getParameter("custName");
                        String statusStr = req.getParameter("status");
                        String trashStr = req.getParameter("trash");
                        String repliedByStr = req.getParameter("repliedBy");
                        String starStr = req.getParameter("star");
                        Integer repliedBy = null;

                        if (repliedByStr != null && !repliedByStr.isEmpty()) {
                            try {
                                repliedBy = Integer.parseInt(repliedByStr);
                            } catch (NumberFormatException e) {
                                throw new Exception("Please enter a valid Staff ID (must be an integer).");
                            }
                        }

                        String status = (statusStr != null && !statusStr.isEmpty()) ? statusStr : null;
                        Boolean trash = (trashStr != null && !trashStr.isEmpty()) ? Boolean.parseBoolean(trashStr) : null;
                        Integer star = (starStr != null && !starStr.isEmpty()) ? Integer.parseInt(starStr) : null;

                        List<Rating> ratingList1 = ratingDao.getFilterRating(productName, customerUsername, status, trash, repliedBy, star);

                        req.setAttribute("ratingList", ratingList1);
                        req.setAttribute("searchProductName", productName);
                        req.setAttribute("searchCustomerUsername", customerUsername);
                        req.setAttribute("searchStatus", status);
                        req.setAttribute("searchTrash", trash);
                        req.setAttribute("searchRepliedBy", repliedBy);
                        req.setAttribute("searchStar", star);
                        req.getRequestDispatcher("/views/backendPortal/viewRating.jsp").forward(req, res);
                    } catch (Exception e) {
                        req.setAttribute("errorMessage", e.getMessage());
                        req.getRequestDispatcher("/views/backendPortal/viewRating.jsp").forward(req, res);
                    }
                    break;

                case "edit":
                    int ratingId = Integer.parseInt(req.getParameter("ratingId"));

                    Rating rating = ratingDao.getRatingById(ratingId);
                    if (rating != null) {
                        req.setAttribute("rating", rating);
                        req.getRequestDispatcher("/views/backendPortal/updateRating.jsp").forward(req, res);
                    } else {
                        session.setAttribute("errorMessage", "Rating not found.");
                        res.sendRedirect("rating?action=edit");
                    }
                    break;

                case "delete":
                    try {
                        int ratingId2 = Integer.parseInt(req.getParameter("ratingId"));

                        boolean isDeleted = ratingDao.deleteRating(ratingId2);
                        if (isDeleted) {
                            session.setAttribute("successMessage", "Rating deleted successfully.");
                        } else {
                            session.setAttribute("errorMessage", "Failed to delete user.");
                        }

                        res.sendRedirect(req.getContextPath() + "/cms/rating?action=retrieve");
                    } catch (Exception e) {
                        session.setAttribute("errorMessage", "Error: " + e.getMessage());
                        res.sendRedirect(req.getContextPath() + "/cms/rating?action=retrieve");
                    }
                    break;
                default:
                    break;
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        String action = req.getParameter("action");
        if (null != action) {
            switch (action) {
                case "saveReply":
                    int ratingId = Integer.parseInt(req.getParameter("ratingId"));
                    String reply = req.getParameter("reply");

                    User user = (User) req.getSession().getAttribute("user");
                    int userId = user.getUserId(); // Accessing the user ID from the User object

                    Rating updatedRating = ratingDao.updateRating(ratingId, reply, userId);
                    if (updatedRating != null) {
                        session.setAttribute("successMessage", "Rating updated successfully.");
                    } else {
                        session.setAttribute("errorMessage", "Failed to update the rating.");
                    }
                    res.sendRedirect(req.getContextPath() + "/cms/rating?action=retrieve");
                    break;
                default:
                    break;
            }
        }

    }
}
