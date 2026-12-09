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
import java.util.List;
import model.entity.Category;
import model.dao.CategoryDAO;
import model.entity.Product;
import model.dao.ProductDAO;

/**
 *
 * @author wailu
 */
@WebServlet("/cms/category")
public class CategoryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    @EJB
    private CategoryDAO categoryDAO;
    @EJB
    private ProductDAO productDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if (null == action) {
            int page = 1;
            int itemsPerPage = 10;  // Default items per page for admin table
            
            try {
                String pageStr = request.getParameter("page");
                if (pageStr != null && !pageStr.isEmpty()) {
                    page = Integer.parseInt(pageStr);
                }
            } catch (NumberFormatException e) {
                // Keep default values if parsing fails
            }
            
            List<Category> allCategories = categoryDAO.getCategories();
            
            // Calculate pagination
            int totalItems = allCategories.size();
            int totalPages = (int) Math.ceil((double) totalItems / itemsPerPage);
            int startIndex = (page - 1) * itemsPerPage;
            int endIndex = Math.min(startIndex + itemsPerPage, totalItems);
            
            List<Category> paginatedCategories = allCategories.subList(startIndex, endIndex);
            
            request.setAttribute("categories", paginatedCategories);
            request.setAttribute("currentPage", page);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("pageUrl", "category?page=");
            request.getRequestDispatcher("/views/backendPortal/category.jsp").forward(request, response);
        } else {
            switch (action) {
                case "new":
                    request.setAttribute("categories", categoryDAO.getCategories());
                    int nextCategoryId = categoryDAO.getLatestCategoryId()+ 1;
                    request.setAttribute("nextCategoryId", nextCategoryId);
                    request.getRequestDispatcher("/views/backendPortal/categoryAdd.jsp").forward(request, response);
                    break;
                case "edit":
                    request.setAttribute("categories", categoryDAO.getCategories());
                    int categoryId = Integer.parseInt(request.getParameter("id"));
                    request.setAttribute("category", categoryDAO.findByCategoryId(categoryId));
                    request.getRequestDispatcher("/views/backendPortal/categoryAdd.jsp").forward(request, response);
                    break;
                case "delete":
                    try {
                        int categoryId1 = Integer.parseInt(request.getParameter("id"));
                        Category checkCategory = new Category();
                        checkCategory.setCategoryId(categoryId1); 
                        List<Product> products = productDAO.findByProductCategoryId(checkCategory);
                        if (products != null && !products.isEmpty()) {
                            request.getSession().setAttribute("errorMessage", "Category ID: " + categoryId1 + " cannot be deleted because products are still assigned to it.");
                            response.sendRedirect("category");
                        } else {
                            categoryDAO.deleteCategory(categoryId1);
                            request.getSession().setAttribute("successMessage", "Category ID: " + categoryId1 + " has been successfully deleted!");
                            response.sendRedirect("category");
                        }

                    } catch (IOException | NumberFormatException e) {
                        request.getSession().setAttribute("errorMessage", "Failed to delete category: " + e.getMessage());
                        response.sendRedirect("category");
                    }
                    break;
                default:
                    List<Category> categoryList = categoryDAO.getCategories();
                    request.setAttribute("categories", categoryList);
                    request.getRequestDispatcher("/views/backendPortal/category.jsp").forward(request, response);
                    break;
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if (null == action) {
            response.sendRedirect("category");
        } else {
            switch (action) {
                case "new":
                    try {
                        String name = request.getParameter("categoryName");
                        String description = request.getParameter("categoryDescription");
                        int parentId = Integer.parseInt(request.getParameter("parentId"));

                        if (name == null || name.trim().isEmpty()) {
                            throw new ServletException("Category name is required");
                        }

                        Category category = new Category();
                        category.setCategoryName(name);
                        category.setCategoryDescription(description);
                        Category parentCategory = categoryDAO.findByCategoryId(parentId);
                        category.setParentId(parentCategory);
                        categoryDAO.insertCategory(category);

                        request.getSession().setAttribute("successMessage", "Category has been successfully added!");
                        response.sendRedirect(request.getContextPath() + "/cms/category");
                    } catch (ServletException | IOException e) {
                        request.getSession().setAttribute("errorMessage", "Error adding category: " + e.getMessage());
                        request.getRequestDispatcher("/views/backendPortal/categoryAdd.jsp").forward(request, response);
                    }
                    break;
                case "update":
                    try {
                        String categoryIdStr = request.getParameter("categoryId");
                        String name = request.getParameter("categoryName");
                        String description = request.getParameter("categoryDescription");
                        if (categoryIdStr == null || categoryIdStr.trim().isEmpty()
                                || name == null || name.trim().isEmpty()) {
                            throw new ServletException("Required fields are missing");
                        }

                        int categoryId = Integer.parseInt(categoryIdStr);

                        Category category = categoryDAO.findByCategoryId(categoryId);
                        category.setCategoryName(name);
                        category.setCategoryDescription(description);

                        categoryDAO.updateCategory(category);

                        request.getSession().setAttribute("successMessage", "Category with ID: " + categoryId + " has been successfully updated!");
                        response.sendRedirect(request.getContextPath() + "/cms/category");
                    } catch (ServletException | IOException | NumberFormatException e) {
                        request.getSession().setAttribute("errorMessage", "Error updating category: " + e.getMessage());
                        request.getRequestDispatcher("/views/backendPortal/categoryAdd.jsp").forward(request, response);
                    }
                    break;
                default:
                    response.sendRedirect("category");
                    break;
            }
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
