<%-- 
    Document   : taikhoan
    Created on : Nov 26, 2025, 11:04:20 PM
    Author     : truon
--%>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <title>Tài Khoản - TecPhone</title>
    <link rel="stylesheet" href="<c:url value='/assets/user/style_TaiKhoan.css' />">
</head>

<body>

<section class="account-section">
    <div class="account-container">

        <h1>Thông Tin Tài Khoản</h1>

        <div class="info-box">
            <p><strong>Tên đăng nhập:</strong> ${user.username}</p>
            <p><strong>Họ và tên:</strong> ${user.fullName}</p>
            <p><strong>Email:</strong> ${user.email}</p>
            <p><strong>Số điện thoại:</strong> ${user.phone}</p>
            <p><strong>Địa chỉ:</strong> ${user.address}</p>

            <div class="balance-box">
                <p><strong>Số dư tài khoản:</strong> 
                    <span class="money">${user.balance} VNĐ</span>
                </p>
            </div>
        </div>

        <h2>Nạp Tiền</h2>

        <form method="post" action="<c:url value='/nap-tien' />" class="addmoney-form">
            <input type="number" name="amount" step="1000" min="1000"
                   placeholder="Nhập số tiền cần nạp" required />

            <button type="submit" class="btn-submit">Nạp Tiền</button>
        </form>

    </div>
</section>

</body>
</html>
