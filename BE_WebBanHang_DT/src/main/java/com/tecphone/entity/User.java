package com.tecphone.entity;


public class User {
private Integer userId;
private String username;
private String password; // lưu hash
private String email;
private String fullName;
private String phone;
private String address;
private String role;


// getters & setters
public Integer getUserId() { return userId; }
public void setUserId(Integer userId) { this.userId = userId; }
public String getUsername() { return username; }
public void setUsername(String username) { this.username = username; }
public String getPassword() { return password; }
public void setPassword(String password) { this.password = password; }
public String getEmail() { return email; }
public void setEmail(String email) { this.email = email; }
public String getFullName() { return fullName; }
public void setFullName(String fullName) { this.fullName = fullName; }
public String getPhone() { return phone; }
public void setPhone(String phone) { this.phone = phone; }
public String getAddress() { return address; }
public void setAddress(String address) { this.address = address; }
public String getRole() { return role; }
public void setRole(String role) { this.role = role; }



private Double balance;

    public Double getBalance() {
        return balance == null ? 0.0 : balance;
    }
    public void setBalance(Double balance) {
        this.balance = balance;
    }
}
