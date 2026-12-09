package model.dao;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import model.entity.Discounts;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Date;
import java.util.List;

@Stateless
public class DiscountDAO {

    @PersistenceContext
    private EntityManager em;

    private static final DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");

    /**
     * Automatically deactivates expired discounts (end date has passed)
     */
    public void deactivateExpiredDiscounts() {
        try {
            String jpql = "UPDATE Discounts d SET d.isActive = false, d.updatedAt = :now WHERE d.isActive = true AND d.endDate < :today";
            em.createQuery(jpql)
                .setParameter("now", new Date())
                .setParameter("today", new Date())
                .executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Discounts> findDiscountsByCriteria(String code, String discountType, 
            String startDate, String endDate, Boolean isActive) {
        deactivateExpiredDiscounts();
        
        String jpqlStr = "SELECT d FROM Discounts d WHERE 1=1";
        
        if (code != null && !code.isEmpty()) {
            jpqlStr += " AND d.code LIKE :code";
        }
        if (discountType != null && !discountType.isEmpty()) {
            jpqlStr += " AND d.discountType = :discountType";
        }
        if (isActive != null) {
            jpqlStr += " AND d.isActive = :isActive";
        }
        if (startDate != null && !startDate.isEmpty()) {
            jpqlStr += " AND d.startDate >= :startDate";
        }
        if (endDate != null && !endDate.isEmpty()) {
            jpqlStr += " AND d.endDate <= :endDate";
        }

        TypedQuery<Discounts> query = em.createQuery(jpqlStr, Discounts.class);

        if (code != null && !code.isEmpty()) {
            query.setParameter("code", "%" + code + "%");
        }
        if (discountType != null && !discountType.isEmpty()) {
            query.setParameter("discountType", discountType);
        }
        if (isActive != null) {
            query.setParameter("isActive", isActive);
        }
        if (startDate != null && !startDate.isEmpty()) {
            try {
                LocalDate localDate = LocalDate.parse(startDate, formatter);
                query.setParameter("startDate", java.sql.Date.valueOf(localDate));
            } catch (Exception e) {
                System.err.println("Error parsing start date: " + e.getMessage());
            }
        }
        if (endDate != null && !endDate.isEmpty()) {
            try {
                LocalDate localDate = LocalDate.parse(endDate, formatter);
                query.setParameter("endDate", java.sql.Date.valueOf(localDate));
            } catch (Exception e) {
                System.err.println("Error parsing end date: " + e.getMessage());
            }
        }

        return query.getResultList();
    }

    public Discounts getDiscountById(int discountId) {
        return em.find(Discounts.class, discountId);
    }
    
    public Discounts getDiscountByCode(String code) {
        try {
            return em.createNamedQuery("Discounts.findByCode", Discounts.class)
                    .setParameter("code", code)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }

    public void addDiscount(Discounts discount) {
        try {
            if (discount.getCreatedAt() == null) {
                discount.setCreatedAt(new Date());
            }
            discount.setUpdatedAt(new Date());
            
            if (discount.getIsActive() == null) {
                discount.setIsActive(true);
            }
            
            em.persist(discount);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void updateDiscount(Discounts discount) {
        try {
            discount.setUpdatedAt(new Date());
            em.merge(discount);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void updateDiscountStatus(int discountId,boolean status) {
        try {
            Discounts discount = em.find(Discounts.class, discountId);
            if (discount != null) {
                discount.setIsActive(status);
                discount.setUpdatedAt(new Date());
                em.merge(discount);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
} 