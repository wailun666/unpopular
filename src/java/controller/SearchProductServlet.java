package controller;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import model.entity.Product;
import model.dao.ProductDAO;


@WebServlet("/search")
public class SearchProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    @EJB
    private ProductDAO productDAO;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Set response type
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        
        try {
            // Get search query parameter
            String searchQuery = request.getParameter("query");
            
            if (searchQuery == null || searchQuery.trim().isEmpty()) {
               System.out.println("tak ada record");// Return empty array if query is empty
                return;
            }
            
            // Create DAO and search for products
          
            List<Product> products = productDAO.searchProducts(searchQuery);
            
            // Create JSON manually
            StringBuilder jsonBuilder = new StringBuilder("[");
            
            for (int i = 0; i < products.size(); i++) {
                Product product = products.get(i);
                
                if (i > 0) {
                    jsonBuilder.append(",");
                }
                
                jsonBuilder.append("{");
                jsonBuilder.append("\"productId\":\"").append(product.getProductId()).append("\",");
                jsonBuilder.append("\"productName\":\"").append(escapeJson(product.getProductName())).append("\",");
                jsonBuilder.append("\"imagePath\":\"").append(escapeJson(request.getContextPath() + product.getProductImage())).append("\",");
                jsonBuilder.append("\"price\":").append(product.getProductPrice());
                jsonBuilder.append("}");
            }
            
            jsonBuilder.append("]");
            
            // Send JSON response
            out.print(jsonBuilder.toString());
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"error\":\"Search failed: " + escapeJson(e.getMessage()) + "\"}");
        } finally {
            out.flush();
        }
    }
    
    // Helper method to escape JSON string values
    private String escapeJson(String input) {
        if (input == null) {
            return "";
        }
        
        return input.replace("\\", "\\\\")
                   .replace("\"", "\\\"")
                   .replace("\n", "\\n")
                   .replace("\r", "\\r")
                   .replace("\t", "\\t");
    }
}