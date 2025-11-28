<%-- 
    Document   : chitietsanpham
    Created on : Nov 29, 2025, 3:32:54 AM
    Author     : truon
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${product.name}</title>

    <link rel="stylesheet" href="<c:url value="/assets/user/style_trangChiTietSanPham.css"/>" />
</head>
<body>

<div class="container">

    <div class="product-detail">

        <!-- LEFT: IMAGE -->
        <div class="detail-left">
            <img src="/images/${product.image}" class="detail-img">
        </div>

        <!-- RIGHT: INFO -->
        <div class="detail-right">

            <h2 class="detail-name">${product.name}</h2>

            <p class="detail-price">${product.price} VND</p>

            <p class="detail-brand">Thương hiệu: <b>${product.brand}</b></p>

            <p class="detail-desc">${product.description}</p>

            <a href="<c:url value='/giohang/add?id=${product.productId}'/>">Thêm vào giỏ hàng</a>

        </div>

    </div>

</div>

</body>
</html>

