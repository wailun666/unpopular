/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.entity;

import model.entity.Customer;
import jakarta.persistence.Basic;
import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import java.io.Serializable;
import java.util.List;

/**
 *
 * @author jieer
 */
@Entity
@Table(name = "securityquestion")
@NamedQueries({
    @NamedQuery(name = "Securityquestion.findAll", query = "SELECT s FROM Securityquestion s WHERE s.trash = false"),
    @NamedQuery(name = "Securityquestion.findByQuestionId", query = "SELECT s FROM Securityquestion s WHERE s.questionId = :questionId"),
    @NamedQuery(name = "Securityquestion.findByQuestion", query = "SELECT s FROM Securityquestion s WHERE s.question = :question"),
    @NamedQuery(name = "Securityquestion.findByTrash", query = "SELECT s FROM Securityquestion s WHERE s.trash = :trash")})
public class Securityquestion implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "question_id")
    private Integer questionId;
    @Basic(optional = false)
    @Column(name = "question")
    private String question;
    @Column(name = "trash")
    private Boolean trash;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "questionId")
    private List<Customer> customerList;

    public Securityquestion() {
    }

    public Securityquestion(Integer questionId) {
        this.questionId = questionId;
    }

    public Securityquestion(Integer questionId, String question) {
        this.questionId = questionId;
        this.question = question;
    }

    public Integer getQuestionId() {
        return questionId;
    }

    public void setQuestionId(Integer questionId) {
        this.questionId = questionId;
    }

    public String getQuestion() {
        return question;
    }

    public void setQuestion(String question) {
        this.question = question;
    }

    public Boolean getTrash() {
        return trash;
    }

    public void setTrash(Boolean trash) {
        this.trash = trash;
    }

    public List<Customer> getCustomerList() {
        return customerList;
    }

    public void setCustomerList(List<Customer> customerList) {
        this.customerList = customerList;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (questionId != null ? questionId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Securityquestion)) {
            return false;
        }
        Securityquestion other = (Securityquestion) object;
        if ((this.questionId == null && other.questionId != null) || (this.questionId != null && !this.questionId.equals(other.questionId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "model.Securityquestion[ questionId=" + questionId + " ]";
    }
    
}
