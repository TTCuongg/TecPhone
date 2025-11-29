<%-- 
    Document   : thanhtoanthanhcong
    Created on : Nov 30, 2025, 2:17:40 AM
    Author     : truon
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>



<style>
.success-box {
    width: 60%;
    margin: 50px auto;
    text-align: center;
    background: #ffffff;
    padding: 35px;
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
}

.success-icon {
    font-size: 70px;
    color: #28a745;
}

.success-title {
    font-size: 30px;
    font-weight: bold;
    margin-top: 10px;
}

.success-text {
    font-size: 18px;
    margin: 15px 0;
    color: #555;
}

.back-btn {
    display: inline-block;
    margin-top: 20px;
    padding: 12px 25px;
    font-size: 18px;
    background: #007bff;
    color: white;
    border-radius: 10px;
    text-decoration: none;
}

.back-btn:hover {
    background: #0069d9;
}
</style>

<div class="success-box">
    <div class="success-icon">✔️</div>
    <div class="success-title">Thanh toán thành công!</div>
    <div class="success-text">
        Đơn hàng của bạn đã được xử lý thành công.<br>
        Cảm ơn bạn đã mua sắm tại TecPhone! 🎉
    </div>

    <a href="trangchu" class="back-btn">Quay lại trang chủ</a>
</div>


