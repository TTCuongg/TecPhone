<%-- 
    Document   : header
    Created on : Nov 13, 2025, 1:44:00 AM
    Author     : truon
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.tecphone.entity.User" %>

<%
    User userLogin = (User) session.getAttribute("userLogin");
%>

<div class="top-bar">
    <div class="container">
        <div class="contact-info">
            <span>📞 Hotline: 1900 1234</span>
            <span>✉️ Email: support@tecphone.vn</span>
        </div>

        <div class="auth-links">
            <% if (userLogin == null) { %>
                <a href="dangky">Đăng ký</a>
                <a href="dangnhap">Đăng nhập</a>
            <% } else { %>
                <span>👋 Xin chào, <b><%= userLogin.getFullName() %></b></span>
                <a href="taikhoan">Tài khoản</a>
                <a href="dangxuat" style="color: red;">Đăng xuất</a>
            <% } %>
        </div>
    </div>
</div>

<!-- Main Header -->
<header>
    <div class="main-header">
        <div class="container">
            <div class="logo">Tec<span>Phone</span></div>

            <div class="search-bar">
                <input type="text" placeholder="Tìm kiếm sản phẩm...">
                <button>Tìm</button>
            </div>

            <div class="header-actions">

                <div class="cart-icon">
                    🛒 Giỏ hàng
                    <span class="cart-count"></span>
                </div>

                <% if (userLogin == null) { %>
                    <div class="user-icon" onclick="location.href='dangnhap'">
                        👤 Đăng nhập
                    </div>
                <% } else { %>
                    <div class="user-icon" onclick="location.href='taikhoan'" style="cursor: pointer;">
                        👤 Tài khoản
                    </div>
                <% } %>

            </div>
        </div>
    </div>

    <!-- Navigation -->
    <nav>
        <div class="container">
            <ul class="nav-menu">
                <li><a href="${pageContext.request.contextPath}/trangchu">Trang chủ</a></li>
                <li><a href="${pageContext.request.contextPath}/gioithieu">Giới thiệu</a></li>

                <li><a href="${pageContext.request.contextPath}/danhsachsanpham">Sản phẩm ▾</a></li>

                <li><a href="${pageContext.request.contextPath}/giohang">Giỏ hàng</a></li>
                <li><a href="${pageContext.request.contextPath}/thanhtoan">Thanh toán</a></li>
                <li><a href="${pageContext.request.contextPath}/vanchuyen">Vận chuyển</a></li>
                <li><a href="${pageContext.request.contextPath}/tintuc">Tin tức</a></li>
                <li><a href="${pageContext.request.contextPath}/lienhe">Liên hệ</a></li>
            </ul>
        </div>
    </nav>
</header>
