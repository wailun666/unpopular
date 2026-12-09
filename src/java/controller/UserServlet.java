/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import jakarta.ejb.EJB;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.util.List;
import model.dao.UserDAO;
import model.entity.User;

/**
 *
 * @author Wong Yan Thong
 */
@WebServlet("/cms/user")
public class UserServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    @EJB
    private UserDAO userDao;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
          String action = req.getParameter("action");

        if (session == null || session.getAttribute("user") == null) {  
            if ("resetPassword".equals(action)) {
                req.getRequestDispatcher("/views/backendPortal/verifyForgotPassword.jsp").forward(req, res);
            }else{
            req.getRequestDispatcher("/views/backendPortal/userLogin.jsp").forward(req, res);
            }
            return;
        }
        
        User user = (User) session.getAttribute("user");
        session.setAttribute("role", user.getRole());
        if (action == null) {
            res.sendRedirect("dashboard");
            return;
        }

            switch (action) {
                case "update"://checked
                    try {
                        String userIdParam = req.getParameter("userId");

                        if (userIdParam != null && !userIdParam.isEmpty()) {
                            Integer userId = Integer.valueOf(userIdParam);

                            User staffToEdit = userDao.getUserById(userId);

                            if (staffToEdit != null) {
                                req.setAttribute("staff", staffToEdit);
                                req.getRequestDispatcher("/views/backendPortal/updateUser.jsp").forward(req, res);

                                User loggedInUser = (User) session.getAttribute("user");
                                if (loggedInUser != null && loggedInUser.getUserId().equals(staffToEdit.getUserId())) {
                                    session.setAttribute("user", staffToEdit);
                                }

                            } else {
                                session.setAttribute("errorMessage", "User not found.");
                                res.sendRedirect("dashboard");
                            }
                        } else {
                            session.setAttribute("errorMessage", "Invalid user ID.");
                            res.sendRedirect("dashboard");
                        }
                    } catch (Exception e) {
                        session.setAttribute("errorMessage", "An error occurred while loading the update form.");
                        res.sendRedirect("dashboard");
                    }
                    break;

                case "register": //checked
                    int nextUserId = userDao.getLatestUserId() + 1;
                    req.setAttribute("latestUserId", nextUserId);
                    req.getRequestDispatcher("/views/backendPortal/updateUser.jsp").forward(req, res);
                    break;
                    
                case "retrieve"://checked
                    String fullname = req.getParameter("fullname");
                    String status = req.getParameter("status");
                    
                    int page = 1;
                    int itemsPerPage = 10;  

                    try {
                        String pageStr = req.getParameter("page");
                        if (pageStr != null && !pageStr.isEmpty()) {
                            page = Integer.parseInt(pageStr);
                        }
                    } catch (NumberFormatException e) {
                      
                    }
                    List<User> allStaffList = userDao.getFilterUser(fullname, status);
                    
                    int totalItems = allStaffList.size();
                    int totalPages = (int) Math.ceil((double) totalItems / itemsPerPage);
                    int startIndex = (page - 1) * itemsPerPage;
                    int endIndex = Math.min(startIndex + itemsPerPage, totalItems);
                     List<User> paginetedStaffList = allStaffList.subList(startIndex, endIndex);
                    req.setAttribute("currentPage", page);
                    req.setAttribute("totalPages", totalPages);
                    req.setAttribute("pageUrl", "user?action=retrieve&page=");
                    req.setAttribute("searchFullname", fullname);
                    req.setAttribute("searchStatus", status);   
                    req.setAttribute("pageUrl",
                    "user?action=retrieve&"
                            + (fullname != null ? "fullname=" + fullname + "&" : "")
                            + (status != null ? "status=" + status + "&" : "")
                            + "page=");
                    req.setAttribute("staffList", paginetedStaffList);
                    
                    req.getRequestDispatcher("/views/backendPortal/retrieveStaff.jsp").forward(req, res);

                    break;
                case "resetPassword"://checked
                    req.getRequestDispatcher("/views/backendPortal/verifyForgotPassword.jsp").forward(req, res);
                    break;

                case "delete"://checked
                    try {
                        String userIdParam = req.getParameter("userId");
                        if (userIdParam == null || userIdParam.isEmpty()) {
                            throw new RuntimeException("User ID is missing in the request.");
                        }

                        int userId = Integer.parseInt(userIdParam);

                        boolean isDeleted = userDao.deleteUser(userId);
                        if (isDeleted) {
                            session.setAttribute("successMessage", "User with ID "+userId+" deleted successfully.");
                        } else {
                            session.setAttribute("errorMessage", "Failed to delete user. ID: "+userId);
                        }

                        res.sendRedirect(req.getContextPath() + "/cms/user?action=retrieve");
                    } catch (RuntimeException e) {
                        session.setAttribute("errorMessage", e.getMessage());
                        res.sendRedirect(req.getContextPath() + "/cms/user?action=retrieve");
                    }
                    break;
                case "profile"://checked
                        req.getRequestDispatcher("/views/backendPortal/profile.jsp").forward(req, res);             
                    break;
                case "logout" : 
                    session.removeAttribute("user"); 
                    req.getRequestDispatcher("/views/backendPortal/userLogin.jsp").forward(req, res);
                    break;
                default:
                    res.sendRedirect("dashboard");
                    break;
            }
        }

    

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        String action = req.getParameter("action");
        
        if (action == null) return;
       
            switch (action) {
                case "login"://checked
                    String username = req.getParameter("username");
                    String password = req.getParameter("password");

                    User user = userDao.userLogin(username, password);

                    if (user != null) {
                        req.getSession();
                        session.setAttribute("user", user);
                        session.setAttribute("role", user.getRole());
                        res.sendRedirect("dashboard");
                    } else {
                        System.out.println("Login failed: Invalid credentials");
                        session.setAttribute("errorMessage", "Invalid username or password.");
                        req.getRequestDispatcher("/views/backendPortal/userLogin.jsp").forward(req, res);
                    }
                    break;
                case "register": //checked  
                    
                    String userIdParam = req.getParameter("userId");
                    Integer userId = Integer.valueOf(userIdParam);
                    String username2 = req.getParameter("username");
                    String fullName = req.getParameter("name");
                    String position = req.getParameter("position");

                    try {
                        User newUser = new User();
                        newUser.setUsername(username2);
                        newUser.setName(fullName);
                        newUser.setRole('S');
                        newUser.setPosition(position);
                        newUser.setPassword(username2);
                        newUser.setTrash(false);
                        newUser.setResetPasswordId(null);
                        newUser.setResetPasswordKeyword(null);

                        User savedUser = userDao.saveUser(newUser);

                        if (savedUser != null) {

                            session.setAttribute("successMessage", "User registered successfully!");
                            res.sendRedirect(req.getContextPath() + "/cms/user?action=retrieve");                        }
                    } catch (Exception e) {
                        session.setAttribute("errorMessage", e.getMessage());
                        req.setAttribute("latestUserId", userId);
                        req.getRequestDispatcher("/views/backendPortal/updateUser.jsp").forward(req, res);
                    }
                    break;

                case "update": //checked
                    try {
                        String userIdParam1 = req.getParameter("userId");
                        User updatedUser = null;

                        // Check if the userIdParam is valid
                        if (userIdParam1 != null && !userIdParam1.isEmpty()) {
                            Integer userId1 = Integer.valueOf(userIdParam1);
                            String position1 = req.getParameter("position");
                            System.out.println("position1 here" + position1);
                            Boolean editedStatus = req.getParameter("status") != null && req.getParameter("status").equals("true");

                            updatedUser = userDao.updateUserRole(userId1, position1, editedStatus);
                        }

                        if (updatedUser != null) {
                            User loggedInUser = (User) session.getAttribute("user");
                            if (loggedInUser != null && loggedInUser.getUserId() == updatedUser.getUserId()) {
                                session.setAttribute("user", updatedUser);
                            }

                            session.setAttribute("successMessage", "User Details with ID: "+userIdParam1+" updated successfully!");
                        } else {
                            session.setAttribute("errorMessage", "User update failed.");                           
                        }
                        res.sendRedirect(req.getContextPath() + "/cms/user?action=retrieve");
                    } catch (Exception e) {
                        session.setAttribute("errorMessage", e.getMessage());
                        req.getRequestDispatcher("/views/backendPortal/updateUser.jsp").forward(req, res);
                    }
                    break;

                case "profile"://checked
                    try {
                        User staffToEdit = (User) session.getAttribute("user");
                        
                        if (staffToEdit != null) {
                            System.out.println("Staff to Edit User ID: " + staffToEdit.getUserId());  // Print the ID of the user
                        } else {
                            System.out.println("No staff found in session.");  // Print a message if staffToEdit is null
                        }
                        if (staffToEdit != null) {
                            
                            String name = req.getParameter("name");
                            String password1 = req.getParameter("password");
                            String confirmPassword1 = req.getParameter("confirmPassword");
                            String resetPasswordIdParam = req.getParameter("resetPasswordId");
                            System.out.println("resetPasswordIdParam: " + resetPasswordIdParam);
                            String resetPasswordKeyword = req.getParameter("resetPasswordKeyword");
                            Integer resetPasswordId = Integer.valueOf(resetPasswordIdParam);
                            System.out.println("Calling updateUser for user ID: " + staffToEdit.getUserId());
                            
                            User updatedUser = userDao.updateUser(staffToEdit.getUserId(), name, password1, confirmPassword1,resetPasswordId,resetPasswordKeyword);
                            
                            if (updatedUser != null) {
                                if (updatedUser.getUserId().equals(staffToEdit.getUserId())) {
                                    System.out.println("staffToEdit userId: " + staffToEdit.getUserId()); // Debug output
                                    session.setAttribute("user", updatedUser);
                                    session.setAttribute("successMessage", "Profile updated successfully!");
                                }
                            }
                            req.getRequestDispatcher("/views/backendPortal/profile.jsp").forward(req, res);
                        } else {
                            req.getRequestDispatcher("/views/backendPortal/userLogin.jsp").forward(req, res);
                        }
                    } catch (Exception e) {
                        System.out.println(e.getMessage());
                        session.setAttribute("errorMessage", e.getMessage());
                        req.getRequestDispatcher("/views/backendPortal/profile.jsp").forward(req, res);
                    }
                    break;

                case "resetPassword"://checked
                    String step = req.getParameter("step");

                    if ("check".equals(step)) {
                        String username1 = req.getParameter("username");
                        User user1 = userDao.findByUsername(username1);

                        if (user1 != null) {
                            String question = null;
                            switch (user1.getResetPasswordId()) {

                                case 1:
                                    question = "What animals do you like?";
                                    break;
                                case 2:
                                    question = "What is your father's name?";
                                    break;
                                case 3:
                                    question = "What is your favorite hobby?";
                                    break;
                            }

                            req.setAttribute("step", "verify");
                            req.setAttribute("securityQuestion", question);
                            req.setAttribute("username", username1);
                            req.getRequestDispatcher("/views/backendPortal/verifyForgotPassword.jsp").forward(req, res);
                        } else {
                            session.setAttribute("errorMessage", "Username not found.");
                            req.setAttribute("step", "check");
                        }
                        req.getRequestDispatcher("/views/backendPortal/verifyForgotPassword.jsp").forward(req, res);

                    } else if ("verify".equals(step)) {
                        String username3 = req.getParameter("username");
                        String answer = req.getParameter("resetPasswordKeyword");
                        User user2 = userDao.findByUsername(username3);

                        if (user2 != null && user2.getResetPasswordKeyword().equalsIgnoreCase(answer)) {
                            // Success - redirect to new password page
                            req.setAttribute("username", username3);
                            req.setAttribute("step", "reset");
                            req.getRequestDispatcher("/views/backendPortal/verifyForgotPassword.jsp").forward(req, res);
                        } else {
                            session.setAttribute("errorMessage", "Security answer incorrect.");
                            req.setAttribute("step", "verify");
                            req.setAttribute("securityQuestion", getQuestion(user2.getResetPasswordId()));
                            req.setAttribute("username", username3);
                            req.getRequestDispatcher("/views/backendPortal/verifyForgotPassword.jsp").forward(req, res);
                        }
                    } else if ("reset".equals(step)) {
                        String username4 = req.getParameter("username");
                        String newPassword = req.getParameter("newPassword");
                        String confirmPassword = req.getParameter("confirmPassword");

                        try {
                            boolean result = userDao.resetPassword(username4, newPassword, confirmPassword);
                            if (result) {
                                session.setAttribute("successMessage", "Password has been reset successfully. Please login.");
                                req.getRequestDispatcher("/views/backendPortal/userLogin.jsp").forward(req, res);
                            }
                        } catch (Exception e) {
                            session.setAttribute("errorMessage", e.getMessage());
                            req.setAttribute("step", "reset");
                            req.setAttribute("username", username4);
                            req.getRequestDispatcher("/views/backendPortal/verifyForgotPassword.jsp").forward(req, res);
                        }
                    }
                    break;
                default:

                    break;
            }
    }

    private String getQuestion(int id) {//checked
        switch (id) {
            case 1:
                return "What animals do you like?";
            case 2:
                return "What is your father's name?";
            case 3:
                return "What is your favorite hobby?";
            default:
                return "Unknown question";
        }
    }
}
