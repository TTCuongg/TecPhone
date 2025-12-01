package com.tecphone.entity;

import java.util.Date;

public class Order {
    private int orderId;
    private int userId;
    private double totalAmount;
    private String status;

    private String shippingType;  // thêm
    private double shippingFee;   // thêm

    private Date createdAt;       // có thể dùng nếu muốn xem thời gian đặt hàng

    // GETTERS & SETTERS

    public int getOrderId() {
        return orderId;
    }
    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getUserId() {
        return userId;
    }
    public void setUserId(int userId) {
        this.userId = userId;
    }

    public double getTotalAmount() {
        return totalAmount;
    }
    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getStatus() {
        return status;
    }
    public void setStatus(String status) {
        this.status = status;
    }

    public String getShippingType() {
        return shippingType;
    }
    public void setShippingType(String shippingType) {
        this.shippingType = shippingType;
    }

    public double getShippingFee() {
        return shippingFee;
    }
    public void setShippingFee(double shippingFee) {
        this.shippingFee = shippingFee;
    }

    public Date getCreatedAt() {
        return createdAt;
    }
    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }
}
