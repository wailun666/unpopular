package model.dao;

import jakarta.ejb.Stateless;
import java.util.List;
import jakarta.persistence.*;
import model.entity.User;

@Stateless
public class UserDAO {

    @PersistenceContext
    private EntityManager em;

    public List<User> getAllUsers() { // Retrieve all users	     
        List<User> users = null;
        try {
            users = em.createNamedQuery("User.findAll", User.class).getResultList();
        } catch (RuntimeException e) {
            e.printStackTrace();
        }
        return users;
    }

    //  Find user by username & password (Login function)
    public User userLogin(String username, String password) { //checked
        User user = null; //extract yige user
        try {
            user = em.createQuery(
                    "SELECT u FROM User u WHERE u.username = :username AND u.password = :password AND u.trash = 0",
                    User.class)
                    .setParameter("username", username)
                    .setParameter("password", password)
                    .getSingleResult();
            System.out.print("USER RESULT " + user);
        } catch (NoResultException e) {
            user = null; // No user found
        } catch (RuntimeException e) {
            e.printStackTrace();
        }
        return user;
    }

    public User findByUsername(String username) { //checked
        try {
            return em.createQuery("SELECT u FROM User u WHERE u.username = :username AND u.trash = 0", User.class)
                    .setParameter("username", username)
                    .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }

    public boolean resetPassword(String username, String newPassword, String confirmPassword) throws Exception { //checked
        if (!newPassword.equals(confirmPassword)) {
            throw new Exception("Passwords do not match.");
        }
        if (!isValidPassword(newPassword)) {
            throw new Exception("Password must contain at least 6 characters, including both letters and numbers.");
        }

        try {
            User user = em.createNamedQuery("User.findByUsername", User.class)
                    .setParameter("username", username)
                    .getSingleResult();

            user.setPassword(newPassword);
            User updatedUser = em.merge(user);
            return updatedUser != null;

        } catch (NoResultException e) {
            throw new Exception("User not found.");
        }
    }

    // Helper method to validate password
    private boolean isValidPassword(String password) { //checked
        return password != null && password.matches("^(?=.*[A-Za-z])(?=.*\\d).{6,}$");
    }

    private boolean isValidUsername(String username) { //checked
        return username != null && username.length() <= 8 && username.matches("^(?=.*[a-zA-Z])(?=.*\\d)[a-zA-Z\\d]+$");
    }

    private boolean usernameExists(String username) { 
        try {
            // Use named query "User.findByUsername" to check if the username exists
            TypedQuery<User> query = em.createNamedQuery("User.findByUsername", User.class);
            query.setParameter("username", username);

            // If the query returns any result, it means the username exists
            return !query.getResultList().isEmpty(); // Return true if username exists
        } catch (Exception e) {
            e.printStackTrace();
            return false; // Return false if there's an error
        }
    }

    public User saveUser(User user) throws Exception { //for register
        
        String username = user.getUsername();
        if (!isValidUsername(username)) {
            throw new Exception("Username must be at most 8 characters long and contain both letters and numbers.");
        }
        if (usernameExists(username)) {
            throw new Exception("Username already exists. Please choose a different one.");
        }

        String fullName = user.getName();
        if (fullName.length() > 30) {
            throw new Exception("Full name must not over 30 characters .");
        }
        if (fullName.matches(".*\\d.*")) {
            throw new Exception("Full name must not contain any numbers.");
        }
        em.persist(user);

        return user;
    }
    
    public int getLatestUserId() {
        try {
            Query query = em.createQuery("SELECT MAX(u.userId) FROM User u");
            Number maxId = (Number) query.getSingleResult();
            return (maxId != null) ? maxId.intValue() : 0;
        } catch (Exception e) {
            return 0;
        }
    }

    public User getUserById(int userId) {//checked
        User user = null;
        try {
            user = em.find(User.class, userId); // Find user by ID
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    public boolean deleteUser(int id) {//checked
        try {
            User user = em.find(User.class, id);
            user.setTrash(true);
            em.persist(user);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }

    }

    public User updateUserRole(Integer userId, String position, Boolean status) throws Exception{ 
        User existingUser = getUserById(userId);

        if (existingUser != null) {
            
            if (position != null && !position.equals(existingUser.getPosition())) {
                existingUser.setPosition(position);
            }
            
            if(existingUser.getRole() != 'M'){
                existingUser.setTrash(status);
            }
            em.persist(existingUser);
        } else {
            throw new Exception("User not found.");
        }
        return existingUser;

    }

    public User updateUser(Integer userId, String name, String password, String confirmPassword, Integer resetPasswordId, String resetPasswordKeyword) throws Exception{
        
        User existingUser = getUserById(userId);

        if (existingUser != null) {
            if (name.length() > 30) {
                throw new Exception("Full name must not over 30 characters .");
            }

            if (name.matches(".*\\d.*")) {
                throw new Exception("Full name must not contain any numbers.");
            }

            if (!isValidPassword(password)) {
                throw new Exception("Password must contain both letters and numbers.");
            }

            if (!password.equals(confirmPassword)) {
                throw new Exception("Passwords do not match.");
            }
            
            if (!name.equals(existingUser.getName())) {
                existingUser.setName(name);
            }

            if (!password.equals(existingUser.getPassword())) {
                existingUser.setPassword(password);
            }
            if (resetPasswordId != null && !resetPasswordId.equals(existingUser.getResetPasswordId())) {
                existingUser.setResetPasswordId(resetPasswordId);
            }

            if (resetPasswordKeyword != null && !resetPasswordKeyword.equals(existingUser.getResetPasswordKeyword())) {
                existingUser.setResetPasswordKeyword(resetPasswordKeyword);
            }
            em.persist(existingUser);
        }
        return existingUser;
    }

    
    // status - all, active, deactivated
    // if no status selected, only active will be shown
    public List<User> getFilterUser(String name, String status) { 
        List<User> users = null;
        try {
            StringBuilder jpql = new StringBuilder("SELECT u FROM User u WHERE 1=1");

            if (name != null) {
                jpql.append(" AND u.name LIKE :name");
            }
            if (status == null || !status.equals("all")) {
                jpql.append(" AND u.trash = :trash");
            }

            TypedQuery<User> query = em.createQuery(jpql.toString(), User.class);

            if (name != null) {
                query.setParameter("name", "%" + name.toLowerCase() + "%");
            }
            if (status == null || !status.equals("all")) {
                query.setParameter("trash", status != null && status.equals("deactivated"));
            }

            users = query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return users;
    }

}
