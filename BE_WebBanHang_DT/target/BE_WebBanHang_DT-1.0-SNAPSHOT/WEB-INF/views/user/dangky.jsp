<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng ký - TecPhone</title>

    <!-- CSS -->
    <link rel="stylesheet" href="<c:url value='/assets/user/style_trangDangKy.css'/>">
</head>

<body>

<section class="registration-section">
    <div class="registration-container">

        <!-- Header -->
        <div class="registration-header">
            <h1>Tạo Tài Khoản Mới</h1>
            <p>Tham gia TecPhone để mua sắm tiện lợi hơn</p>
        </div>

        <!-- Form đăng ký -->
        <form class="registration-form" action="<c:url value='/dangky'/>" method="post">

            <!-- Hiển thị lỗi từ backend -->
            <c:if test="${not empty error}">
                <div style="color:red; margin-bottom: 15px;">
                    ${error}
                </div>
            </c:if>

            <!-- Tên đăng nhập -->
            <div class="form-group">
                <label for="username">Tên đăng nhập *</label>
                <input type="text" id="username" name="username"
                       class="form-control"
                       placeholder="Nhập tên đăng nhập" required>
            </div>

            <!-- Mật khẩu -->
            <div class="form-group">
                <label for="password">Mật khẩu *</label>
                <input type="password" id="password" name="password"
                       class="form-control"
                       placeholder="Nhập mật khẩu" required>
            </div>

            <!-- Xác nhận mật khẩu -->
            <div class="form-group">
                <label for="confirmPassword">Xác nhận mật khẩu *</label>
                <input type="password" id="confirmPassword" name="confirmPassword"
                       class="form-control"
                       placeholder="Nhập lại mật khẩu" required>

                <span id="confirmError" class="error-message">
                    Mật khẩu không khớp
                </span>
            </div>

            <!-- Email -->
            <div class="form-group">
                <label for="email">Email *</label>
                <input type="email" id="email" name="email"
                       class="form-control"
                       placeholder="Nhập email" required>
            </div>

            <!-- Họ -->
            <div class="form-group">
                <label for="lastName">Họ *</label>
                <input type="text" id="lastName" name="lastName"
                       class="form-control"
                       placeholder="Nhập họ" required>
            </div>

            <!-- Tên -->
            <div class="form-group">
                <label for="firstName">Tên *</label>
                <input type="text" id="firstName" name="firstName"
                       class="form-control"
                       placeholder="Nhập tên" required>
            </div>

            <!-- Số điện thoại -->
            <div class="form-group">
                <label for="phone">Số điện thoại *</label>
                <input type="tel" id="phone" name="phone"
                       class="form-control"
                       placeholder="Nhập số điện thoại" required>
            </div>

            <!-- Địa chỉ -->
            <div class="form-group">
                <label for="address">Địa chỉ *</label>
                <textarea id="address" name="address"
                          class="form-control"
                          placeholder="Nhập địa chỉ đầy đủ"
                          rows="3" required></textarea>
            </div>

            <!-- Điều khoản -->
            <div class="checkbox-group">
                <input type="checkbox" id="agreeTerms" required>
                <label for="agreeTerms">
                    Tôi đồng ý với <a href="#">Điều khoản dịch vụ</a> và 
                    <a href="#">Chính sách bảo mật</a>
                </label>
            </div>

            <!-- Nút -->
            <button type="submit" class="btn-register">Đăng ký</button>

            <!-- Liên kết login -->
            <div class="login-link">
                Đã có tài khoản? 
                <a href="<c:url value='/dangnhap'/>">Đăng nhập ngay</a>
            </div>
        </form>

    </div>
</section>

<!-- JS kiểm tra mật khẩu khớp -->
<script>
    const password = document.getElementById("password");
    const confirmPass = document.getElementById("confirmPassword");
    const errorText = document.getElementById("confirmError");

    confirmPass.addEventListener("input", function () {
        if (password.value !== confirmPass.value) {
            confirmPass.classList.add("error");
            errorText.style.display = "block";
        } else {
            confirmPass.classList.remove("error");
            errorText.style.display = "none";
        }
    });
</script>

</body>
</html>
