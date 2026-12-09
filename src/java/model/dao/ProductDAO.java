 /*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.dao;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import jakarta.persistence.TypedQuery;
import java.util.List;
import java.util.ArrayList;
import model.entity.Category;
import model.entity.Product;


/**
 *
 * @author wailu
 */
@Stateless
public class ProductDAO {
        @PersistenceContext(unitName = "unpopularPU")
    private EntityManager em;

    public ProductDAO() {
	}

	public void insertProduct(Product product) {      
        try {  
            em.persist(product);
            System.out.println("Product inserted successfully!");
        } catch (Exception e) {      
            e.printStackTrace();
        } 
    }
	
	 public List<Product> getAllProducts() {	   		
        return em.createQuery("SELECT p FROM Product p WHERE p.trash = false", Product.class).getResultList();
    }
         
         public Product findByProductId(int id){
             return em.createNamedQuery("Product.findByProductId", Product.class).setParameter("productId",id).getSingleResult() ;           
         }
         
         public void deleteProduct(int id){
             Product p = em.find(Product.class, id);
             p.setTrash(Boolean.TRUE);
             em.merge(p);
         }
         
         public void updateProduct(Product product) {
             try {
                 em.merge(product);
                 System.out.println("Product updated successfully!");
             } catch (Exception e) {
                 e.printStackTrace();
             }
         }
         
         public List<Product> findByProductCategoryId(Category id){
            
             return em.createNamedQuery("Product.findByProductCategoryId", Product.class).setParameter("productCategoryId",id).getResultList() ;           
         }
         
         public boolean checkQuantity(int productId, int quantity) {
             try {
                 Product product = findByProductId(productId);
                 if (product == null) {
                     return false;
                 }
                 
                 if (product.getProductQuantity() < quantity) {
                     return false;
                 }
                 
                 return true;
             } catch (Exception e) {
                 e.printStackTrace();
                 return false;
             }
         }
         
      

	 public List<Product> getFilterProduct(Integer category, Integer stock, String name) {
	        List<Product> products = null;

	        try {
	            StringBuilder jpql = new StringBuilder("SELECT DISTINCT p FROM Product p WHERE 1=1 AND p.trash = false");

	            if (category != null) {
	                jpql.append(" AND (p.productCategoryId.categoryId = :category OR p.productCategoryId.parentId.categoryId = :category)");
	            }
	            if (stock != null) {
	                if (stock == 0) {
	                    jpql.append(" AND p.productQuantity = 0");
	                } else if (stock == 2) {
	                    jpql.append(" AND p.productQuantity > 0 AND p.productQuantity <= 50");
	                } else {
	                    jpql.append(" AND p.productQuantity > 50");
	                }
	            }
                    if (name != null && !name.trim().isEmpty()) {
                        jpql.append(" AND LOWER(p.productName) LIKE LOWER(:name)");
                    }

	            TypedQuery<Product> query = em.createQuery(jpql.toString(), Product.class);

	            if (category != null) {
	                query.setParameter("category", category);
	            }
                    if (name != null && !name.trim().isEmpty()) {
                        query.setParameter("name", "%" + name.trim() + "%");
                    }

	            products = query.getResultList();
	        } catch (Exception e) {
	            e.printStackTrace();
	        } 
	        return products;
	    }

    public List<Product> searchProducts(String searchQuery) {
        try {
            System.out.println("ProductDAO: Searching for query: " + searchQuery); // Debug log
            String jpql = "SELECT p FROM Product p WHERE p.trash = false AND " +
                         "(LOWER(p.productName) LIKE LOWER(:query) OR " +
                         "LOWER(p.productDescription) LIKE LOWER(:query))";
            
            TypedQuery<Product> query = em.createQuery(jpql, Product.class);
            query.setParameter("query", "%" + searchQuery + "%");
            query.setMaxResults(10); // Limit to 10 results
            
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }
    
      public void quantityAdd(int id,int quantity){
        try{
            Product p = em.find(Product.class, id);
            p.setProductQuantity(p.getProductQuantity() + quantity);
            em.merge(p);
            
        }catch(Exception ex){
             ex.printStackTrace();
        }
    }
    
    
    public void quantityDeduct(int id,int quantity){
        try{
            Product p = em.find(Product.class, id);
            p.setProductQuantity(p.getProductQuantity() - quantity);
            em.merge(p);
            
        }catch(Exception ex){
             ex.printStackTrace();
        }
    }
    

    public boolean isProductNameExists(String productName) {
        try {
            String jpql = "SELECT COUNT(p) FROM Product p WHERE LOWER(p.productName) = LOWER(:productName)";
            TypedQuery<Long> query = em.createQuery(jpql, Long.class);
            query.setParameter("productName", productName);
            
            Long count = query.getSingleResult();
            return count > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Product> getProductList() {
        return em.createNamedQuery("Product.findAll", Product.class).getResultList();
    }
    
    public Product getProductByName(String productName) {
        try {
            return em.createNamedQuery("Product.findByProductName", Product.class)
                    .setParameter("productName", productName)
                    .getSingleResult();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    public int getLatestOrderId() {
        try {
            Query query = em.createQuery("SELECT MAX(p.productId) FROM Product p");
            Integer maxId = (Integer) query.getSingleResult();
            return maxId != null ? maxId : 0;
        } catch (Exception e) {
            return 0;
        }
    }
    

    public long countTotalProductTypes() {
        String jpql = "SELECT COUNT(p) FROM Product p";
        return em.createQuery(jpql, Long.class).getSingleResult();
    }

    public long countLowStockProducts() {
        String jpql = "SELECT COUNT(p) FROM Product p WHERE p.productQuantity < 50 AND p.productQuantity > 0";
        return em.createQuery(jpql, Long.class).getSingleResult();
    }

    public long countOutOfStockProducts() {
        String jpql = "SELECT COUNT(p) FROM Product p WHERE p.productQuantity = 0";
        return em.createQuery(jpql, Long.class).getSingleResult();
    }

    public List<Product> getLatestProductsByParentCategory(int limit) {
        try {
            String jpql = "SELECT p FROM Product p " +
                          "JOIN p.productCategoryId c " +
                          "WHERE c.parentId.categoryId = 7 " +
                          "AND p.trash=false " +
                          "ORDER BY p.createdAt DESC";
            return em.createQuery(jpql, Product.class)
                     .setMaxResults(limit)
                     .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }
}
