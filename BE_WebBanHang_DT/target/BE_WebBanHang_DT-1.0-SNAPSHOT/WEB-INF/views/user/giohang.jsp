<%-- 
    Document   : giohang
    Created on : Nov 29, 2025, 4:45:36 AM
    Author     : truon
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h1>Giỏ hàng của bạn</h1>
    <link rel="stylesheet" href="<c:url value='/assets/user/style_gioHang.css'/>" />

<c:if test="${empty cart}">
    <p>Giỏ hàng trống!</p>
</c:if>

<c:if test="${not empty cart}">
<table class="cart-table">
    <tr>
        <th>Ảnh</th>
        <th>Sản phẩm</th>
        <th>Giá</th>
        <th>Số lượng</th>
        <th>Tổng</th>
        <th></th>
    </tr>

    <c:forEach var="item" items="${cart}">
        <tr>
            <td><img src="/images/${item.value.product.image}" width="80"></td>

            <td>${item.value.product.name}</td>

            <td>${item.value.product.price}₫</td>

            <td>
<!--                <form action="/giohang/update" method="post">-->
                    <form action="${pageContext.request.contextPath}/giohang/update" method="post">
                    <input type="hidden" name="productId" value="${item.value.product.productId}">
                    <input type="number" name="quantity" value="${item.value.quantity}" min="1">
                    <button type="submit">Cập nhật</button>
                </form>
            </td>

            <td>${item.value.totalPrice}₫</td>

            <td>
<!--            <a href="/giohang/remove?id=${item.value.product.productId}">❌</a>-->
                <a href="${pageContext.request.contextPath}/giohang/remove?id=${item.value.product.productId}">❌</a>
            </td>
        </tr>
    </c:forEach>
</table>

<h2>Tổng thanh toán: ${total}₫</h2>

<!--<a href="/thanhtoan" class="checkout-btn">Thanh toán</a>-->
<a href="${pageContext.request.contextPath}/thanhtoan" class="checkout-btn">Thanh toán</a>
</c:if>

