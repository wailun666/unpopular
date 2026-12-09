/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.dao;

import jakarta.ejb.Stateless;
import java.util.List;
import jakarta.persistence.*;
import model.entity.User;
import model.entity.Rating;

@Stateless
public class RatingDAO {

    @PersistenceContext
    private EntityManager em;

    public List<Rating> getAllRating() {

        List<Rating> ratings = null;
        try {
            ratings = em.createNamedQuery("Rating.findAll", Rating.class).getResultList();
        } catch (RuntimeException e) {
            e.printStackTrace();
        }
        return ratings;
    }

    public Rating getRatingById(int ratingId) {
        try {

            return em.find(Rating.class, ratingId);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public Rating updateRating(int ratingId, String reply, int userId) {
        Rating existingRating = getRatingById(ratingId);

        if (existingRating != null) {
            existingRating.setReply(reply);
            existingRating.setStatus(true);

            User user = em.find(User.class, userId);
            if (user != null) {
                existingRating.setRepliedBy(user);
            }

            em.merge(existingRating);
            return existingRating;
        }
        return null;
    }

    public boolean deleteRating(int id) {
        try {
            Rating rating = em.find(Rating.class, id);
            rating.setTrash(true);
            em.persist(rating);
            return true;
        } catch (Exception e) {
            return false;
        }

    }

    public List<Rating> getFilterRating(String productName, String customerUsername, String status, Boolean trash, Integer repliedBy, Integer ratingStar) {
        List<Rating> ratings = null;
        try {
            StringBuilder jpql = new StringBuilder(
                    "SELECT r FROM Rating r "
                    + "JOIN r.orderDetailsId od "
                    + "JOIN od.productId p "
                    + "JOIN od.orderId o "
                    + "JOIN o.customerId c "
                    + // This is the missing part
                    "WHERE 1=1"
            );
            if (productName != null && !productName.isEmpty()) {
                jpql.append(" AND p.productName LIKE :productName");
            }
            if (customerUsername != null && !customerUsername.isEmpty()) {
                jpql.append(" AND c.username LIKE :customerUsername");
            }
            
            if (status == null || !status.equals("all")) {
                jpql.append(" AND r.status = :status");
            }
            if (trash != null) {
                jpql.append(" AND r.trash = :trash");
            }

            if (repliedBy != null) {
                jpql.append(" AND r.repliedBy.userId = :repliedBy");
            }
            
            if (ratingStar != null) {
                jpql.append(" AND r.rating = :ratingStar");
            }

            TypedQuery<Rating> query = em.createQuery(jpql.toString(), Rating.class);

            if (productName != null && !productName.isEmpty()) {
                query.setParameter("productName", "%" + productName + "%");
            }
            if (customerUsername != null && !customerUsername.isEmpty()) {
                query.setParameter("customerUsername", "%" + customerUsername + "%");
            }
            if (status == null || status.equals("notReplied")) {
                query.setParameter("status",false);
            }else if(status.equals("replied")){
                query.setParameter("status",true);
            }

            if (trash != null) {
                query.setParameter("trash", trash);
            }
            if (repliedBy != null) {
                query.setParameter("repliedBy", repliedBy);
            }
            if (ratingStar != null) {
                query.setParameter("ratingStar", ratingStar);
            }
            ratings = query.getResultList();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return ratings;
    }

    public Rating saveRating(Rating rating) {
        try {
            em.persist(rating);
            em.flush();
            return rating;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<Object[]> getRatingAndCommentsByProduct(int productId) {

        String jpql = "SELECT r.rating, r.comment, c.username, r.createdAt, r.ratingId, c.customerId , r.reply "
                + "FROM Rating r "
                + "JOIN r.orderDetailsId od "
                + "JOIN od.orderId o "
                + "JOIN o.customerId c "
                + "WHERE od.productId.productId = :productId "
                + "AND r.trash = 0 "
                + "ORDER BY r.createdAt DESC";

        return em.createQuery(jpql, Object[].class)
                .setParameter("productId", productId)
                .getResultList();
    }

    public Rating getRatingByOrderDetailsId(int orderDetailsId) {
        try {
            return em.createQuery("SELECT r FROM Rating r WHERE r.orderDetailsId.orderDetailsId = :odId", Rating.class)
                    .setParameter("odId", orderDetailsId)
                    .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }
    
    public Rating updateComment(Rating rating) {
        return em.merge(rating);
    }

}
