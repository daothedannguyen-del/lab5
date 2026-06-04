package com.lab5.dao;

import com.lab5.entity.User;
import jakarta.persistence.*;
import java.util.List;
import java.util.regex.Pattern;

public class UserManager {
    private EntityManagerFactory factory;
    private EntityManager em;
    
    // Regex validation patterns
    private static final Pattern EMAIL_PATTERN = 
        Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$");
    
    private static final Pattern VIETNAM_PHONE_PATTERN = 
        Pattern.compile("^(0|\\+84)(3|5|7|8|9)\\d{8}$");
    
    public UserManager() {
        factory = Persistence.createEntityManagerFactory("PolyOEUnit");
        em = factory.createEntityManager();
    }
    
    // Validation methods
    public boolean isValidEmail(String email) {
        return email != null && EMAIL_PATTERN.matcher(email).matches();
    }
    
    public boolean isValidPhone(String phone) {
        return phone == null || phone.isEmpty() || VIETNAM_PHONE_PATTERN.matcher(phone).matches();
    }
    
    // Get all users
    public List<User> getAllUsers() {
        String jpql = "SELECT u FROM User u ORDER BY u.id";
        TypedQuery<User> query = em.createQuery(jpql, User.class);
        return query.getResultList();
    }
    
    // Find by ID
    public User findById(String id) {
        return em.find(User.class, id);
    }
    
    // Create user
    public String createUser(User user) {
        if (!isValidEmail(user.getEmail())) {
            return "Email không hợp lệ!";
        }
        if (!isValidPhone(user.getPhone())) {
            return "Số điện thoại không hợp lệ! (Phải là số Việt Nam 10 số)";
        }
        if (findById(user.getId()) != null) {
            return "ID đã tồn tại!";
        }
        
        try {
            em.getTransaction().begin();
            em.persist(user);
            em.getTransaction().commit();
            return "success";
        } catch (Exception e) {
            em.getTransaction().rollback();
            return "Lỗi: " + e.getMessage();
        }
    }
    
    // Update user
    public String updateUser(User user) {
        if (!isValidEmail(user.getEmail())) {
            return "Email không hợp lệ!";
        }
        if (!isValidPhone(user.getPhone())) {
            return "Số điện thoại không hợp lệ!";
        }
        
        User existing = findById(user.getId());
        if (existing == null) {
            return "Không tìm thấy user!";
        }
        
        try {
            em.getTransaction().begin();
            existing.setFullname(user.getFullname());
            existing.setEmail(user.getEmail());
            existing.setPhone(user.getPhone());
            existing.setPassword(user.getPassword());
            existing.setAdmin(user.isAdmin());
            em.merge(existing);
            em.getTransaction().commit();
            return "success";
        } catch (Exception e) {
            em.getTransaction().rollback();
            return "Lỗi: " + e.getMessage();
        }
    }
    
    // Delete user
    public String deleteUser(String id) {
        User user = findById(id);
        if (user == null) {
            return "Không tìm thấy user!";
        }
        
        try {
            em.getTransaction().begin();
            em.remove(user);
            em.getTransaction().commit();
            return "success";
        } catch (Exception e) {
            em.getTransaction().rollback();
            return "Lỗi: " + e.getMessage();
        }
    }
    
    // Bài 3: Tìm user email @fpt.edu.vn và không phải admin
    public List<User> findFptNonAdminUsers() {
        String jpql = "SELECT u FROM User u WHERE u.email LIKE :email AND u.admin = :admin";
        TypedQuery<User> query = em.createQuery(jpql, User.class);
        query.setParameter("email", "%@fpt.edu.vn");
        query.setParameter("admin", false);
        return query.getResultList();
    }
    
    // Search users by keyword (fullname or email)
    public List<User> searchUsers(String keyword) {
        String jpql = "SELECT u FROM User u WHERE u.fullname LIKE :kw OR u.email LIKE :kw";
        TypedQuery<User> query = em.createQuery(jpql, User.class);
        query.setParameter("kw", "%" + keyword + "%");
        return query.getResultList();
    }
    
    public void close() {
        if (em != null) em.close();
        if (factory != null) factory.close();
    }
}