/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.entity;

import jakarta.persistence.Basic;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import java.io.Serializable;
import java.util.Date;
import javax.xml.bind.annotation.XmlRootElement;

/**
 *
 * @author Jeff
 */
@Entity
@Table(name = "slideshow")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Slideshow.findAll", query = "SELECT s FROM Slideshow s"),
    @NamedQuery(name = "Slideshow.findById", query = "SELECT s FROM Slideshow s WHERE s.id = :id"),
    @NamedQuery(name = "Slideshow.findByTitle", query = "SELECT s FROM Slideshow s WHERE s.title = :title"),
    @NamedQuery(name = "Slideshow.findByImageUrl", query = "SELECT s FROM Slideshow s WHERE s.imageUrl = :imageUrl"),
    @NamedQuery(name = "Slideshow.findByLinkUrl", query = "SELECT s FROM Slideshow s WHERE s.linkUrl = :linkUrl"),
    @NamedQuery(name = "Slideshow.findByStartDate", query = "SELECT s FROM Slideshow s WHERE s.startDate = :startDate"),
    @NamedQuery(name = "Slideshow.findByEndDate", query = "SELECT s FROM Slideshow s WHERE s.endDate = :endDate"),
    @NamedQuery(name = "Slideshow.findByStatus", query = "SELECT s FROM Slideshow s WHERE s.status = :status"),
    @NamedQuery(name = "Slideshow.findByCreatedAt", query = "SELECT s FROM Slideshow s WHERE s.createdAt = :createdAt"),
    @NamedQuery(name = "Slideshow.findByUpdatedAt", query = "SELECT s FROM Slideshow s WHERE s.updatedAt = :updatedAt")})
public class Slideshow implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "id")
    private Integer id;
    @Basic(optional = false)
    @Column(name = "title")
    private String title;
    @Column(name = "description")
    private String description;
    @Basic(optional = false)
    @Column(name = "image_url")
    private String imageUrl;
    @Column(name = "link_url")
    private String linkUrl;
    @Column(name = "start_date")
    @Temporal(TemporalType.DATE)
    private Date startDate;
    @Column(name = "end_date")
    @Temporal(TemporalType.DATE)
    private Date endDate;
    @Column(name = "status")
    private Boolean status;
    @Column(name = "created_at")
    @Temporal(TemporalType.TIMESTAMP)
    private Date createdAt;
    @Column(name = "updated_at")
    @Temporal(TemporalType.TIMESTAMP)
    private Date updatedAt;

    public Slideshow() {
    }

    public Slideshow(Integer id) {
        this.id = id;
    }

    public Slideshow(Integer id, String title, String imageUrl) {
        this.id = id;
        this.title = title;
        this.imageUrl = imageUrl;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }
    
    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public String getLinkUrl() {
        return linkUrl;
    }

    public void setLinkUrl(String linkUrl) {
        this.linkUrl = linkUrl;
    }

    public Date getStartDate() {
        return startDate;
    }

    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    public Boolean getStatus() {
        return status;
    }

    public void setStatus(Boolean status) {
        this.status = status;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public Date getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Date updatedAt) {
        this.updatedAt = updatedAt;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (id != null ? id.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Slideshow)) {
            return false;
        }
        Slideshow other = (Slideshow) object;
        if ((this.id == null && other.id != null) || (this.id != null && !this.id.equals(other.id))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "model.entity.Slideshow[ id=" + id + " ]";
    }

}
