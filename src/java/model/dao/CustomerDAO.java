package model.dao;

import dao.BusinessException;
import jakarta.ejb.Stateless;
import java.util.List;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import java.util.Calendar;
import java.util.Date;
import model.entity.Address;
import model.entity.Customer;
import model.entity.Securityquestion;

@Stateless
public class CustomerDAO {

    @PersistenceContext
    private EntityManager em;

    public void register(Customer cust, String confirmPassword) throws BusinessException {
        // null check
        if (cust == null || cust.getUsername() == null || cust.getUsername().isEmpty() || cust.getPassword() == null
                || cust.getPassword().isEmpty() || cust.getName() == null || cust.getName().isEmpty()
                || cust.getContactNumber() == null || cust.getContactNumber().isEmpty() || cust.getEmail() == null
                || cust.getEmail().isEmpty() || cust.getBirthdate() == null) {
            throw new BusinessException("Fields cannot be empty. Please fill in your information. ");
        }
        // check existed data
        if (isExistUsername(cust.getUsername())) {
            throw new BusinessException("This username already exist. Please try another username. ");
        }
        if (isExistEmail(cust.getEmail())) {
            throw new BusinessException("This email already exist. Please try another email. ");
        }
        if (isExistContactNo(cust.getContactNumber())) {
            throw new BusinessException("This contact number already exist. Please try another contact number. ");
        }
        // validation
        if (cust.getUsername().length() > 30) {
            throw new BusinessException("Username are too long. ");
        }
        if (cust.getName().length() > 30) {
            throw new BusinessException("Full name are too long. ");
        }
        if (!isValidFullName(cust.getName())) {
            throw new BusinessException("Digits and symbols are not allowed, and name cannot more than 30 characters. ");
        }
        if (!isValidUsername(cust.getUsername())) {
            throw new BusinessException("Cannot include '#' or space in username. ");
        }
        if (!isValidPassword(cust.getPassword())) {
            throw new BusinessException("Invalid password format. Password must be at least 8 characters. ");
        }
        if (!isValidContactNumber(cust.getContactNumber())) {
            throw new BusinessException("Invalid contact number. Contact number should be 10 - 11 digits without (-). ");
        }
        if (!isValidEmail(cust.getEmail())) {
            throw new BusinessException("Invalid email. ");
        }
        if (!isValidBirthdate(cust.getBirthdate())) {
            throw new BusinessException("Age must be above 18 and below 100. ");
        }
        if (!isValidSecurityAnswer(cust.getSecurityAnswer())) {
            throw new BusinessException("Cannot include '#' in security answer. ");
        }

        // confirm password
        if (!cust.getPassword().equals(confirmPassword)) {
            throw new BusinessException("Confirm password doesn't match with the password. ");
        }

        cust.setTrash(false);
    }

    public void saveCust(Customer cust) throws BusinessException {
        try {
            // save into database
            em.persist(cust);

        } catch (Exception ex) {
            throw new BusinessException("Unexpected error: " + ex.getMessage());
        }
    }

    public Customer addCust(Customer cust) throws BusinessException {

        // null check
        if (cust == null || cust.getName() == null || cust.getName().isEmpty() || cust.getContactNumber() == null
                || cust.getContactNumber().isEmpty() || cust.getEmail() == null || cust.getEmail().isEmpty()) {
            throw new BusinessException("Fields cannot be empty. Please fill in the information. ");
        }
        // check existed data
        if (isExistEmail(cust.getEmail())) {
            throw new BusinessException("This email already exist. Please try another email. ");
        }
        if (isExistContactNo(cust.getContactNumber())) {
            throw new BusinessException("This contact number already exist. Please try another contact number. ");
        }
        // validation
        if (cust.getName().length() > 30) {
            throw new BusinessException("Full name are too long. ");
        }
        if (!isValidFullName(cust.getName())) {
            throw new BusinessException("Digits and symbols are not allowed, and name cannot more than 30 characters. ");
        }
        if (!isValidContactNumber(cust.getContactNumber())) {
            throw new BusinessException("Invalid contact number. Contact number should be 10 - 11 digits without (-). ");
        }
        if (!isValidEmail(cust.getEmail())) {
            throw new BusinessException("Invalid email format. ");
        }
        if (!isValidBirthdate(cust.getBirthdate())) {
            throw new BusinessException("Age must be above 18 and below 100. ");
        }

        // generate default username & password
        Integer lastId = getLastCustomerID();
        if (lastId == null) {
            lastId = 0;
        }
        String[] nameParts = cust.getName().split(" ");
        cust.setUsername(nameParts[0] + String.format("#%05d", lastId + 1));
        cust.setPassword(cust.getUsername());

        //set default security question & answer
        cust.setQuestionId(getSecurityQuestionList().get(0));
        cust.setSecurityAnswer(cust.getUsername());

        cust.setTrash(false);

        try {
            // save into database
            em.persist(cust);
            return cust;

        } catch (Exception ex) {
            throw new BusinessException("Unexpected error: " + ex.getMessage());
        }
    }

