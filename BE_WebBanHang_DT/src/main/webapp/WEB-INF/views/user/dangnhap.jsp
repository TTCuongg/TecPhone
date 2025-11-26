<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng Nhập - TecPhone</title>
    <link rel="stylesheet" href="<c:url value='/assets/user/style_trangDangNhap.css'/>" />
</head>
<body>

<section class="login-page">
    <div class="login-container">
        <div class="login-card">
            <div class="login-header">
                <div class="login-logo">Tec<span>Phone</span></div>
                <h1 class="login-title">Đăng Nhập</h1>
                <p class="login-subtitle">Chào mừng trở lại!</p>
            </div>

            <!-- FORM LOGIN -->
            <form id="loginForm" class="login-form" action="<c:url value='/dangnhap'/>" method="post">

                <c:if test="${not empty error}">
                    <p style="color:red; text-align:center; font-weight:bold;">${error}</p>
                </c:if>

                <div class="form-group">
                    <label class="form-label">Tên đăng nhập hoặc Email</label>
                    <input type="text" id="username" name="username" class="form-input" required>
                </div>

                <div class="form-group">
                    <label class="form-label">Mật khẩu</label>
                    <input type="password" id="password" name="password" class="form-input" required>
                </div>

                <button type="submit" class="btn-login">🚀 Đăng Nhập</button>

                <div class="register-link">
                    Chưa có tài khoản? <a href="<c:url value='/dangky'/>">Đăng ký ngay</a>
                </div>
            </form>

        </div>
    </div>
</section>

</body>
</html>
