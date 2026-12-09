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
import java.io.File;
import java.math.BigDecimal;
import java.nio.file.Paths;
import java.util.List;
import model.dao.CategoryDAO;
import model.entity.Product;
import model.dao.ProductDAO;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.Part;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;

/**
 *
 * @author wailu
 */
@WebServlet("/cms/product")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024, // 1 MB
        maxFileSize = 1024 * 1024 * 5, // 5 MB
        maxRequestSize = 1024 * 1024 * 10 // 10 MB
)
public class ProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @EJB
    private ProductDAO productDAO;
    @EJB
    private CategoryDAO categoryDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("categories", categoryDAO.getCategories());

        String action = request.getParameter("action");
        if (null == action) {
            int page = 1;
            int itemsPerPage = 10;

            try {
                String pageStr = request.getParameter("page");
                if (pageStr != null && !pageStr.isEmpty()) {
                    page = Integer.parseInt(pageStr);
                }
            } catch (NumberFormatException e) {
                // Keep default values if parsing fails
            }

            List<Product> allProduct = productDAO.getAllProducts();

            int totalItems = allProduct.size();
            int totalPages = (int) Math.ceil((double) totalItems / itemsPerPage);
            int startIndex = (page - 1) * itemsPerPage;
            int endIndex = Math.min(startIndex + itemsPerPage, totalItems);

            List<Product> paginatedProduct = allProduct.subList(startIndex, endIndex);

            request.setAttribute("products", paginatedProduct);
            request.setAttribute("currentPage", page);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("pageUrl", "product?page=");
            request.getRequestDispatcher("/views/backendPortal/product.jsp").forward(request, response);
        } else {
            switch (action) {
                case "new":
                    if (request.getSession().getAttribute("formData") != null) {
                        request.setAttribute("formData", request.getSession().getAttribute("formData"));
                        request.getSession().removeAttribute("formData");
                    }
                    int nextProductId = productDAO.getLatestOrderId() + 1;
                    request.setAttribute("nextProductId", nextProductId);
                    request.getRequestDispatcher("/views/backendPortal/productAdd.jsp").forward(request, response);
                    break;
                case "edit":
                    int productId = Integer.parseInt(request.getParameter("id"));
                    request.setAttribute("product", productDAO.findByProductId(productId));
                    request.getRequestDispatcher("/views/backendPortal/productAdd.jsp").forward(request, response);
                    break;
                case "delete":
                    try {
                        int productId1 = Integer.parseInt(request.getParameter("id"));
                        productDAO.deleteProduct(productId1);
                        request.getSession().setAttribute("successMessage", "Product ID: " + productId1 + " has been successfully deleted!");
                        response.sendRedirect("product");
                    } catch (IOException | NumberFormatException e) {
                        request.getSession().setAttribute("errorMessage", "Failed to delete product: " + e.getMessage());
                        response.sendRedirect("product");
                    }
                    break;
                default:
                    request.getRequestDispatcher("/views/backendPortal/product.jsp").forward(request, response);
                    break;
            }
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String category = request.getParameter("category");
        String stock = request.getParameter("stock");
        String productName = request.getParameter("name");
        List<Product> filteredProducts = filterProducts(category, stock, productName);

        String action = request.getParameter("action");
        if (null == action) {
            int page = 1;
            int itemsPerPage = 10;

            try {
                String pageStr = request.getParameter("page");
                if (pageStr != null && !pageStr.isEmpty()) {
                    page = Integer.parseInt(pageStr);
                }
            } catch (NumberFormatException e) {
                // Keep default values if parsing fails
            }

            if (request.getParameter("search") != null) {
                request.getSession().setAttribute("lastCategory", category);
                request.getSession().setAttribute("lastStock", stock);
                request.getSession().setAttribute("lastProductName", productName);
            } else {
                if (category == null || category.isEmpty()) {
                    category = (String) request.getSession().getAttribute("lastCategory");
                }
                if (stock == null || stock.isEmpty()) {
                    stock = (String) request.getSession().getAttribute("lastStock");
                }
                if (productName == null || productName.isEmpty()) {
                    productName = (String) request.getSession().getAttribute("lastProductName");
                }
                filteredProducts = filterProducts(category, stock, productName);
            }

            int totalItems = filteredProducts.size();
            int totalPages = (int) Math.ceil((double) totalItems / itemsPerPage);
            int startIndex = (page - 1) * itemsPerPage;
            int endIndex = Math.min(startIndex + itemsPerPage, totalItems);

            List<Product> paginatedProducts = filteredProducts.subList(startIndex, endIndex);

            request.setAttribute("products", paginatedProducts);
            request.setAttribute("currentPage", page);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("category", category);
            request.setAttribute("stock", stock);
            request.setAttribute("name", productName);
            request.setAttribute("categories", categoryDAO.getCategories());
            request.setAttribute("isPostBack", true); // Flag to indicate POST method

            request.getRequestDispatcher("/views/backendPortal/product.jsp").forward(request, response);

        } else {
            switch (action) {
                case "new":
                    try {

                        Part imagePart = request.getPart("image");
                        String imageUrl = null;
                        String name = request.getParameter("productName").trim();
                        String description = request.getParameter("productDescription").trim();
                        String author = request.getParameter("productAuthor").trim();
                        String priceStr = request.getParameter("productPrice").trim();
                        String stockStr = request.getParameter("productQuantity").trim();
                        String categoryIdStr = request.getParameter("productCategory").trim();

                        if (imagePart != null && imagePart.getSize() > 0) {
                            String originalFileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
                            String lowerFileName = originalFileName.toLowerCase();

                            if (!lowerFileName.endsWith(".jpg") && !lowerFileName.endsWith(".jpeg")
                                    && !lowerFileName.endsWith(".png")) {
                                throw new ServletException("Unsupported file type.");
                            }

                            String extension = originalFileName.substring(originalFileName.lastIndexOf("."));
                            String pName = request.getParameter("productName");
                            String uniqueFileName = generateMeaningfulFileName(pName, extension);
                            String deployedPath = getServletContext().getRealPath("");
                            File deployedDir = new File(deployedPath);
                            File projectRoot = deployedDir.getParentFile().getParentFile();
                            File targetImageDir = new File(projectRoot, "web/images/upload");

                            if (!targetImageDir.exists()) {
                                targetImageDir.mkdirs();
                            }

                            File fileToSave = new File(targetImageDir, uniqueFileName);

                            try (InputStream input = imagePart.getInputStream(); OutputStream out = new FileOutputStream(fileToSave)) {
                                byte[] buffer = new byte[1024];
                                int bytesRead;
                                while ((bytesRead = input.read(buffer)) != -1) {
                                    out.write(buffer, 0, bytesRead);
                                }
                            }
                            imageUrl = "/images/upload/" + uniqueFileName;
                        }

                        if (name == null || name.isEmpty()
                                || priceStr == null || priceStr.isEmpty()
                                || stockStr == null || stockStr.isEmpty()
                                || author == null || author.isEmpty()
                                || categoryIdStr == null || categoryIdStr.isEmpty()) {
                            throw new ServletException("Required fields are missing");
                        }

                        if (Integer.parseInt(stockStr) <= 0) {
                            throw new ServletException("Stock value must be a positive number");
                        }
                        
                        // Validate price decimal places
                        if (!priceStr.matches("^\\d+(\\.\\d{0,2})?$")) {
                            throw new ServletException("Price must have maximum 2 decimal places");
                        }
                        BigDecimal price = new BigDecimal(priceStr);
                        if (price.compareTo(BigDecimal.ZERO) <= 0) {
                            throw new ServletException("Price must be greater than zero");
                        }
                        if (productDAO.isProductNameExists(name)) {
                            throw new ServletException("Product name already exists. Please use a different name.");
                        }

                        int stock1 = Integer.parseInt(stockStr);
                        int categoryId = Integer.parseInt(categoryIdStr);

                        Product product = new Product(name, price, description, author, imageUrl, stock1, categoryId);
                        productDAO.insertProduct(product);

                        request.getSession().setAttribute("successMessage", "Product has been successfully added!");
                        response.sendRedirect(request.getContextPath() + "/cms/product");

                    } catch (ServletException | IOException | NumberFormatException e) {
                        String name = request.getParameter("productName");
                        String description = request.getParameter("productDescription");
                        String author = request.getParameter("productAuthor");
                        String priceStr = request.getParameter("productPrice");
                        String stockStr = request.getParameter("productQuantity");
                        String categoryIdStr = request.getParameter("productCategory");

                        java.util.Map<String, String> formData = new java.util.HashMap<>();
                        formData.put("productName", name);
                        formData.put("productDescription", description);
                        formData.put("productAuthor", author);
                        formData.put("productPrice", priceStr);
                        formData.put("productQuantity", stockStr);
                        formData.put("productCategory", categoryIdStr);
                        request.getSession().setAttribute("formData", formData);
                        request.getSession().setAttribute("errorMessage", "Error adding product: " + e.getMessage());
                        response.sendRedirect("product?action=new");
                    }
                    break;
                case "update":
                    try {
                        String productIdStr = request.getParameter("productId");
                        String name = request.getParameter("productName");
                        String description = request.getParameter("productDescription").trim();
                        String author = request.getParameter("productAuthor").trim();
                        String priceStr = request.getParameter("productPrice").trim();
                        String oldStock = request.getParameter("productQuantity").trim();
                        String categoryIdStr = request.getParameter("productCategory").trim();
                        String operation = request.getParameter("stockType");
                        String newStock = request.getParameter("stockValue");

                        if (productIdStr == null || productIdStr.isEmpty()
                                || name == null || name.isEmpty()
                                || priceStr == null || priceStr.isEmpty()
                                || oldStock == null || oldStock.isEmpty()
                                || author == null || author.isEmpty()
                                || categoryIdStr == null || categoryIdStr.isEmpty()
                                || operation == null || operation.isEmpty()) {
                            throw new ServletException("Required fields are missing");
                        }

                        int productId = Integer.parseInt(productIdStr);
                        BigDecimal price = new BigDecimal(priceStr);
                        int currentStock = Integer.parseInt(oldStock);
                        int categoryId = Integer.parseInt(categoryIdStr);
                        
                        // Validate price decimal places
                        if (!priceStr.matches("^\\d+(\\.\\d{0,2})?$")) {
                            throw new ServletException("Price must have maximum 2 decimal places");
                        }
                        if (price.compareTo(BigDecimal.ZERO) <= 0) {
                            throw new ServletException("Price must be greater than zero");
                        }

                        Product existingProduct = productDAO.findByProductId(productId);
                        if (existingProduct == null) {
                            throw new ServletException("Product not found");
                        }

                        if (!existingProduct.getProductName().equals(name) && productDAO.isProductNameExists(name)) {
                            throw new ServletException("Product name already exists. Please use a different name.");
                        }

                        // Handle stock in/out operation
                        if (newStock != null && !newStock.trim().isEmpty()) {
                            try {
                                int stockValue = Integer.parseInt(newStock);

                                if (stockValue <= 0) {
                                    throw new ServletException("Stock value must be a positive number");
                                }

                                if (operation.equals("in")) {
                                    currentStock += stockValue;
                                } else if (operation.equals("out")) {
                                    if (stockValue > currentStock) {
                                        throw new ServletException("Cannot stock out more than available quantity");
                                    }
                                    currentStock -= stockValue;
                                }
                            } catch (NumberFormatException e) {
                                throw new ServletException("Invalid stock value. Please enter a valid number");
                            }
                        }

                        String existingImageUrl = existingProduct.getProductImage();
                        Part imagePart = request.getPart("image");
                        String imageUrl = null;

                        if (imagePart != null && imagePart.getSize() > 0) {
                                String originalFileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
                                String lowerFileName = originalFileName.toLowerCase();

                                if (!lowerFileName.endsWith(".jpg") && !lowerFileName.endsWith(".jpeg")
                                        && !lowerFileName.endsWith(".png")) {
                                    throw new ServletException("Unsupported file type.");
                                }

                                String extension = originalFileName.substring(originalFileName.lastIndexOf("."));
                                String uniqueFileName = generateMeaningfulFileName(name, extension);
                                String deployedPath = getServletContext().getRealPath("");
                                File deployedDir = new File(deployedPath);
                                File projectRoot = deployedDir.getParentFile().getParentFile();
                                File targetImageDir = new File(projectRoot, "web/images/upload");

                                if (!targetImageDir.exists()) {
                                    targetImageDir.mkdirs();
                                }

                                File fileToSave = new File(targetImageDir, uniqueFileName);
                                try (InputStream input = imagePart.getInputStream(); OutputStream out = new FileOutputStream(fileToSave)) {
                                    byte[] buffer = new byte[1024];
                                    int bytesRead;
                                    while ((bytesRead = input.read(buffer)) != -1) {
                                        out.write(buffer, 0, bytesRead);
                                    }
                                }
                                imageUrl = "/images/upload/" + uniqueFileName;
                        }

                        Product product = new Product(productId, name, price, description, author, currentStock, categoryId);

                        if (imageUrl != null) {
                            product.setProductImage(imageUrl);
                        } else {
                            product.setProductImage(existingImageUrl);
                        }

                        productDAO.updateProduct(product);

                        request.getSession().setAttribute("successMessage", "Product with ID: " + productId + " has been successfully updated!");
                        response.sendRedirect(request.getContextPath() + "/cms/product");
                    } catch (ServletException | IOException | NumberFormatException e) {
                        String name = request.getParameter("productName");
                        String description = request.getParameter("productDescription");
                        String author = request.getParameter("productAuthor");
                        String priceStr = request.getParameter("productPrice");
                        String stockStr = request.getParameter("productQuantity");
                        String categoryIdStr = request.getParameter("productCategory");
                        String productIdStr = request.getParameter("productId");

                        java.util.Map<String, String> formData = new java.util.HashMap<>();
                        formData.put("productName", name);
                        formData.put("productDescription", description);
                        formData.put("productAuthor", author);
                        formData.put("productPrice", priceStr);
                        formData.put("productQuantity", stockStr);
                        formData.put("productCategory", categoryIdStr);
                        formData.put("productId", productIdStr);

                        request.getSession().setAttribute("formData", formData);
                        request.getSession().setAttribute("errorMessage", "Error updating product: " + e.getMessage());
                        response.sendRedirect("product?action=edit&id=" + request.getParameter("productId"));
                    }
                    break;
                default:
                    request.setAttribute("products", filteredProducts);
                    request.setAttribute("categories", categoryDAO.getCategories());
                    request.getRequestDispatcher("/views/backendPortal/product.jsp").forward(request, response);
                    break;
            }
        }

    }

    public List<Product> filterProducts(String categoryParam, String stockParam, String nameParam) {
        Integer category = (categoryParam != null && !categoryParam.isEmpty())
                ? Integer.valueOf(categoryParam)
                : null;

        Integer stock = (stockParam != null && !stockParam.isEmpty())
                ? Integer.valueOf(stockParam)
                : null;
                
        String name = (nameParam != null && !nameParam.trim().isEmpty())
                ? nameParam.trim()
                : null;

        return (category != null || stock != null || name != null)
                ? productDAO.getFilterProduct(category, stock, name)
                : productDAO.getAllProducts();
    }

    private String generateMeaningfulFileName(String productName, String extension) {
        String sanitizedName = productName.replaceAll("[^a-zA-Z0-9\\s-]", "")
                .replaceAll("\\s+", "_")
                .toLowerCase();

        String timestamp = String.valueOf(System.currentTimeMillis());
        return sanitizedName + "_" + timestamp + extension;
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}