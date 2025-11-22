<%-- 
    Document   : product
    Created on : Nov 13, 2025, 3:27:16 PM
    Author     : truon
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giới Thiệu - TecPhone | Dự Án Java Spring Boot</title>
    <link rel="stylesheet" href="<c:url value="/assets/user/style_trangGioiThieu.css"/>" />

</head>
<body>
    <!-- Introduction Hero Section -->
    <section class="intro-hero">
        <div class="container">
            <h1>Giới Thiệu Dự Án TecPhone</h1>
            <p>Website bán hàng điện thoại được phát triển bằng Java Spring Boot</p>
        </div>
    </section>

    <!-- Project Info Section -->
    <section class="project-info">
        <div class="container">
            <h2>Thông Tin Dự Án</h2>
            
            <div class="developer-card">
                <h3>Trương Trí Cương</h3>
                <div class="student-id">Mã số sinh viên: 221A010873</div>
                <p>Dự án được phát triển bằng Java Spring Boot cho Back-end</p>
                
                <div class="tech-stack">
                    <div class="tech-item">Java Spring Boot</div>
                    <div class="tech-item">Spring MVC</div>
                    <div class="tech-item">Spring Data JPA</div>
                    <div class="tech-item">Spring Security</div>
                    <div class="tech-item">MySQL</div>
                    <div class="tech-item">HTML/CSS/JS</div>
                    <div class="tech-item">JSP</div>
                </div>
            </div>
            
            <p>Đây là dự án web bán hàng điện thoại di động với đầy đủ các tính năng của một hệ thống thương mại điện tử hiện đại, được phát triển bằng công nghệ Java Spring Boot.</p>
        </div>
    </section>

    <!-- Features Section -->
    <!-- <section class="features-section">
        <div class="container">
            <h2 class="section-title">Tính Năng Hệ Thống</h2>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">🛒</div>
                    <h3>Quản Lý Sản Phẩm</h3>
                    <p>Hệ thống quản lý danh mục sản phẩm, thêm, sửa, xóa sản phẩm với giao diện admin chuyên nghiệp.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">👥</div>
                    <h3>Quản Lý Người Dùng</h3>
                    <p>Phân quyền người dùng, đăng ký, đăng nhập với xác thực bằng Spring Security.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">💰</div>
                    <h3>Giỏ Hàng & Thanh Toán</h3>
                    <p>Tích hợp giỏ hàng, tính tổng tiền và xử lý thanh toán an toàn.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">📊</div>
                    <h3>Thống Kê & Báo Cáo</h3>
                    <p>Hệ thống báo cáo doanh thu, sản phẩm bán chạy với biểu đồ trực quan.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🔍</div>
                    <h3>Tìm Kiếm & Lọc</h3>
                    <p>Tìm kiếm sản phẩm thông minh và bộ lọc theo nhiều tiêu chí khác nhau.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">📱</div>
                    <h3>Responsive Design</h3>
                    <p>Thiết kế đáp ứng trên mọi thiết bị từ desktop đến mobile.</p>
                </div>
            </div>
        </div>
    </section> -->

    <!-- Architecture Section -->
    <!-- <section class="architecture-section">
        <div class="container">
            <h2 class="section-title">Kiến Trúc Hệ Thống</h2>
            <div class="arch-diagram">
                <div class="arch-layer">
                    <div class="layer-title">Presentation Layer (Front-end)</div>
                    <div class="layer-components">
                        <div class="component">JSP</div>
                        <div class="component">HTML5</div>
                        <div class="component">CSS3</div>
                        <div class="component">JavaScript</div>
                        <div class="component">Bootstrap</div>
                    </div>
                </div>
                
                <div class="arch-layer">
                    <div class="layer-title">Business Layer (Back-end)</div>
                    <div class="layer-components">
                        <div class="component">Spring Boot</div>
                        <div class="component">Spring MVC</div>
                        <div class="component">Spring Security</div>
                        <div class="component">Spring Data JPA</div>
                        <div class="component">REST Controller</div>
                    </div>
                </div>
                
                <div class="arch-layer">
                    <div class="layer-title">Data Access Layer</div>
                    <div class="layer-components">
                        <div class="component">JPA/Hibernate</div>
                        <div class="component">MySQL Database</div>
                        <div class="component">Repository Pattern</div>
                    </div>
                </div>
            </div>
        </div>
    </section> -->

    <!-- Project Goals Section -->
    <!-- <section class="goals-section">
        <div class="container">
            <h2 class="section-title">Mục Tiêu Dự Án</h2>
            <div class="goals-grid">
                <div class="goal-card">
                    <div class="goal-number">1</div>
                    <h3>Học Tập & Ứng Dụng</h3>
                    <p>Áp dụng kiến thức Java Spring Boot vào thực tế, xây dựng hệ thống web hoàn chỉnh.</p>
                </div>
                <div class="goal-card">
                    <div class="goal-number">2</div>
                    <h3>Phát Triển Kỹ Năng</h3>
                    <p>Nâng cao kỹ năng lập trình, thiết kế cơ sở dữ liệu và phát triển full-stack.</p>
                </div>
                <div class="goal-card">
                    <div class="goal-number">3</div>
                    <h3>Tích Hợp Công Nghệ</h3>
                    <p>Kết hợp nhiều module của Spring Framework để tạo ứng dụng mạnh mẽ.</p>
                </div>
                <div class="goal-card">
                    <div class="goal-number">4</div>
                    <h3>Chuẩn Hóa Code</h3>
                    <p>Tuân thủ các nguyên tắc thiết kế, coding convention và bảo mật trong Spring.</p>
                </div>
            </div>
        </div>
    </section> -->

    <!-- CTA Section -->
    <!-- <section class="cta-section">
        <div class="container">
            <h2>Khám Phá Dự Án TecPhone</h2>
            <p>Trải nghiệm website bán hàng điện thoại được phát triển bằng Java Spring Boot với đầy đủ tính năng thương mại điện tử.</p>
            <a href="trangchu.jsp" class="btn">Trang Chủ</a>
            <a href="danhsachsanpham.jsp" class="btn btn-outline">Xem Sản Phẩm</a>
        </div>
    </section> -->

    <!-- <script>
        // Simple animation on scroll
        document.addEventListener('DOMContentLoaded', function() {
            const featureCards = document.querySelectorAll('.feature-card');
            const goalCards = document.querySelectorAll('.goal-card');
            const components = document.querySelectorAll('.component');
            
            // Simple fade-in animation on scroll
            const observerOptions = {
                threshold: 0.1,
                rootMargin: '0px 0px -50px 0px'
            };
            
            const observer = new IntersectionObserver(function(entries) {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = 1;
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, observerOptions);
            
            // Apply initial styles and observe elements
            const animatedElements = [...featureCards, ...goalCards, ...components];
            animatedElements.forEach(el => {
                el.style.opacity = 0;
                el.style.transform = 'translateY(20px)';
                el.style.transition = 'opacity 0.5s, transform 0.5s';
                observer.observe(el);
            });
        });
    </script> -->
</body>
</html>
