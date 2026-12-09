/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import jakarta.ejb.EJB;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.dao.OrderDAO;
import model.dao.RatingDAO;
import model.entity.OrderDetails;
import model.entity.Rating;

/**
 *
 * @author Wong Yan Thong
 */
@WebServlet("/rateOrder")
public class RatingFEServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    
    @EJB
    private RatingDAO ratingDao;
    
    @EJB
    private OrderDAO orderDao;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (null != action) {
            switch (action) {
                case "submit":
                    try {
                        int orderDetailsId = Integer.parseInt(req.getParameter("orderDetailId"));
                        int ratingValue = Integer.parseInt(req.getParameter("rating"));
                        String comment = req.getParameter("comment");

                        // Get OrderDetails entity
                        OrderDetails selectedOrderDetail = orderDao.getOrderDetailsById(orderDetailsId);
                        if (selectedOrderDetail == null) {
                            req.getSession().setAttribute("errorMessage", "Order details not found");
                            res.sendRedirect(req.getContextPath() + "/profile?action=orderHistory");
                            return;
                        }
                        
                        // Create new rating
                        Rating newRating = new Rating();
                        newRating.setOrderDetailsId(selectedOrderDetail);
                        newRating.setRating(ratingValue);
                        newRating.setComment(comment);
                        newRating.setTrash(false);
                        newRating.setStatus(false);
                        
                        // Save rating
                        ratingDao.saveRating(newRating);
                        
                        // Update order details as rated
                        selectedOrderDetail.setIsRated(true);
                        orderDao.editOrderDetails(selectedOrderDetail);
                        
                        req.getSession().setAttribute("successMessage", "Rating submitted successfully");
                        res.sendRedirect(req.getContextPath() + "/profile?action=orderHistory");
                    } catch (Exception e) {
                        e.printStackTrace();
                        req.getSession().setAttribute("errorMessage", "Failed to submit rating: " + e.getMessage());
                        res.sendRedirect(req.getContextPath() + "/profile?action=orderHistory");
                    }
                    break;
                case "update":
                    try {
                        int orderDetailsId = Integer.parseInt(req.getParameter("orderDetailsId"));
                        String updatedComment = req.getParameter("comment");

                        // Retrieve existing rating by orderDetailsId
                        Rating existingRating = ratingDao.getRatingByOrderDetailsId(orderDetailsId);

                        if (existingRating != null) {
                            existingRating.setComment(updatedComment);
                            existingRating.setReply(null); 
                            existingRating.setRepliedBy(null);
                            existingRating.setStatus(false);
                            existingRating.setTrash(false);
                            ratingDao.updateComment(existingRating); // Save updated comment only
                            req.getSession().setAttribute("successMessage", "Comment updated successfully!");
                            res.sendRedirect(req.getContextPath() + "/profile?action=orderHistory");
                        } else {
                            req.getSession().setAttribute("errorMessage", "Rating not found for update.");
                            res.sendRedirect(req.getContextPath() + "/profile?action=orderHistory");
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                        req.getSession().setAttribute("errorMessage", "Error updating comment: " + e.getMessage());
                        res.sendRedirect(req.getContextPath() + "/profile?action=orderHistory");
                    }
                    break;
            }
        }
    }
}
