package model.dao;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import jakarta.persistence.TemporalType;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import model.entity.Slideshow;

@Stateless
public class SlideshowDAO {
    
    @PersistenceContext
    private EntityManager em;
    
    public Slideshow getSlideshowById(int id) {
        try {
            return em.find(Slideshow.class, id);
        } catch (Exception e) {
            return null;
        }
    }
    
    public List<Slideshow> getAllSlideshows() {
        try {
            Query query = em.createNamedQuery("Slideshow.findAll");
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }
    
    public List<Slideshow> findSlideshowsByCriteria(String title, String status, String startDateStr, String endDateStr) {
        StringBuilder queryStr = new StringBuilder("SELECT s FROM Slideshow s WHERE 1=1");
        
        if (title != null && !title.trim().isEmpty()) {
            queryStr.append(" AND LOWER(s.title) LIKE LOWER(:title)");
        }
        
        if (status != null && !status.trim().isEmpty()) {
            queryStr.append(" AND s.status = :status");
        }
        
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date startDate = null;
        Date endDate = null;
        
        if (startDateStr != null && !startDateStr.trim().isEmpty()) {
            try {
                startDate = sdf.parse(startDateStr);
                queryStr.append(" AND s.startDate >= :startDate");
            } catch (ParseException e) {
                e.printStackTrace();
            }
        }
        
        if (endDateStr != null && !endDateStr.trim().isEmpty()) {
            try {
                endDate = sdf.parse(endDateStr);
                queryStr.append(" AND s.endDate <= :endDate");
            } catch (ParseException e) {
                e.printStackTrace();
            }
        }
        
        queryStr.append(" ORDER BY s.createdAt DESC");
        
        Query query = em.createQuery(queryStr.toString());
        
        if (title != null && !title.trim().isEmpty()) {
            query.setParameter("title", "%" + title.trim() + "%");
        }
        
        if (status != null && !status.trim().isEmpty()) {
            Boolean statusBool = Boolean.valueOf(status);
            query.setParameter("status", statusBool);
        }
        
        if (startDate != null) {
            query.setParameter("startDate", startDate, TemporalType.DATE);
        }
        
        if (endDate != null) {
            query.setParameter("endDate", endDate, TemporalType.DATE);
        }
        
        return query.getResultList();
    }
    
    public void addSlideshow(Slideshow slideshow) {
        em.persist(slideshow);
        em.flush();
    }
    
    public void updateSlideshow(Slideshow slideshow) {
        em.merge(slideshow);
    }
    
    public void deleteSlideshow(int id) {
        Slideshow slideshow = getSlideshowById(id);
        if (slideshow != null) {
            em.remove(slideshow);
        }
    }
    
    public int getLatestSlideshowId() {
        try {
            Query query = em.createQuery("SELECT MAX(s.id) FROM Slideshow s");
            Integer maxId = (Integer) query.getSingleResult();
            return maxId != null ? maxId : 0;
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }
    
    public void updateSlideShowStatus(int slideshowId, boolean status) {
        Slideshow slideshow = getSlideshowById(slideshowId);
        if (slideshow != null) {
            slideshow.setStatus(status);
            em.merge(slideshow);
        }
    }
    
    public List<Slideshow> getActiveSlideshows() {
        try {
            Query query = em.createQuery("SELECT s FROM Slideshow s WHERE s.status = true ORDER BY s.createdAt DESC");
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }
} 