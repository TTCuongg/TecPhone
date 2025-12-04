<%-- 
    Document   : lienhe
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
    <title>Liên Hệ - TecPhone</title>
    <link rel="stylesheet" href="<c:url value='/assets/user/style_TrangLienHe.css' />">
</head>
<body>

    <!-- Contact Section -->
    <section class="contact-page">
        <div class="contact-container">
            <div class="contact-header">
                <h1>📞 Liên Hệ Với TecPhone</h1>
                <p>Chúng tôi luôn sẵn sàng lắng nghe và hỗ trợ bạn 24/7</p>
            </div>

            <!-- Contact Content -->
            <div class="contact-content">
                <!-- Contact Info -->
                <div class="contact-info">
                    <div class="contact-card">
                        <h2 class="contact-title">Thông Tin Liên Hệ</h2>
                        
                        <div class="contact-items">
                            <!-- Phone -->
                            <div class="contact-item">
                                <div class="contact-icon">📞</div>
                                <div class="contact-details">
                                    <h3>Hotline Hỗ Trợ</h3>
                                    <p>1900 1234 (Miễn phí)</p>
                                    <p>+84 28 1234 5678 (Hỗ trợ quốc tế)</p>
                                    <p>Thời gian: 8:00 - 22:00 hàng ngày</p>
                                </div>
                            </div>

                            <!-- Email -->
                            <div class="contact-item">
                                <div class="contact-icon">✉️</div>
                                <div class="contact-details">
                                    <h3>Email Liên Hệ</h3>
                                    <p>support@tecphone.vn (Hỗ trợ khách hàng)</p>
                                    <p>sales@tecphone.vn (Hợp tác kinh doanh)</p>
                                    <p>info@tecphone.vn (Thông tin chung)</p>
                                </div>
                            </div>

                            <!-- Address -->
                            <div class="contact-item">
                                <div class="contact-icon">🏢</div>
                                <div class="contact-details">
                                    <h3>Địa Chỉ Làm Việc</h3>
                                    <p><strong>Trụ sở chính:</strong> 123 Nguyễn Văn Linh, Quận 7, TP.HCM</p>
                                    <p><strong>Chi nhánh Hà Nội:</strong> 456 Trần Duy Hưng, Quận Cầu Giấy, Hà Nội</p>
                                    <p><strong>Chi nhánh Đà Nẵng:</strong> 789 Nguyễn Văn Linh, Quận Hải Châu, Đà Nẵng</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Contact Form -->
                <div class="contact-form">
                    <div class="form-card">
                        <h2 class="form-title">Gửi Tin Nhắn Cho Chúng Tôi</h2>
                        
                        <form id="contactForm">
                            <div class="form-group">
                                <label for="name" class="form-label">👤 Họ và tên *</label>
                                <input type="text" id="name" class="form-control" placeholder="Nhập họ và tên của bạn" required>
                            </div>

                            <div class="form-group">
                                <label for="email" class="form-label">📧 Email *</label>
                                <input type="email" id="email" class="form-control" placeholder="Nhập địa chỉ email" required>
                            </div>

                            <div class="form-group">
                                <label for="phone" class="form-label">📞 Số điện thoại</label>
                                <input type="tel" id="phone" class="form-control" placeholder="Nhập số điện thoại">
                            </div>

                            <div class="form-group">
                                <label for="subject" class="form-label">📝 Chủ đề *</label>
                                <select id="subject" class="form-control" required>
                                    <option value="">Chọn chủ đề liên hệ</option>
                                    <option value="support">Hỗ trợ sản phẩm</option>
                                    <option value="warranty">Bảo hành & Sửa chữa</option>
                                    <option value="order">Đơn hàng & Giao nhận</option>
                                    <option value="cooperation">Hợp tác kinh doanh</option>
                                    <option value="other">Vấn đề khác</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <label for="message" class="form-label">💬 Nội dung *</label>
                                <textarea id="message" class="form-control" placeholder="Nhập nội dung tin nhắn của bạn..." required></textarea>
                            </div>

                            <button type="submit" class="btn-submit">
                                <span>🚀 Gửi Tin Nhắn</span>
                            </button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Map Section -->
            <div class="map-section">
                <div class="map-card">
                    <h2 class="map-title">Địa Chỉ Trên Bản Đồ</h2>
                    <div class="map-container">
                        <div class="map-placeholder">
                            <div>📍</div>
                            <h3>Trụ sở chính TecPhone</h3>
                            <p>123 Nguyễn Văn Linh, Quận 7, TP.HCM</p>
                            <p>📍 <a href="https://maps.google.com/?q=123+Nguyễn+Văn+Linh,+Quận+7,+TP.HCM" target="_blank">Xem trên Google Maps</a></p>
                        </div>
                    </div>
                </div>

                <!-- Business Hours -->
                <div class="business-hours">
                    <h3 class="hours-title">Giờ Làm Việc</h3>
                    <ul class="hours-list">
                        <li>
                            <span class="hours-day">Thứ 2 - Thứ 6</span>
                            <span class="hours-time">8:00 - 22:00</span>
                        </li>
                        <li>
                            <span class="hours-day">Thứ 7</span>
                            <span class="hours-time">8:00 - 21:00</span>
                        </li>
                        <li>
                            <span class="hours-day">Chủ Nhật</span>
                            <span class="hours-time">8:00 - 18:00</span>
                        </li>
                        <li>
                            <span class="hours-day">Ngày lễ, Tết</span>
                            <span class="hours-time">9:00 - 17:00</span>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </section>


    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const contactForm = document.getElementById('contactForm');
            const submitBtn = contactForm.querySelector('.btn-submit');
            
            // Form submission
            contactForm.addEventListener('submit', function(e) {
                e.preventDefault();
                
                // Validate form
                const name = document.getElementById('name').value.trim();
                const email = document.getElementById('email').value.trim();
                const subject = document.getElementById('subject').value;
                const message = document.getElementById('message').value.trim();
                
                if (!name || !email || !subject || !message) {
                    showNotification('Vui lòng điền đầy đủ thông tin bắt buộc!', 'error');
                    return;
                }
                
                if (!validateEmail(email)) {
                    showNotification('Email không hợp lệ!', 'error');
                    return;
                }
                
                // Show loading
                const originalText = submitBtn.innerHTML;
                submitBtn.innerHTML = '<div class="loading"></div> Đang gửi...';
                submitBtn.disabled = true;
                
                // Simulate API call
                setTimeout(() => {
                    // Success
                    showNotification('Tin nhắn của bạn đã được gửi thành công! Chúng tôi sẽ phản hồi trong thời gian sớm nhất.', 'success');
                    
                    // Reset form
                    contactForm.reset();
                    
                    // Restore button
                    submitBtn.innerHTML = originalText;
                    submitBtn.disabled = false;
                }, 2000);
            });
            
            // Email validation
            function validateEmail(email) {
                const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                return re.test(email);
            }
            
            // Notification function
            function showNotification(message, type = 'info') {
                // Remove existing notifications
                const existingNotifications = document.querySelectorAll('.message');
                existingNotifications.forEach(notification => {
                    notification.remove();
                });
                
                const notification = document.createElement('div');
                notification.className = `message ${type}-message`;
                notification.textContent = message;
                
                // Insert after header
                const contactContent = document.querySelector('.contact-content');
                contactContent.parentNode.insertBefore(notification, contactContent);
                
                // Auto remove after 5 seconds
                setTimeout(() => {
                    if (notification.parentNode) {
                        notification.remove();
                    }
                }, 5000);
            }
            
            // Phone number formatting
            const phoneInput = document.getElementById('phone');
            phoneInput.addEventListener('input', function() {
                let value = this.value.replace(/\D/g, '');
                if (value.length > 0) {
                    if (value.length <= 3) {
                        value = value;
                    } else if (value.length <= 6) {
                        value = value.slice(0, 3) + ' ' + value.slice(3);
                    } else if (value.length <= 10) {
                        value = value.slice(0, 3) + ' ' + value.slice(3, 6) + ' ' + value.slice(6);
                    } else {
                        value = value.slice(0, 3) + ' ' + value.slice(3, 6) + ' ' + value.slice(6, 10);
                    }
                }
                this.value = value;
            });
            
            // Quick contact actions
            const contactItems = document.querySelectorAll('.contact-item');
            contactItems.forEach(item => {
                item.addEventListener('click', function() {
                    const h3 = this.querySelector('h3');
                    if (h3.textContent.includes('Hotline')) {
                        showNotification('📞 Gọi ngay: 1900 1234', 'info');
                    } else if (h3.textContent.includes('Email')) {
                        showNotification('✉️ Email: support@tecphone.vn', 'info');
                    } else if (h3.textContent.includes('Địa Chỉ')) {
                        showNotification('🏢 Địa chỉ: 123 Nguyễn Văn Linh, Quận 7, TP.HCM', 'info');
                    }
                });
            });
        });
    </script>
</body>
</html>