    public Customer login(String username, String password) {

        Query query = em.createNativeQuery(
                "SELECT * FROM customer WHERE trash != 1 AND BINARY username = ? AND BINARY password = ?",
                Customer.class
        );
        query.setParameter(1, username);
        query.setParameter(2, password);
        List<Customer> customers = query.getResultList();
        if (!customers.isEmpty()) {
            return customers.get(0);
        }
        return null;
    }

    public void editCustomer(Customer oldCust, Customer newCust) throws BusinessException {

        // null check
        if (newCust.getName() == null || newCust.getName().isEmpty() || newCust.getContactNumber() == null
                || newCust.getContactNumber().isEmpty() || newCust.getEmail() == null || newCust.getEmail().isEmpty()) {
            throw new BusinessException("Fields cannot be empty. Please fill in the information. ");
        }
        // check existed data
        if (!oldCust.getEmail().equals(newCust.getEmail()) && isExistEmail(newCust.getEmail())) {
            throw new BusinessException("This email already exist. Please try another email. ");
        }
        if (!oldCust.getContactNumber().equals(newCust.getContactNumber()) && isExistContactNo(newCust.getContactNumber())) {
            throw new BusinessException("This contact number already exist. Please try another contact number. ");
        }
        // validation
        if (newCust.getName().length() > 30) {
            throw new BusinessException("Full name are too long. ");
        }
        if (!isValidFullName(newCust.getName())) {
            throw new BusinessException("Digits and symbols are not allowed. ");
        }
        if (!isValidContactNumber(newCust.getContactNumber())) {
            throw new BusinessException("Invalid contact number. Contact number should be 10 - 11 digits without (-). ");
        }
        if (!isValidEmail(newCust.getEmail())) {
            throw new BusinessException("Invalid email format. ");
        }
        if (!isValidBirthdate(newCust.getBirthdate())) {
            throw new BusinessException("Age must be above 18 and below 100. ");
        }

        oldCust.setName(newCust.getName());
        oldCust.setBirthdate(newCust.getBirthdate());
        oldCust.setContactNumber(newCust.getContactNumber());
        oldCust.setEmail(newCust.getEmail());
        oldCust.setGender(newCust.getGender());

        // save into database
        em.merge(oldCust);
    }

    public void deleteCustomer(int id) {
        Customer cust = getCustomerByID(id);
        cust.setTrash(true);
        em.merge(cust);
    }

    public void deleteCustomer(Customer cust) {
        cust.setTrash(true);
        em.merge(cust);
    }

    public boolean resetPassword(Customer cust, String currentPassword, String newPassword, String confirmPassword) throws BusinessException {
        if (!cust.getPassword().equals(currentPassword)) {
            throw new BusinessException("Password incorrect! Please try again. ");
        }
        if (cust.getPassword().equals(newPassword)) {
            throw new BusinessException("New password and current password cannot be the same. ");
        }
        if (!isValidPassword(newPassword)) {
            throw new BusinessException("Invalid password format. Password must be at least 8 characters. ");
        }
        if (!newPassword.equals(confirmPassword)) {
            throw new BusinessException("Confirm password doesn't match with new password. ");
        }

        cust.setPassword(newPassword);
        em.merge(cust);
        return true;
    }

    public boolean resetSecurityAnswer(Customer cust) throws BusinessException {
        if (!isValidSecurityAnswer(cust.getSecurityAnswer())) {
            throw new BusinessException("Cannot include '#' in security answer. ");
        }

        em.merge(cust);
        return true;
    }

    public boolean resetPassword(Customer cust, String newPassword, String confirmPassword) throws BusinessException {
        if (!isValidPassword(newPassword)) {
            throw new BusinessException("Invalid password format. Password must be at least 8 characters. ");
        }
        if (cust.getPassword().equals(newPassword)) {
            throw new BusinessException("New password and current password cannot be the same. ");
        }
        if (!newPassword.equals(confirmPassword)) {
            throw new BusinessException("Confirm password doesn't match with new password. ");
        }

        cust.setPassword(newPassword);
        em.merge(cust);
        return true;
    }

