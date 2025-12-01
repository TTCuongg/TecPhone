<%-- 
    Document   : vanchuyen
    Created on : Dec 2, 2025, 4:02:24 AM
    Author     : truon
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    com.tecphone.entity.User user = (com.tecphone.entity.User) request.getAttribute("user");
    Double totalAmount = (Double) request.getAttribute("totalAmount");
    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>

<h2>🚚 Chọn phương thức vận chuyển</h2>

<c:if test="${not empty error}">
    <div style="color:red; font-weight:bold">${error}</div>
</c:if>

<c:if test="${not empty success}">
    <div style="color:green; font-weight:bold">${success}</div>
    <p>Tổng thanh toán: ${finalAmount}₫</p>
</c:if>

<form method="post" action="vanchuyen">
    <input type="hidden" name="totalAmount" value="<%= totalAmount %>">
    <label><input type="radio" name="shipping" value="slow" checked> Vận chuyển chậm - Miễn phí</label><br>
    <label><input type="radio" name="shipping" value="fast"> Vận chuyển nhanh - 50,000₫</label><br>
    <label><input type="radio" name="shipping" value="express"> Hỏa tốc - 150,000₫</label><br><br>
    <button type="submit">Thanh toán</button>
</form>

