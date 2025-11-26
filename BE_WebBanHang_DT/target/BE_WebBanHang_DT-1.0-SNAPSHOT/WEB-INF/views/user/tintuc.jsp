<%-- 
    Document   : tintuc
    Created on : Nov 20, 2025, 3:53:32 PM
    Author     : truon
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tin Tức Công Nghệ - TecPhone</title>
    <link rel="stylesheet" href="<c:url value="/assets/user/style_trangTinTuc.css"/>" />
</head>
<body>


    <!-- News Section -->
    <section class="news-page">
        <div class="news-container">
            <div class="news-header">
                <h1>📰 Tin Tức Công Nghệ</h1>
                <p>Cập nhật những thông tin mới nhất về công nghệ, điện thoại và xu hướng di động</p>
            </div>

            <!-- Featured News -->
            <div class="featured-news">
                <div class="featured-card">
                    <div class="featured-image">
                        <img src="https://via.placeholder.com/600x400/3498db/ffffff?text=iPhone+15+Series" alt="iPhone 15 Series">
                    </div>
                    <div class="featured-content">
                        <span class="featured-category">MỚI NHẤT</span>
                        <h2 class="featured-title">iPhone 15 Series Chính Thức Ra Mắt: Những Tính Năng Đột Phá</h2>
                        <p class="featured-excerpt">Apple vừa chính thức trình làng dòng iPhone 15 với nhiều cải tiến đáng chú ý về camera, hiệu năng và thiết kế. Cùng khám phá những điểm nổi bật của thế hệ iPhone mới nhất.</p>
                        <div class="featured-meta">
                            <span>📅 15/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- News Grid -->
            <ul class="news-grid">
                <!-- News 1 -->
                <li class="news-item">
                    <div class="news-image">
                        <span class="news-category review">Đánh giá</span>
                        <img src="https://via.placeholder.com/400x250/e74c3c/ffffff?text=Samsung+Galaxy" alt="Samsung Galaxy">
                    </div>
                    <div class="news-content">
                        <h3 class="news-title">Đánh Giá Samsung Galaxy Z Fold5: Flagship Gập Hoàn Hảo?</h3>
                        <p class="news-excerpt">Sau một tuần trải nghiệm thực tế, cùng xem chiếc flagship màn hình gập mới nhất từ Samsung có gì đặc biệt...</p>
                        <div class="news-meta">
                            <span>📅 12/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </li>

                <!-- News 2 -->
                <li class="news-item">
                    <div class="news-image">
                        <span class="news-category tips">Mẹo hay</span>
                        <img src="https://via.placeholder.com/400x250/2ecc71/ffffff?text=Android+14" alt="Android 14">
                    </div>
                    <div class="news-content">
                        <h3 class="news-title">10 Tính Năng Ẩn Trên Android 14 Bạn Nên Biết</h3>
                        <p class="news-excerpt">Khám phá những tính năng thú vị nhưng ít được biết đến trong phiên bản Android mới nhất giúp trải nghiệm của bạn tốt hơn...</p>
                        <div class="news-meta">
                            <span>📅 10/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </li>

                <!-- News 3 -->
                <li class="news-item">
                    <div class="news-image">
                        <span class="news-category industry">Công nghệ</span>
                        <img src="https://via.placeholder.com/400x250/f39c12/ffffff?text=Xiaomi" alt="Xiaomi">
                    </div>
                    <div class="news-content">
                        <h3 class="news-title">Xiaomi Ra Mắt Chip Surge C2: Cạnh Tranh Với Apple Và Samsung</h3>
                        <p class="news-excerpt">Xiaomi tiếp tục tham gia cuộc đua sản xuất chip với sản phẩm mới nhất Surge C2, hứa hẹn mang lại hiệu năng ấn tượng...</p>
                        <div class="news-meta">
                            <span>📅 08/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </li>

                <!-- News 4 -->
                <li class="news-item">
                    <div class="news-image">
                        <span class="news-category industry">Công nghệ</span>
                        <img src="https://via.placeholder.com/400x250/9b59b6/ffffff?text=5G" alt="5G">
                    </div>
                    <div class="news-content">
                        <h3 class="news-title">5G Sẽ Thay Đổi Cách Chúng Ta Sử Dụng Điện Thoại Như Thế Nào?</h3>
                        <p class="news-excerpt">Với tốc độ kết nối vượt trội, công nghệ 5G đang mở ra những khả năng mới cho điện thoại thông minh...</p>
                        <div class="news-meta">
                            <span>📅 05/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </li>

                <!-- News 5 -->
                <li class="news-item">
                    <div class="news-image">
                        <span class="news-category tips">Mẹo hay</span>
                        <img src="https://via.placeholder.com/400x250/e67e22/ffffff?text=Pin+smartphone" alt="Pin smartphone">
                    </div>
                    <div class="news-content">
                        <h3 class="news-title">Cách Kéo Dài Tuổi Thọ Pin Smartphone Hiệu Quả</h3>
                        <p class="news-excerpt">Những thói quen sử dụng đơn giản có thể giúp kéo dài tuổi thọ pin điện thoại của bạn đáng kể...</p>
                        <div class="news-meta">
                            <span>📅 03/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </li>

                <!-- News 6 -->
                <li class="news-item">
                    <div class="news-image">
                        <span class="news-category review">Đánh giá</span>
                        <img src="https://via.placeholder.com/400x250/34495e/ffffff?text=Camera+phone" alt="Camera phone">
                    </div>
                    <div class="news-content">
                        <h3 class="news-title">So Sánh Camera: iPhone 14 Pro vs Samsung S23 Ultra</h3>
                        <p class="news-excerpt">Cuộc đối đầu camera giữa hai flagship hàng đầu hiện nay. Đâu mới là lựa chọn tốt nhất cho nhiếp ảnh?</p>
                        <div class="news-meta">
                            <span>📅 01/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </li>
            </ul>

            <!-- Newsletter -->
            <div class="newsletter-section">
                <h2 class="newsletter-title">Đăng Ký Nhận Tin</h2>
                <p class="newsletter-desc">Nhận thông báo về tin tức công nghệ mới nhất và các chương trình khuyến mãi đặc biệt từ TecPhone</p>
                <form class="newsletter-form">
                    <input type="email" class="newsletter-input" placeholder="Nhập email của bạn..." required>
                    <button type="submit" class="newsletter-button">Đăng Ký</button>
                </form>
            </div>

            <!-- Pagination -->
            <div class="news-pagination">
                <a href="#" class="news-page-link">&laquo;</a>
                <a href="#" class="news-page-link active">1</a>
                <a href="#" class="news-page-link">2</a>
                <a href="#" class="news-page-link">3</a>
                <a href="#" class="news-page-link">4</a>
                <a href="#" class="news-page-link">&raquo;</a>
            </div>
        </div>
    </section>


    <script>
        document.addEventListener('DOMContentLoaded', function() {
            console.log('News page loaded');
            
            // Newsletter form submission
            const newsletterForm = document.querySelector('.newsletter-form');
            
            newsletterForm.addEventListener('submit', function(e) {
                e.preventDefault();
                const emailInput = this.querySelector('.newsletter-input');
                const email = emailInput.value.trim();
                
                if (email) {
                    // Simulate subscription
                    alert('Cảm ơn bạn đã đăng ký nhận tin! Chúng tôi sẽ gửi thông tin mới nhất đến ' + email);
                    emailInput.value = '';
                }
            });
            
            // Add click effect to news items
            const newsItems = document.querySelectorAll('.news-item');
            
            newsItems.forEach(item => {
                item.addEventListener('click', function() {
                    const link = this.querySelector('.read-more');
                    if (link) {
                        alert('Đang chuyển đến bài viết: ' + this.querySelector('.news-title').textContent);
                        // window.location.href = link.getAttribute('href');
                    }
                });
            });
        });
    </script>
</body>
</html>