    public List<Customer> getCustomerList(String username, String name, String email, String contactNumber, String status) {

        Query query = em.createQuery("SELECT c FROM Customer c WHERE "
                + "c.username LIKE :username "
                + "AND c.name LIKE :name "
                + "AND c.email LIKE :email "
                + "AND c.contactNumber LIKE :contactNumber "
                + ((status == null || !status.equals("all")) ? "AND c.trash = :trash " : ""),
                Customer.class);
        query.setParameter("username", username != null ? "%" + username + "%" : "%");
        query.setParameter("name", name != null ? "%" + name + "%" : "%");
        query.setParameter("email", email != null ? "%" + email + "%" : "%");
        query.setParameter("contactNumber", contactNumber != null ? "%" + contactNumber + "%" : "%");
        if (status == null || status.equals("active")) {
            query.setParameter("trash", false);
        } else if (status.equals("deactivated")) {
            query.setParameter("trash", true);
        }

        List<Customer> customerList = query.getResultList();
        return customerList;
    }

    public Customer getCustomerByID(int id) {

        Customer customer = em.createNamedQuery("Customer.findByCustomerId", Customer.class)
                .setParameter("customerId", id)
                .getSingleResult();

        return customer;
    }
    
    public Customer getActiveCustomerByID(int id) {

        List<Customer> customers = em.createNamedQuery("Customer.findByCustomerIdNotTrashed", Customer.class)
                .setParameter("customerId", id)
                .getResultList();
        if (!customers.isEmpty()) {
            return customers.get(0);
        }
        return null;
    }

    public Customer getCustomerByUsername(String username) {

        List<Customer> customers = em.createNamedQuery("Customer.findByUsername", Customer.class)
                .setParameter("username", username)
                .getResultList();
        if (!customers.isEmpty()) {
            return customers.get(0);
        }
        return null;
    }

    public Integer getLastCustomerID() {

        Query query = em.createQuery(
                "SELECT c.customerId FROM Customer c WHERE c.trash != true ORDER BY c.customerId DESC");
        query.setMaxResults(1);
        List<?> result = query.getResultList();

        if (result.isEmpty()) {
            return null;
        } else {
            return (Integer) result.get(0);
        }

    }

    public boolean isExistUsername(String username) throws BusinessException {

        try {

            Query query = em.createQuery("SELECT c FROM Customer c WHERE c.username = :username");
            query.setParameter("username", username);
            List<?> result = query.getResultList();

            return !result.isEmpty();
        } catch (Exception ex) {
            throw ex;
        }
    }

    public boolean isExistEmail(String email) throws BusinessException {

        try {
            Query query = em.createNamedQuery("Customer.findByEmail", Customer.class);
            query.setParameter("email", email);
            List<?> result = query.getResultList();

            return !result.isEmpty();
        } catch (Exception ex) {
            throw ex;
        }
    }

    public boolean isExistContactNo(String contactNo) throws BusinessException {

        try {
            Query query = em.createNamedQuery("Customer.findByContactNumber", Customer.class);
            query.setParameter("contactNumber", contactNo);
            List<?> result = query.getResultList();

            return !result.isEmpty();
        } catch (Exception ex) {
            throw ex;
        }
    }

    private boolean isValidFullName(String name) {
        String regex = "^[A-Za-z ]+$";
        return name.matches(regex);
    }

    private boolean isValidUsername(String username) {
        return !username.contains("#") && !username.contains(" ");
    }

    private boolean isValidPassword(String password) {
        String regex = "^.{8,}$";
        return password.matches(regex) && !password.contains("#");
    }

    private boolean isValidContactNumber(String contactNumber) {
        String regex = "^[0-9]{10,11}$";
        return contactNumber.matches(regex);
    }

    private boolean isValidEmail(String email) {
        String regex = "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$";
        return email.matches(regex);
    }

    private boolean isValidBirthdate(Date date) {
        Calendar calendar1 = Calendar.getInstance();
        calendar1.add(Calendar.YEAR, -18);
        Date ageAbove18 = calendar1.getTime();

        Calendar calendar2 = Calendar.getInstance();
        calendar2.add(Calendar.YEAR, -100);
        Date ageAbove100 = calendar2.getTime();

        return date.after(ageAbove100) && !date.after(ageAbove18);
    }

    private boolean isValidSecurityAnswer(String securityAnswer) {
        return !securityAnswer.contains("#");
    }

