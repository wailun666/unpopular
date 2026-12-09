package controller;

import jakarta.ejb.EJB;
import java.io.IOException;
import java.util.Date;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.dao.SlideshowDAO;
import model.entity.Slideshow;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Paths;

@WebServlet(name = "SlideshowServlet", urlPatterns = {"/cms/slideshow"})
@MultipartConfig
public class SlideshowServlet extends HttpServlet {

    @EJB
    private SlideshowDAO slideshowDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "list":
                    listSlideshows(request, response);
                    break;
                case "add":
                    showAddForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                default:
                    listSlideshows(request, response);
                    break;
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Error: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "add":
                    addSlideshow(request, response);
                    break;
                case "edit":
                    editSlideshow(request, response);
                    break;
                case "deactivate":
                    updateSlideshowStatus(request, response, false);
                    break;
                case "activate":
                    updateSlideshowStatus(request, response, true);
                    break;
                default:
                    listSlideshows(request, response);
                    break;
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Error: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=list");
        }
    }

    private void listSlideshows(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String title = request.getParameter("title");
        String status = request.getParameter("status");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");

        List<Slideshow> slideshows = slideshowDAO.findSlideshowsByCriteria(title, status, startDateStr, endDateStr);
        request.setAttribute("slideshows", slideshows);
        request.getRequestDispatcher("/views/backendPortal/slideshowList.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int nextSlideshowId = slideshowDAO.getLatestSlideshowId() + 1;
        request.setAttribute("optional", "add");
        request.setAttribute("nextSlideshowId", nextSlideshowId);
        request.getRequestDispatcher("/views/backendPortal/slideshowForm.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("optional", "edit");

        String slideshowId = request.getParameter("id");
        if (slideshowId != null && !slideshowId.isEmpty()) {
            Slideshow slideshow = slideshowDAO.getSlideshowById(Integer.parseInt(slideshowId));
            request.setAttribute("slideshow", slideshow);
        }

        request.getRequestDispatcher("/views/backendPortal/slideshowForm.jsp").forward(request, response);
    }

    private void addSlideshow(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        try {
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            String linkUrl = request.getParameter("link_url");
            String startDateStr = request.getParameter("start_date");
            String endDateStr = request.getParameter("end_date");
            String statusStr = request.getParameter("status");
            Boolean status = true;
            if (statusStr != null && !statusStr.isEmpty()) {
                status = Boolean.valueOf(statusStr);
            }
            
            session.setAttribute("form_title", title);
            session.setAttribute("form_description", description);
            session.setAttribute("form_link_url", linkUrl);
            session.setAttribute("form_start_date", startDateStr);
            session.setAttribute("form_end_date", endDateStr);
            session.setAttribute("form_status", statusStr);

            if (title == null || title.trim().isEmpty()) {
                session.setAttribute("errorMessage", "Title is required");
                response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=add");
                return;
            }
            
            // Handle image upload - required for new slideshows
            String imageUrl = null;
            Part imagePart = request.getPart("image");
            
            if (imagePart == null || imagePart.getSize() == 0) {
                session.setAttribute("errorMessage", "Please upload an image");
                response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=add");
                return;
            }
            
            // Process the image upload
            try {
                String originalFileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
                String lowerFileName = originalFileName.toLowerCase();
                
                if (!lowerFileName.endsWith(".jpg") && !lowerFileName.endsWith(".jpeg")
                        && !lowerFileName.endsWith(".png")) {
                    throw new ServletException("Unsupported file type. Only JPG, JPEG, and PNG are supported.");
                }
                
                String extension = originalFileName.substring(originalFileName.lastIndexOf("."));
                String uniqueFileName = generateMeaningfulFileName(title, extension);
                String deployedPath = getServletContext().getRealPath("");
                File deployedDir = new File(deployedPath);
                File projectRoot = deployedDir.getParentFile().getParentFile();
                File targetImageDir = new File(projectRoot, "web/images/slideshow");
                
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
                
                imageUrl = "/images/slideshow/" + uniqueFileName;
            } catch (ServletException | IOException e) {
                session.setAttribute("errorMessage", "Error uploading image: " + e.getMessage());
                response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=add");
                return;
            }

            Slideshow slideshow = new Slideshow();
            slideshow.setTitle(title);
            slideshow.setDescription(description);
            slideshow.setImageUrl(imageUrl);
            slideshow.setLinkUrl(linkUrl);
            
            // Parse dates if provided
            Date startDate = null;
            Date endDate = null;
            if (startDateStr != null && !startDateStr.isEmpty()) {
                startDate = java.sql.Date.valueOf(startDateStr);
                slideshow.setStartDate(startDate);
            }
            
            if (endDateStr != null && !endDateStr.isEmpty()) {
                endDate = java.sql.Date.valueOf(endDateStr);
                slideshow.setEndDate(endDate);
            }
            
            slideshow.setStatus(status);
            
            // Set created and updated timestamps
            Date now = new Date();
            slideshow.setCreatedAt(now);
            slideshow.setUpdatedAt(now);
            
            slideshowDAO.addSlideshow(slideshow);
            
            clearFormSessionAttributes(session);
            
            session.setAttribute("successMessage", "Slideshow added successfully");
            response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=list");

        } catch (Exception e) {
            session.setAttribute("errorMessage", "Error adding slideshow: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=add");
        }
    }

    private void editSlideshow(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        try {
            int slideshowId = Integer.parseInt(request.getParameter("id"));
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            String linkUrl = request.getParameter("link_url");
            String startDateStr = request.getParameter("start_date");
            String endDateStr = request.getParameter("end_date");
            String statusStr = request.getParameter("status");
            Boolean status = null;
            if (statusStr != null && !statusStr.isEmpty()) {
                status = Boolean.valueOf(statusStr);
            }

            session.setAttribute("form_title", title);
            session.setAttribute("form_description", description);
            session.setAttribute("form_link_url", linkUrl);
            session.setAttribute("form_start_date", startDateStr);
            session.setAttribute("form_end_date", endDateStr);
            session.setAttribute("form_status", statusStr);

            if (title == null || title.trim().isEmpty()) {
                session.setAttribute("errorMessage", "Title is required");
                response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=edit&id=" + slideshowId);
                return;
            }

            Slideshow slideshow = slideshowDAO.getSlideshowById(slideshowId);
            if (slideshow == null) {
                session.setAttribute("errorMessage", "Slideshow not found");
                response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=list");
                return;
            }

            // Handle image upload if a new file is provided
            String imageUrl = slideshow.getImageUrl(); // Default to existing image URL
            Part imagePart = request.getPart("image");
            
            if (imagePart != null && imagePart.getSize() > 0) {
                try {
                    String originalFileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
                    String lowerFileName = originalFileName.toLowerCase();
                    
                    if (!lowerFileName.endsWith(".jpg") && !lowerFileName.endsWith(".jpeg")
                            && !lowerFileName.endsWith(".png")) {
                        throw new ServletException("Unsupported file type. Only JPG, JPEG, and PNG are supported.");
                    }
                    
                    String extension = originalFileName.substring(originalFileName.lastIndexOf("."));
                    String uniqueFileName = generateMeaningfulFileName(title, extension);
                    String deployedPath = getServletContext().getRealPath("");
                    File deployedDir = new File(deployedPath);
                    File projectRoot = deployedDir.getParentFile().getParentFile();
                    File targetImageDir = new File(projectRoot, "web/images/slideshow");
                    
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
                    
                    imageUrl = "/images/slideshow/" + uniqueFileName;
                } catch (ServletException | IOException e) {
                    session.setAttribute("errorMessage", "Error uploading image: " + e.getMessage());
                    response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=edit&id=" + slideshowId);
                    return;
                }
            }
            
            // In edit mode, we require that an image exists, either the original or a new one
            if (imageUrl == null || imageUrl.trim().isEmpty()) {
                session.setAttribute("errorMessage", "An image is required");
                response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=edit&id=" + slideshowId);
                return;
            }

            slideshow.setTitle(title);
            slideshow.setDescription(description);
            slideshow.setImageUrl(imageUrl);
            slideshow.setLinkUrl(linkUrl);
            
            // Parse dates if provided
            if (startDateStr != null && !startDateStr.isEmpty()) {
                Date startDate = java.sql.Date.valueOf(startDateStr);
                slideshow.setStartDate(startDate);
            } else {
                slideshow.setStartDate(null);
            }
            
            if (endDateStr != null && !endDateStr.isEmpty()) {
                Date endDate = java.sql.Date.valueOf(endDateStr);
                slideshow.setEndDate(endDate);
            } else {
                slideshow.setEndDate(null);
            }
            
            slideshow.setStatus(status);
            
            // Update the timestamp
            slideshow.setUpdatedAt(new Date());
            
            slideshowDAO.updateSlideshow(slideshow);
            clearFormSessionAttributes(session);
            
            session.setAttribute("successMessage", "Slideshow updated successfully");
            response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=list");

        } catch (Exception e) {
            session.setAttribute("errorMessage", "Error updating slideshow: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=list");
        }
    }

    private void clearFormSessionAttributes(HttpSession session) {
        session.removeAttribute("form_title");
        session.removeAttribute("form_description");
        session.removeAttribute("form_image_url");
        session.removeAttribute("form_link_url");
        session.removeAttribute("form_start_date");
        session.removeAttribute("form_end_date");
        session.removeAttribute("form_status");
    }
      private void updateSlideshowStatus(HttpServletRequest request, HttpServletResponse response, boolean status)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        try {
            int slideshowId = Integer.parseInt(request.getParameter("id"));
            Slideshow slideshow = slideshowDAO.getSlideshowById(slideshowId);
            
            slideshow.setStatus(status);
            slideshowDAO.updateSlideshow(slideshow);
            
            if(status)
                session.setAttribute("successMessage", "Slideshow activated successfully");
            else
                session.setAttribute("successMessage", "Slideshow deactivated successfully");
            response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=list");
        } catch (Exception e) {
            session.setAttribute("errorMessage", "Error updating slideshow status: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/cms/slideshow?action=list");
        }
    }

    private String generateMeaningfulFileName(String title, String extension) {
        // Create a filename based on the title
        String baseFileName = title.trim().toLowerCase()
                .replaceAll("\\s+", "-")           // Replace spaces with hyphens
                .replaceAll("[^a-z0-9\\-]", "");   // Remove non-alphanumeric characters except hyphens
        
        // Add timestamp to ensure uniqueness
        String timestamp = String.valueOf(System.currentTimeMillis());
        
        return baseFileName + "-" + timestamp + extension;
    }
} 