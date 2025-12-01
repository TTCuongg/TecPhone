<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@page import="java.util.Map"%>
<%@page import="com.tecphone.entity.CartItem"%>
<%@page import="com.tecphone.entity.User"%>



<%
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) request.getAttribute("cart");
    User user = (User) request.getAttribute("user");
    String error = (String) request.getAttribute("error");

    double total = 0;
    if (cart != null) {
        for (CartItem ci : cart.values()) {
            total += ci.getQuantity() * ci.getProduct().getPrice();
        }
    }
%>

<style>
.checkout-container {
    width: 80%;
    margin: 30px auto;
    background: #fff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

.checkout-title {
    font-size: 28px;
    font-weight: bold;
    margin-bottom: 20px;
}

.error-box {
    background: #ffe6e6;
    padding: 12px;
    border-left: 4px solid red;
    margin-bottom: 20px;
    color: red;
    font-size: 16px;
}

.cart-table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 25px;
}

.cart-table th, .cart-table td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
}

.cart-table th {
    background: #f8f9fa;
    font-weight: bold;
}

.total-box {
    text-align: right;
    font-size: 22px;
    font-weight: bold;
    margin-top: 15px;
}

.balance {
    text-align: right;
    font-size: 16px;
    margin-bottom: 15px;
}

.pay-btn {
    display: inline-block;
    margin-top: 25px;
    padding: 12px 25px;
    background: #28a745;
    color: white;
    font-size: 18px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
}

.pay-btn:hover {
    background: #218838;
}
</style>

<div class="checkout-container">
    <div class="checkout-title">🛒 Thanh toán</div>

    <% if (error != null) { %>
        <div class="error-box">
            ⚠️ <%= error %>
        </div>
    <% } %>

    <table class="cart-table">
        <tr>
            <th>Sản phẩm</th>
            <th>Giá</th>
            <th>Số lượng</th>
            <th>Tổng</th>
        </tr>

        <% if (cart != null) { 
            for (CartItem ci : cart.values()) { %>

            <tr>
                <td><%= ci.getProduct().getProductName() %></td>
                <td><%= String.format("%,.0f₫", ci.getProduct().getPrice()) %></td>
                <td><%= ci.getQuantity() %></td>
                <td><%= String.format("%,.0f₫", ci.getQuantity() * ci.getProduct().getPrice()) %></td>
            </tr>

        <% }} %>
    </table>

    <div class="balance">
        💰 Số dư tài khoản: <b><%= String.format("%,.0f₫", user.getBalance()) %></b>
    </div>

    <div class="total-box">
        Tổng thanh toán: <span style="color: #e63946;"><%= String.format("%,.0f₫", total) %></span>
    </div>

    <form method="post" action="vanchuyen">
        <input type="hidden" name="totalAmount" value="<%= total %>">
        <button class="pay-btn" type="submit">Tiếp tục đến vận chuyển</button>
    </form>

</div>


