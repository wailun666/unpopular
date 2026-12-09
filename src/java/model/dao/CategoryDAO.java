/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.dao;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import java.util.List;
import model.entity.Category;

/**
 *
 * @author wailu
 */
@Stateless
public class CategoryDAO {
   @PersistenceContext(unitName = "unpopularPU")
    private EntityManager em;
    

    public CategoryDAO() {
		
	}
    
	public void insertCategory(Category category) {
        try {      
            em.persist(category);          
            System.out.println("Category inserted successfully!");
        } catch (Exception e) {       
            e.printStackTrace();
        } 
    }
	
	 public List<Category> getCategories() {   
	        List<Category> categories = null;
	        try {
	        	categories = em.createQuery(  "SELECT c FROM Category c WHERE c.trash = false", Category.class)
	                    .getResultList();
	        } catch (Exception e) {
	            e.printStackTrace();
	        } 
	        return categories;
	    }
	 
	 public Category findByCategoryId(int id) {
	        try {
	            return em.createNamedQuery("Category.findByCategoryId", Category.class)
	                    .setParameter("categoryId", id)
	                    .getSingleResult();
	        } catch (Exception e) {
	            e.printStackTrace();
	            return null;
	        }
	    }
	 
	 public void updateCategory(Category category) {
	        try {
	            em.merge(category);
	            System.out.println("Category updated successfully!");
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	 
	 public void deleteCategory(int id) {
	        try {
	            Category category = em.find(Category.class, id);
	            if (category != null) {
	                category.setTrash(true);
	                em.merge(category);
	                System.out.println("Category marked as deleted successfully!");
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
         
         
    public int getLatestCategoryId() {
        try {
            Query query = em.createQuery("SELECT MAX(c.categoryId) FROM Category c");
            Integer maxId = (Integer) query.getSingleResult();
            return maxId != null ? maxId : 0;
        } catch (Exception e) {
            return 0;
        }
    
}
}
