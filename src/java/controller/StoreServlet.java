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
import java.util.HashMap;
import java.util.Map;
import model.dao.CategoryDAO;
import model.entity.Product;
import model.dao.ProductDAO;
import model.dao.RatingDAO;
import model.dao.OrderDAO;
import model.entity.Category;
import model.entity.Customer;

@WebServlet("/store")
public class StoreServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @EJB
    private ProductDAO productDAO;

    @EJB
    private CategoryDAO categoryDAO;
    
    @EJB
    private RatingDAO ratingDAO;

    @EJB
    private OrderDAO orderDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        List<Product> relatedProducts;
        HttpSession session = request.getSession();

        try {
            if (null == action) {
                List<Product> products = productDAO.getAllProducts();
                // Sort: book (parent category id = 7) first
                products.sort((p1, p2) -> {
                    Integer parent1 = (p1.getProductCategoryId() != null && p1.getProductCategoryId().getParentId() != null) ? p1.getProductCategoryId().getParentId().getCategoryId() : null;
                    Integer parent2 = (p2.getProductCategoryId() != null && p2.getProductCategoryId().getParentId() != null) ? p2.getProductCategoryId().getParentId().getCategoryId() : null;
                    boolean isBook1 = parent1 != null && parent1 == 7;
                    boolean isBook2 = parent2 != null && parent2 == 7;
                    if (isBook1 == isBook2) return 0;
                    return isBook1 ? -1 : 1;
                });
                
                int page = 1;
                int itemsPerPage = 12;
                
                try {
                    String pageStr = request.getParameter("page");
                    String itemsPerPageStr = request.getParameter("itemsPerPage");
                    
                    if (pageStr != null && !pageStr.isEmpty()) {
                        page = Integer.parseInt(pageStr);
                    }
                    if (itemsPerPageStr != null && !itemsPerPageStr.isEmpty()) {
                        itemsPerPage = Integer.parseInt(itemsPerPageStr);
                    }
                } catch (NumberFormatException e) {

                }
                
                // Calculate pagination
                int totalItems = products.size();
                int totalPages = (int) Math.ceil((double) totalItems / itemsPerPage);
                int startIndex = (page - 1) * itemsPerPage;
                int endIndex = Math.min(startIndex + itemsPerPage, totalItems);
                
                List<Product> paginatedProducts = products.subList(startIndex, endIndex);
                
                request.setAttribute("products", paginatedProducts);
                request.setAttribute("categories", categoryDAO.getCategories());
                request.setAttribute("currentPage", page);
                request.setAttribute("totalPages", totalPages);
                request.setAttribute("itemsPerPage", itemsPerPage);
                
                request.getRequestDispatcher("/views/frontendPortal/store.jsp").forward(request, response);
            } else {
                switch (action) {
                    case "viewProduct":
                        String categoryName="";
                        String idParam = request.getParameter("id");
                        
                        if (idParam != null && !idParam.isEmpty()) {
                            int id = Integer.parseInt(idParam);
                            Product product = productDAO.findByProductId(id);
                            List <Category> category = categoryDAO.getCategories();
                            for(Category c :category){
                                if(product.getProductCategoryId() != null && 
                                   c.getCategoryId().equals(product.getProductCategoryId().getCategoryId())){
                                    categoryName = c.getCategoryName();                                
                                    break;  // Exit loop once found
                                }
                            }
                                        
                      
                            if (product != null) {
                                relatedProducts = productDAO.findByProductCategoryId(product.getProductCategoryId());
                                relatedProducts.removeIf(p -> p.getProductId() == product.getProductId());
                                if (relatedProducts.size() > 4) {
                                    relatedProducts = relatedProducts.subList(0, 4);
                                }
                                
                                Customer customer = (Customer) session.getAttribute("loginCust");
                                int customerId = -1; // default invalid ID

                                if (customer != null) {
                                    customerId = customer.getCustomerId();
                                } 
                                
                                List<Object[]> ratingData = ratingDAO.getRatingAndCommentsByProduct(id);
                                Map<Integer, Integer> ratingCountMap = new HashMap<>();
                                int totalRatings = 0;
                                int sum = 0;
                                for (Object[] row : ratingData) {
                                    int star = (Integer) row[0];
                                    ratingCountMap.put(star, ratingCountMap.getOrDefault(star, 0) + 1);
                                    sum += star * ratingCountMap.get(star); 
                                    totalRatings += ratingCountMap.get(star); 
                                }
                                double average = totalRatings != 0 ? (double) sum / totalRatings : 0;
                               
                                Map<String, Integer> ratingCountMapStr = new HashMap<>();
                                for (Map.Entry<Integer, Integer> entry : ratingCountMap.entrySet()) {
                                    ratingCountMapStr.put(String.valueOf(entry.getKey()), entry.getValue());
                                }
                                
                                Map<String, Double> ratingPercentages = new HashMap<>();
                                    for (String star : new String[]{"5", "4", "3", "2", "1"}) {
                                        int count = ratingCountMapStr.getOrDefault(star, 0);
                                        double percentage = totalRatings != 0 ? (count * 100.0) / totalRatings : 0;
                                        ratingPercentages.put(star, percentage);
                                    }

                                request.setAttribute("categoryName", categoryName);
                                request.setAttribute("product", product);
                                request.setAttribute("relatedProducts", relatedProducts);
                                request.setAttribute("customerId", customerId);
                                request.setAttribute("ratingData", ratingData);
                                request.setAttribute("ratingCountMap", ratingCountMapStr);
                                request.setAttribute("ratingPercentages", ratingPercentages);
                                request.setAttribute("average", average);
                                request.setAttribute("totalRatings", totalRatings);
                                request.getRequestDispatcher("/views/frontendPortal/productDetails.jsp").forward(request, response);
                                return;
                            }
                        }
                        response.sendError(HttpServletResponse.SC_NOT_FOUND, "Product not found");
                        break;

                    default:
                        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action");
                        break;
                }
            }
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid parameter format");
        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An error occurred");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Product> products;
        String categoryId = request.getParameter("category");
        String sortBy = request.getParameter("sort");

        int page = 1;
        int itemsPerPage = 12;
        
        try {
            String pageStr = request.getParameter("page");
            String itemsPerPageStr = request.getParameter("itemsPerPage");
            
            if (pageStr != null && !pageStr.isEmpty()) {
                page = Integer.parseInt(pageStr);
            }
            if (itemsPerPageStr != null && !itemsPerPageStr.isEmpty()) {
                itemsPerPage = Integer.parseInt(itemsPerPageStr);
            }
        } catch (NumberFormatException e) {
        }

        if (categoryId != null && !categoryId.isEmpty()) {
            products = productDAO.getFilterProduct(Integer.valueOf(categoryId), null,null);
        } else {
            products = productDAO.getAllProducts();
        }
        // Sort: book (parent category id = 7) first
        products.sort((p1, p2) -> {
            Integer parent1 = (p1.getProductCategoryId() != null && p1.getProductCategoryId().getParentId() != null) ? p1.getProductCategoryId().getParentId().getCategoryId() : null;
            Integer parent2 = (p2.getProductCategoryId() != null && p2.getProductCategoryId().getParentId() != null) ? p2.getProductCategoryId().getParentId().getCategoryId() : null;
            boolean isBook1 = parent1 != null && parent1 == 7;
            boolean isBook2 = parent2 != null && parent2 == 7;
            if (isBook1 == isBook2) return 0;
            return isBook1 ? -1 : 1;
        });

        if (sortBy != null) {
            switch (sortBy) {
                case "price-low":
                    products.sort((p1, p2) -> p1.getProductPrice().compareTo(p2.getProductPrice()));
                    break;
                case "price-high":
                    products.sort((p1, p2) -> p2.getProductPrice().compareTo(p1.getProductPrice()));
                    break;
                case "newest":
                    products.sort((p1, p2) -> {
                        if (p1.getCreatedAt() == null && p2.getCreatedAt() == null) {
                            return 0;
                        }
                        if (p1.getCreatedAt() == null) {
                            return 1; // Null dates go last
                        }
                        if (p2.getCreatedAt() == null) {
                            return -1; // Null dates go last
                        }
                        return p2.getCreatedAt().compareTo(p1.getCreatedAt());
                    });
                    break;
                case "popular":
                    java.util.List<Integer> productIds = new java.util.ArrayList<>();
                    for (Product p : products) {
                        productIds.add(p.getProductId());
                    }
                   
                    java.util.List<Product> popularProducts = orderDAO.getBestSellingProductsOfCategoriesCurrentMonth(null, products.size());
                  
                    java.util.LinkedHashSet<Integer> popularIds = new java.util.LinkedHashSet<>();
                    for (Product p : popularProducts) {
                        popularIds.add(p.getProductId());
                    }
                    products.sort((p1, p2) -> {
                        boolean pop1 = popularIds.contains(p1.getProductId());
                        boolean pop2 = popularIds.contains(p2.getProductId());
                        if (pop1 && !pop2) return -1;
                        if (!pop1 && pop2) return 1;
                        if (pop1 && pop2) {
                            // Both are popular, order by their index in popularProducts
                            return Integer.compare(
                                new java.util.ArrayList<>(popularIds).indexOf(p1.getProductId()),
                                new java.util.ArrayList<>(popularIds).indexOf(p2.getProductId())
                            );
                        }
                        return 0;
                    });
                    break;
            }
        }

        int totalItems = products.size();
        int totalPages = (int) Math.ceil((double) totalItems / itemsPerPage);
        int startIndex = (page - 1) * itemsPerPage;
        int endIndex = Math.min(startIndex + itemsPerPage, totalItems);
        
        List<Product> paginatedProducts = products.subList(startIndex, endIndex);

        request.setAttribute("category", categoryId);
        request.setAttribute("sort", sortBy);
        request.setAttribute("products", paginatedProducts);
        request.setAttribute("categories", categoryDAO.getCategories());
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("itemsPerPage", itemsPerPage);
        
        request.getRequestDispatcher("/views/frontendPortal/store.jsp").forward(request, response);
    }
}
