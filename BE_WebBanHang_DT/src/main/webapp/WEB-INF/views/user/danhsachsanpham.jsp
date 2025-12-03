x<%-- 
    Document   : danhsachsanpham
    Created on : Nov 20, 2025, 3:53:32 PM
    Author     : truon
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Danh sách sản phẩm</title>

    <link rel="stylesheet" href="<c:url value="/assets/user/style_trangDanhSachSanPham.css"/>" />
</head>
<body>

<div class="container">



    <div class="product-grid">
        <c:forEach var="p" items="${products}">
            <div class="product-card">
                <img src="${pageContext.request.contextPath}/assets/user/images/${p.image}" 
                 class="product-img">

                <div class="product-info">
                    <h3 class="product-name">${p.name}</h3>
                    <p class="product-price">${p.price} VND</p>

                    <a href="<c:url value="/chitietsanpham/${p.productId}" />" class="btn-detail">Xem chi tiết</a>                </div>
            </div>
        </c:forEach>
    </div>

</div>

</body>
</html>
