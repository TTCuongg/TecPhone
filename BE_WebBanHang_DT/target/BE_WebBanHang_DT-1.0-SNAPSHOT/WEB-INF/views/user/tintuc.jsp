<%-- 
    Document   : tintuc
    Created on : Nov 20, 2025, 3:01:35 AM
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
    <style>
        /* Reset CSS */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f8f9fa;
            color: #333;
            line-height: 1.6;
        }
        
        /* Header Styles */
        header {
            background-color: #fff;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .top-bar {
            background-color: #2c3e50;
            color: #fff;
            padding: 8px 0;
            font-size: 14px;
        }
        
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .top-bar .container {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .contact-info span {
            margin-right: 15px;
        }
        
        .auth-links a {
            color: #fff;
            text-decoration: none;
            margin-left: 15px;
        }
        
        .main-header {
            padding: 15px 0;
        }
        
        .main-header .container {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo {
            font-size: 28px;
            font-weight: bold;
            color: #3498db;
        }
        
        .logo span {
            color: #e74c3c;
        }
        
        /* News Section */
        .news-section {
            padding: 50px 0;
        }
        
        .news-header {
            text-align: center;
            margin-bottom: 50px;
        }
        
        .news-header h1 {
            font-size: 36px;
            color: #2c3e50;
            margin-bottom: 15px;
        }
        
        .news-header p {
            font-size: 18px;
            color: #7f8c8d;
            max-width: 600px;
            margin: 0 auto;
        }
        
        .news-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 30px;
            margin-bottom: 50px;
        }
        
        .news-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .news-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }
        
        .news-image {
            height: 200px;
            background-color: #e0e0e0;
            overflow: hidden;
        }
        
        .news-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s;
        }
        
        .news-card:hover .news-image img {
            transform: scale(1.05);
        }
        
        .news-content {
            padding: 25px;
        }
        
        .news-category {
            display: inline-block;
            background: #3498db;
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            margin-bottom: 15px;
        }
        
        .news-category.review {
            background: #e74c3c;
        }
        
        .news-category.tips {
            background: #2ecc71;
        }
        
        .news-category.industry {
            background: #f39c12;
        }
        
        .news-title {
            font-size: 20px;
            margin-bottom: 15px;
            color: #2c3e50;
            line-height: 1.4;
        }
        
        .news-excerpt {
            color: #7f8c8d;
            margin-bottom: 20px;
            font-size: 15px;
        }
        
        .news-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 14px;
            color: #95a5a6;
            border-top: 1px solid #ecf0f1;
            padding-top: 15px;
        }
        
        .read-more {
            color: #3498db;
            text-decoration: none;
            font-weight: bold;
            font-size: 14px;
        }
        
        .read-more:hover {
            text-decoration: underline;
        }
        
        /* Featured News */
        .featured-news {
            margin-bottom: 50px;
        }
        
        .featured-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            display: flex;
        }
        
        .featured-image {
            flex: 1;
            min-height: 300px;
            background-color: #e0e0e0;
        }
        
        .featured-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .featured-content {
            flex: 1;
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        
        .featured-category {
            display: inline-block;
            background: #e74c3c;
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            margin-bottom: 15px;
        }
        
        .featured-title {
            font-size: 28px;
            margin-bottom: 20px;
            color: #2c3e50;
            line-height: 1.3;
        }
        
        .featured-excerpt {
            color: #7f8c8d;
            margin-bottom: 25px;
            font-size: 16px;
            line-height: 1.6;
        }
        
        /* Newsletter */
        .newsletter {
            background: linear-gradient(135deg, #3498db, #2c3e50);
            color: white;
            padding: 50px 0;
            text-align: center;
            border-radius: 10px;
            margin-bottom: 50px;
        }
        
        .newsletter h2 {
            font-size: 28px;
            margin-bottom: 15px;
        }
        
        .newsletter p {
            margin-bottom: 25px;
            font-size: 16px;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }
        
        .newsletter-form {
            display: flex;
            max-width: 500px;
            margin: 0 auto;
        }
        
        .newsletter-input {
            flex: 1;
            padding: 12px 15px;
            border: none;
            border-radius: 30px 0 0 30px;
            font-size: 16px;
            outline: none;
        }
        
        .newsletter-button {
            background: #e74c3c;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 0 30px 30px 0;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
        }
        
        .newsletter-button:hover {
            background: #c0392b;
        }
        
        /* Footer */
        footer {
            background: #2c3e50;
            color: white;
            padding: 30px 0;
            text-align: center;
        }
        
        .copyright {
            font-size: 14px;
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .featured-card {
                flex-direction: column;
            }
            
            .featured-image {
                min-height: 200px;
            }
            
            .featured-content {
                padding: 25px;
            }
            
            .featured-title {
                font-size: 24px;
            }
            
            .newsletter-form {
                flex-direction: column;
            }
            
            .newsletter-input {
                border-radius: 30px;
                margin-bottom: 10px;
            }
            
            .newsletter-button {
                border-radius: 30px;
            }
            
            .news-header h1 {
                font-size: 28px;
            }
        }
        
        @media (max-width: 480px) {
            .news-grid {
                grid-template-columns: 1fr;
            }
            
            .news-header h1 {
                font-size: 24px;
            }
            
            .news-header p {
                font-size: 16px;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header>
        <div class="top-bar">
            <div class="container">
                <div class="contact-info">
                    <span>📞 Hotline: 1900 1234</span>
                    <span>✉️ Email: support@tecphone.vn</span>
                </div>
                <div class="auth-links">
                    <a href="dangky.jsp">Đăng ký</a>
                    <a href="dangnhap.jsp">Đăng nhập</a>
                </div>
            </div>
        </div>

        <div class="main-header">
            <div class="container">
                <div class="logo">Tec<span>Phone</span></div>
            </div>
        </div>
    </header>

    <!-- News Section -->
    <section class="news-section">
        <div class="container">
            <div class="news-header">
                <h1>Tin Tức Công Nghệ</h1>
                <p>Cập nhật những thông tin mới nhất về công nghệ, điện thoại và xu hướng di động</p>
            </div>

            <!-- Featured News -->
            <div class="featured-news">
                <div class="featured-card">
                    <div class="featured-image">
                        <img src="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="iPhone 15">
                    </div>
                    <div class="featured-content">
                        <span class="featured-category">MỚI NHẤT</span>
                        <h2 class="featured-title">iPhone 15 Series Chính Thức Ra Mắt: Những Tính Năng Đột Phá</h2>
                        <p class="featured-excerpt">Apple vừa chính thức trình làng dòng iPhone 15 với nhiều cải tiến đáng chú ý về camera, hiệu năng và thiết kế. Cùng khám phá những điểm nổi bật của thế hệ iPhone mới nhất.</p>
                        <div class="news-meta">
                            <span>📅 15/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- News Grid -->
            <div class="news-grid">
                <!-- News 1 -->
                <div class="news-card">
                    <div class="news-image">
                        <img src="https://images.unsplash.com/photo-1605236453806-6ff36851218e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Samsung Galaxy">
                    </div>
                    <div class="news-content">
                        <span class="news-category">ĐÁNH GIÁ</span>
                        <h3 class="news-title">Đánh Giá Samsung Galaxy Z Fold5: Flagship Gập Hoàn Hảo?</h3>
                        <p class="news-excerpt">Sau một tuần trải nghiệm thực tế, cùng xem chiếc flagship màn hình gập mới nhất từ Samsung có gì đặc biệt...</p>
                        <div class="news-meta">
                            <span>📅 12/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </div>

                <!-- News 2 -->
                <div class="news-card">
                    <div class="news-image">
                        <img src="https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Android 14">
                    </div>
                    <div class="news-content">
                        <span class="news-category tips">MẸO HAY</span>
                        <h3 class="news-title">10 Tính Năng Ẩn Trên Android 14 Bạn Nên Biết</h3>
                        <p class="news-excerpt">Khám phá những tính năng thú vị nhưng ít được biết đến trong phiên bản Android mới nhất giúp trải nghiệm của bạn tốt hơn...</p>
                        <div class="news-meta">
                            <span>📅 10/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </div>

                <!-- News 3 -->
                <div class="news-card">
                    <div class="news-image">
                        <img src="https://images.unsplash.com/photo-1592750475338-74b7b21085ab?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Xiaomi">
                    </div>
                    <div class="news-content">
                        <span class="news-category industry">CÔNG NGHỆ</span>
                        <h3 class="news-title">Xiaomi Ra Mắt Chip Surge C2: Cạnh Tranh Với Apple Và Samsung</h3>
                        <p class="news-excerpt">Xiaomi tiếp tục tham gia cuộc đua sản xuất chip với sản phẩm mới nhất Surge C2, hứa hẹn mang lại hiệu năng ấn tượng...</p>
                        <div class="news-meta">
                            <span>📅 08/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </div>

                <!-- News 4 -->
                <div class="news-card">
                    <div class="news-image">
                        <img src="https://images.unsplash.com/photo-1565849904461-04a58ad377e0?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="5G">
                    </div>
                    <div class="news-content">
                        <span class="news-category industry">CÔNG NGHỆ</span>
                        <h3 class="news-title">5G Sẽ Thay Đổi Cách Chúng Ta Sử Dụng Điện Thoại Như Thế Nào?</h3>
                        <p class="news-excerpt">Với tốc độ kết nối vượt trội, công nghệ 5G đang mở ra những khả năng mới cho điện thoại thông minh...</p>
                        <div class="news-meta">
                            <span>📅 05/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </div>

                <!-- News 5 -->
                <div class="news-card">
                    <div class="news-image">
                        <img src="https://images.unsplash.com/photo-1556656793-08538906a9f8?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Pin smartphone">
                    </div>
                    <div class="news-content">
                        <span class="news-category tips">MẸO HAY</span>
                        <h3 class="news-title">Cách Kéo Dài Tuổi Thọ Pin Smartphone Hiệu Quả</h3>
                        <p class="news-excerpt">Những thói quen sử dụng đơn giản có thể giúp kéo dài tuổi thọ pin điện thoại của bạn đáng kể...</p>
                        <div class="news-meta">
                            <span>📅 03/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </div>

                <!-- News 6 -->
                <div class="news-card">
                    <div class="news-image">
                        <img src="https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80" alt="Camera phone">
                    </div>
                    <div class="news-content">
                        <span class="news-category review">ĐÁNH GIÁ</span>
                        <h3 class="news-title">So Sánh Camera: iPhone 14 Pro vs Samsung S23 Ultra</h3>
                        <p class="news-excerpt">Cuộc đối đầu camera giữa hai flagship hàng đầu hiện nay. Đâu mới là lựa chọn tốt nhất cho nhiếp ảnh?</p>
                        <div class="news-meta">
                            <span>📅 01/10/2023</span>
                            <a href="#" class="read-more">Đọc tiếp →</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Newsletter -->
            <div class="newsletter">
                <h2>Đăng Ký Nhận Tin</h2>
                <p>Nhận thông báo về tin tức công nghệ mới nhất và các chương trình khuyến mãi đặc biệt từ TecPhone</p>
                <form class="newsletter-form">
                    <input type="email" class="newsletter-input" placeholder="Nhập email của bạn..." required>
                    <button type="submit" class="newsletter-button">Đăng Ký</button>
                </form>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="copyright">
                &copy; 2023 TecPhone. Tất cả các quyền được bảo lưu.
            </div>
        </div>
    </footer>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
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
            
            // Add click effect to news cards
            const newsCards = document.querySelectorAll('.news-card');
            
            newsCards.forEach(card => {
                card.addEventListener('click', function() {
                    const link = this.querySelector('.read-more');
                    if (link) {
                        window.location.href = link.getAttribute('href');
                    }
                });
            });
        });
    </script>
</body>
</html>