    //security question methods
    public Securityquestion getSecurityQuestionByID(int id) {

        Query query = em.createNamedQuery("Securityquestion.findByQuestionId", Securityquestion.class);
        query.setParameter("questionId", id);
        Securityquestion result = (Securityquestion) query.getSingleResult();

        return result;
    }

    public List<Securityquestion> getSecurityQuestionList() {

        Query query = em.createNamedQuery("Securityquestion.findAll", Securityquestion.class);
        List<Securityquestion> result = query.getResultList();

        return result;
    }

    //address
    public List<Address> findAddressByCustomer(Customer cust) {

        Query query = em.createQuery("SELECT a FROM Address a WHERE a.customerId = :cust AND a.trash != true ", Address.class);
        query.setParameter("cust", cust);
        List<Address> result = query.getResultList();

        return result;
    }

    public Address addAddress(Address address) throws BusinessException {
        // null check
        if (address == null || address.getAddress() == null || address.getAddress().isEmpty()
                || address.getPostcode() == null || address.getPostcode().isEmpty() || address.getCity() == null
                || address.getCity().isEmpty() || address.getState() == null || address.getState().isEmpty()) {
            throw new BusinessException("Fields cannot be empty. ");
        }

        // validation
        if (!isValidPostcode(address.getPostcode())) {
            throw new BusinessException("Invalid postcode. ");
        }
        if (!isValidCity(address.getCity())) {
            throw new BusinessException("Invalid city name. Only alphabets and digits are allowed. ");
        }
        if (!State.isValidState(address.getState())) {
            throw new BusinessException("State not found. ");
        }

        address.setTrash(false);

        if (address.getDefaultAddress() == true) {
            List<Address> addressList = findAddressByCustomer(address.getCustomerId());

            // set other address as not default
            if (addressList != null && !addressList.isEmpty()) {
                for (Address a : addressList) {
                    if (a.getDefaultAddress()) {
                        a.setDefaultAddress(false);
                        em.merge(address);
                    }
                }
            }
        }

        // save into db
        em.persist(address);

        return address;
    }

    public void deleteAddress(int id) {

        Query query = em.createNamedQuery("Address.findByAddressId", Address.class);
        query.setParameter("addressId", id);
        Address address = (Address) query.getSingleResult();

        address.setTrash(true);

        em.merge(address);
    }

    public Address setDefaultAddress(int id, Customer cust) {
        Query query = em.createNamedQuery("Address.findByAddressId", Address.class);
        query.setParameter("addressId", id);
        Address address = (Address) query.getSingleResult();

        List<Address> addressList = findAddressByCustomer(cust);

        // set other address as not default
        if (addressList != null && !addressList.isEmpty()) {
            for (Address a : addressList) {
                if (a.getDefaultAddress()) {
                    a.setDefaultAddress(false);
                    em.merge(address);
                }
            }
        }

        address.setDefaultAddress(true);
        em.merge(address);

        return address;
    }

    private boolean isValidPostcode(String postcode) {
        String regex = "^\\d{5}$";
        return postcode.matches(regex);
    }

    private boolean isValidCity(String city) {
        String regex = "^[a-zA-Z0-9 ]+$";
        return city != null && city.matches(regex);
    }

    public Address getDefaultAddressByCustomerId(int customerId) {
        try {
            Customer customer = getCustomerByID(customerId);
            if (customer == null) {
                return null;
            }

            Query query = em.createQuery(
                    "SELECT a FROM Address a WHERE a.customerId = :customer AND a.defaultAddress = true AND a.trash != true",
                    Address.class
            );
            query.setParameter("customer", customer);

            List<Address> results = query.getResultList();
            if (!results.isEmpty()) {
                return results.get(0);
            }

            List<Address> allAddresses = findAddressByCustomer(customer);
            if (!allAddresses.isEmpty()) {
                return allAddresses.get(0);
            }

            return null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public Address getAddressById(int addressId) {
        try {
            return em.find(Address.class, addressId);
        } catch (Exception ex) {
            System.out.println("Error getting address by ID: " + ex.getMessage());
            return null;
        }
    }

    public long countCustomersByDateRange(Date start, Date end) {
        String jpql = "SELECT COUNT(DISTINCT c.customerId) FROM Customer c WHERE c.trash=false AND c.createdAt BETWEEN :start AND :end";
        return em.createQuery(jpql, Long.class)
                .setParameter("start", start)
                .setParameter("end", end)
                .getSingleResult();
    }

}
