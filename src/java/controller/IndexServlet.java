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
import java.util.List;
import model.dao.CategoryDAO;
import model.dao.OrderDAO;
import model.dao.ProductDAO;
import model.dao.SlideshowDAO;
import model.entity.Slideshow;
import model.entity.Product;

/**
 *
 * @author jieer
 */
@WebServlet("/index")
public class IndexServlet extends HttpServlet {

    @EJB
    private ProductDAO productDAO;
    @EJB
    private SlideshowDAO slideshowDAO;
    @EJB
    private OrderDAO orderDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String action = (String) request.getParameter("action");

        if (action == null) {
            List<Slideshow> slideShowList = slideshowDAO.getActiveSlideshows();
            session.setAttribute("slideshowList", slideShowList);
            Product bestSellingProduct = orderDAO.getBestSellingProductOfCurrentMonth();
            request.setAttribute("bestSellingProduct", bestSellingProduct);

            // Get top 6 selling categories (parentId = 7)
            List<Object[]> topCategories = orderDAO.getTopSellingCategoriesOfCurrentMonth(6);
            request.setAttribute("topCategories", topCategories);

            // Get best 4 selling products for each category
            java.util.Map<Integer, java.util.List<Product>> categoryProductsMap = new java.util.HashMap<>();
            for (Object[] cat : topCategories) {
                Integer categoryId = (Integer) cat[0];
                List<Product> products = orderDAO.getBestSellingProductsOfCategoriesCurrentMonth(java.util.Collections.singletonList(categoryId), 4);
                categoryProductsMap.put(categoryId, products);
            }
            request.setAttribute("categoryProductsMap", categoryProductsMap);

            // Get 4 latest products with parent category 7 for new arrivals
            List<Product> newArrivals = productDAO.getLatestProductsByParentCategory(4);
            request.setAttribute("newArrivals", newArrivals);

            request.getRequestDispatcher("/views/frontendPortal/index.jsp").forward(request, response);
        
        } else if (action.equals("aboutUs")) {
            request.getRequestDispatcher("/views/frontendPortal/aboutUs.jsp").forward(request, response);
        
        } else if (action.equals("outlet")) {
            request.getRequestDispatcher("/views/frontendPortal/outlet.jsp").forward(request, response);
        }
    }

}
