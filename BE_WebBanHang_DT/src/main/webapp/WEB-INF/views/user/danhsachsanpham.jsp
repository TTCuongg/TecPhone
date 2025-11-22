<%-- 
    Document   : sanpham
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
    <title>Danh Sách Sản Phẩm - TecPhone</title>
    <link rel="stylesheet" href="<c:url value='/assets/user/style_trangDanhSachSanPham.css'/>">
</head>
<body>

    <!-- Products Section -->
    <section class="products-section">
        <div class="container">

            
       
            <!-- Product Grid -->
            <div class="product-grid">
                <!-- Product 1 -->
                <div class="product-card" data-brand="iphone" data-price="28990000">
                    <div class="product-img">
                        <span class="product-badge new">Mới</span>
                        <img src="https://via.placeholder.com/250x250/3498db/ffffff?text=iPhone+14+Pro" alt="iPhone 14 Pro Max">
                    </div>
                    <div class="product-info">
                        <div class="product-brand">Apple iPhone</div>
                        <div class="product-name">iPhone 14 Pro Max 128GB</div>
                        <ul class="product-specs">
                            <li>Màn hình: 6.7" Super Retina XDR</li>
                            <li>Chip: A16 Bionic mạnh mẽ</li>
                            <li>Camera: 48MP + 12MP + 12MP</li>
                            <li>Pin: 4323 mAh - Sạc nhanh 20W</li>
                            <li>Màu sắc: Tím, Vàng, Bạc, Đen</li>
                        </ul>
                        <div class="product-price">28.990.000₫</div>
                        <div class="product-actions">
                            <button class="btn-add-to-cart">Thêm giỏ hàng</button>
                            <button class="btn-details">Xem ngay</button>
                        </div>
                    </div>
                </div>
                
                <!-- Product 2 -->
                <div class="product-card" data-brand="samsung" data-price="24990000">
                    <div class="product-img">
                        <span class="product-badge hot">Bán chạy</span>
                        <img src="https://via.placeholder.com/250x250/e74c3c/ffffff?text=S23+Ultra" alt="Samsung Galaxy S23 Ultra">
                    </div>
                    <div class="product-info">
                        <div class="product-brand">Samsung Galaxy</div>
                        <div class="product-name">Samsung Galaxy S23 Ultra 5G</div>
                        <ul class="product-specs">
                            <li>Màn hình: 6.8" Dynamic AMOLED 2X</li>
                            <li>Chip: Snapdragon 8 Gen 2 for Galaxy</li>
                            <li>Camera: 200MP + 10MP + 10MP + 12MP</li>
                            <li>Pin: 5000 mAh - Sạc 45W</li>
                            <li>Bút S-Pen tích hợp</li>
                        </ul>
                        <div class="product-price">24.990.000₫</div>
                        <div class="product-actions">
                            <button class="btn-add-to-cart">Thêm giỏ hàng</button>
                            <button class="btn-details">Xem ngay</button>
                        </div>
                    </div>
                </div>
                
                <!-- Product 3 -->
                <div class="product-card" data-brand="xiaomi" data-price="18990000">
                    <div class="product-img">
                        <span class="product-badge sale">Giảm giá</span>
                        <img src="https://via.placeholder.com/250x250/2ecc71/ffffff?text=Xiaomi+13+Pro" alt="Xiaomi 13 Pro">
                    </div>
                    <div class="product-info">
                        <div class="product-brand">Xiaomi</div>
                        <div class="product-name">Xiaomi 13 Pro 5G</div>
                        <ul class="product-specs">
                            <li>Màn hình: 6.73" LTPO AMOLED 120Hz</li>
                            <li>Chip: Snapdragon 8 Gen 2</li>
                            <li>Camera: 50MP Leica + 50MP + 50MP</li>
                            <li>Pin: 4820 mAh - Sạc 120W</li>
                            <li>Hỗ trợ sạc không dây</li>
                        </ul>
                        <div class="product-price">18.990.000₫</div>
                        <div class="product-actions">
                            <button class="btn-add-to-cart">Thêm giỏ hàng</button>
                            <button class="btn-details">Xem ngay</button>
                        </div>
                    </div>
                </div>
                
                <!-- Product 4 -->
                <div class="product-card" data-brand="oppo" data-price="16990000">
                    <div class="product-img">
                        <span class="product-badge">Mới</span>
                        <img src="https://via.placeholder.com/250x250/9b59b6/ffffff?text=Oppo+Find+X5" alt="Oppo Find X5 Pro">
                    </div>
                    <div class="product-info">
                        <div class="product-brand">Oppo</div>
                        <div class="product-name">Oppo Find X5 Pro 5G</div>
                        <ul class="product-specs">
                            <li>Màn hình: 6.7" LTPO2 AMOLED 120Hz</li>
                            <li>Chip: Snapdragon 8 Gen 1</li>
                            <li>Camera: 50MP + 50MP + 13MP</li>
                            <li>Pin: 5000 mAh - Sạc 80W</li>
                            <li>Thiết kế gốm ceramic cao cấp</li>
                        </ul>
                        <div class="product-price">16.990.000₫</div>
                        <div class="product-actions">
                            <button class="btn-add-to-cart">Thêm giỏ hàng</button>
                            <button class="btn-details">Xem ngay</button>
                        </div>
                    </div>
                </div>
                
                <!-- Product 5 -->
                <div class="product-card" data-brand="realme" data-price="8990000">
                    <div class="product-img">
                        <span class="product-badge hot">Phổ biến</span>
                        <img src="https://via.placeholder.com/250x250/e67e22/ffffff?text=Realme+GT+Neo5" alt="Realme GT Neo5">
                    </div>
                    <div class="product-info">
                        <div class="product-brand">Realme</div>
                        <div class="product-name">Realme GT Neo5 5G</div>
                        <ul class="product-specs">
                            <li>Màn hình: 6.74" AMOLED 144Hz</li>
                            <li>Chip: Snapdragon 8+ Gen 1</li>
                            <li>Camera: 50MP + 8MP + 2MP</li>
                            <li>Pin: 4600 mAh - Sạc 150W</li>
                            <li>Thiết kế RGB LED độc đáo</li>
                        </ul>
                        <div class="product-price">8.990.000₫</div>
                        <div class="product-actions">
                            <button class="btn-add-to-cart">Thêm giỏ hàng</button>
                            <button class="btn-details">Xem ngay</button>
                        </div>
                    </div>
                </div>
                
                <!-- Product 6 -->
                <div class="product-card" data-brand="samsung" data-price="12990000">
                    <div class="product-img">
                        <span class="product-badge">Tiết kiệm</span>
                        <img src="https://via.placeholder.com/250x250/34495e/ffffff?text=Samsung+A54" alt="Samsung Galaxy A54">
                    </div>
                    <div class="product-info">
                        <div class="product-brand">Samsung Galaxy</div>
                        <div class="product-name">Samsung Galaxy A54 5G</div>
                        <ul class="product-specs">
                            <li>Màn hình: 6.4" Super AMOLED 120Hz</li>
                            <li>Chip: Exynos 1380 5nm</li>
                            <li>Camera: 50MP OIS + 12MP + 5MP</li>
                            <li>Pin: 5000 mAh - Sạc 25W</li>
                            <li>Chống nước IP67</li>
                        </ul>
                        <div class="product-price">12.990.000₫</div>
                        <div class="product-actions">
                            <button class="btn-add-to-cart">Thêm giỏ hàng</button>
                            <button class="btn-details">Xem ngay</button>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Pagination -->
            <div class="pagination">
                <a href="#">&laquo;</a>
                <a href="#" class="active">1</a>
                <a href="#">2</a>
                <a href="#">3</a>
                <a href="#">4</a>
                <a href="#">&raquo;</a>
            </div>
        </div>
    </section>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Filter functionality
            const brandFilter = document.getElementById('brand');
            const priceFilter = document.getElementById('price');
            const sortFilter = document.getElementById('sort');
            const productCards = document.querySelectorAll('.product-card');
            
            // Add to cart functionality
            const addToCartButtons = document.querySelectorAll('.btn-add-to-cart');
            
            addToCartButtons.forEach(button => {
                button.addEventListener('click', function() {
                    const productName = this.closest('.product-card').querySelector('.product-name').textContent;
                    
                    // Animation effect
                    const originalText = this.textContent;
                    this.textContent = '✅ Đã thêm!';
                    this.style.background = 'linear-gradient(135deg, #2ecc71, #27ae60)';
                    
                    // Show notification
                    showNotification(`Đã thêm ${productName} vào giỏ hàng!`);
                    
                    setTimeout(() => {
                        this.textContent = originalText;
                        this.style.background = 'linear-gradient(135deg, #2c3e50, #34495e)';
                    }, 2000);
                });
            });
            
            // Filter products
            function filterProducts() {
                const brandValue = brandFilter.value;
                const priceValue = priceFilter.value;
                
                productCards.forEach(card => {
                    const brand = card.getAttribute('data-brand');
                    const price = parseInt(card.getAttribute('data-price'));
                    
                    let brandMatch = brandValue === 'all' || brand === brandValue;
                    let priceMatch = true;
                    
                    if (priceValue === 'under5') {
                        priceMatch = price < 5000000;
                    } else if (priceValue === '5to10') {
                        priceMatch = price >= 5000000 && price <= 10000000;
                    } else if (priceValue === '10to20') {
                        priceMatch = price >= 10000000 && price <= 20000000;
                    } else if (priceValue === 'over20') {
                        priceMatch = price > 20000000;
                    }
                    
                    if (brandMatch && priceMatch) {
                        card.style.display = 'flex';
                        card.style.opacity = '1';
                    } else {
                        card.style.display = 'none';
                    }
                });
            }
            
            // Sort products
            function sortProducts() {
                const sortValue = sortFilter.value;
                const container = document.querySelector('.product-grid');
                const cards = Array.from(productCards).filter(card => card.style.display !== 'none');
                
                if (sortValue === 'price-asc') {
                    cards.sort((a, b) => {
                        return parseInt(a.getAttribute('data-price')) - parseInt(b.getAttribute('data-price'));
                    });
                } else if (sortValue === 'price-desc') {
                    cards.sort((a, b) => {
                        return parseInt(b.getAttribute('data-price')) - parseInt(a.getAttribute('data-price'));
                    });
                } else if (sortValue === 'name') {
                    cards.sort((a, b) => {
                        const nameA = a.querySelector('.product-name').textContent;
                        const nameB = b.querySelector('.product-name').textContent;
                        return nameA.localeCompare(nameB);
                    });
                }
                
                // Re-append sorted cards
                cards.forEach(card => {
                    container.appendChild(card);
                });
            }
            
            // Notification function
            function showNotification(message) {
                const notification = document.createElement('div');
                notification.style.cssText = `
                    position: fixed;
                    top: 20px;
                    right: 20px;
                    background: linear-gradient(135deg, #2ecc71, #27ae60);
                    color: white;
                    padding: 15px 25px;
                    border-radius: 8px;
                    box-shadow: 0 5px 15px rgba(0,0,0,0.2);
                    z-index: 1000;
                    font-weight: 600;
                    transform: translateX(100%);
                    transition: transform 0.3s ease;
                `;
                notification.textContent = message;
                document.body.appendChild(notification);
                
                setTimeout(() => {
                    notification.style.transform = 'translateX(0)';
                }, 100);
                
                setTimeout(() => {
                    notification.style.transform = 'translateX(100%)';
                    setTimeout(() => {
                        document.body.removeChild(notification);
                    }, 300);
                }, 3000);
            }
            
            // Event listeners for filters
            brandFilter.addEventListener('change', filterProducts);
            priceFilter.addEventListener('change', filterProducts);
            sortFilter.addEventListener('change', sortProducts);
            
            // Details button functionality
            const detailsButtons = document.querySelectorAll('.btn-details');
            
            detailsButtons.forEach(button => {
                button.addEventListener('click', function() {
                    const productName = this.closest('.product-card').querySelector('.product-name').textContent;
                    showNotification(`Đang chuyển đến trang chi tiết: ${productName}`);
                    
                    // Simulate redirect after delay
                    setTimeout(() => {
                        // window.location.href = 'chitietsanpham.jsp?id=' + productId;
                    }, 1000);
                });
            });
        });
    </script>

</body>
</html>