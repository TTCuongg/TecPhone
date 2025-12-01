<%-- 
    Document   : vanchuyen-success
    Created on : Dec 2, 2025, 4:07:45 AM
    Author     : truon
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@page import="com.tecphone.entity.User"%>

<%
    User user = (User) request.getAttribute("user");
    Double finalAmount = (Double) request.getAttribute("finalAmount");
    String success = (String) request.getAttribute("success");
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán thành công - TecPhone</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f8;
            margin: 0;
            padding: 0;
        }
        .success-container {
            max-width: 600px;
            margin: 80px auto;
            background: #fff;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            text-align: center;
        }
        .success-icon {
            font-size: 60px;
            color: #28a745;
            margin-bottom: 20px;
        }
        .success-title {
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 10px;
            color: #333;
        }
        .success-message {
            font-size: 18px;
            margin-bottom: 25px;
            color: #555;
        }
        .details-box {
            text-align: left;
            background: #f8f9fa;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
        }
        .details-box p {
            margin: 8px 0;
            font-size: 16px;
        }
        .btn-group {
            display: flex;
            justify-content: center;
            gap: 20px;
        }
        .btn {
            padding: 12px 25px;
            font-size: 16px;
            text-decoration: none;
            color: #fff;
            border-radius: 8px;
            transition: 0.3s;
        }
        .btn-home {
            background-color: #007bff;
        }
        .btn-home:hover {
            background-color: #0069d9;
        }
        .btn-account {
            background-color: #28a745;
        }
        .btn-account:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>
    <div class="success-container">
        <div class="success-icon">✅</div>
        <div class="success-title">Thanh toán thành công!</div>
        <div class="success-message">
            Cảm ơn bạn đã mua hàng tại TecPhone.
        </div>


        <div class="btn-group">
            <a href="trangchu" class="btn btn-home">🏠 Quay về Trang chủ</a>
            <a href="taikhoan" class="btn btn-account">👤 Xem Tài khoản</a>
        </div>
    </div>
</body>
</html>
