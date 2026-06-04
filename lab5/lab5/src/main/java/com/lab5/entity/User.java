package com.lab5.entity;

import jakarta.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "Users")
public class User implements Serializable {
    @Id
    @Column(name = "Id", length = 20)
    private String id;
    
    @Column(name = "Password", length = 50, nullable = false)
    private String password;
    
    @Column(name = "Fullname", length = 50, nullable = false)
    private String fullname;
    
    @Column(name = "Email", length = 50, nullable = false)
    private String email;
    
    @Column(name = "Phone", length = 15)
    private String phone;
    
    @Column(name = "Admin", nullable = false)
    private boolean admin;
    
    // Constructors
    public User() {}
    
    public User(String id, String password, String fullname, String email, String phone, boolean admin) {
        this.id = id;
        this.password = password;
        this.fullname = fullname;
        this.email = email;
        this.phone = phone;
        this.admin = admin;
    }
    
    // Getters and Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    
    public String getFullname() { return fullname; }
    public void setFullname(String fullname) { this.fullname = fullname; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
    public boolean isAdmin() { return admin; }
    public void setAdmin(boolean admin) { this.admin = admin; }
}