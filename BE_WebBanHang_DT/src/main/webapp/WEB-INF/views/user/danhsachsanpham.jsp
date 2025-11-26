<%-- 
    Document   : danhsachsanpham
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
    <style>
        /* CSS CHO TRANG SẢN PHẨM */
        .products-page {
            padding: 40px 0;
            width: 100%;
            min-height: 80vh;
            background-color: #f5f5f5;
        }
        
        .products-container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .products-header {
            text-align: center;
            margin-bottom: 40px;
            padding: 20px 0;
        }
        
        .products-header h1 {
            font-size: 2.5rem;
            color: #2c3e50;
            margin-bottom: 15px;
            font-weight: 700;
        }
        
        .products-header p {
            color: #7f8c8d;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }
        
        /* FILTER */
        .products-filter {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            margin-bottom: 40px;
            border: 1px solid #eaeaea;
        }
        
        .filter-title {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 20px;
            color: #2c3e50;
        }
        
        .filter-row {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            align-items: end;
        }
        
        .filter-item {
            flex: 1;
            min-width: 180px;
        }
        
        .filter-item label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #2c3e50;
            font-size: 0.95rem;
        }
        
        .filter-select {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            background: white;
            font-size: 0.95rem;
            cursor: pointer;
        }
        
        /* QUAN TRỌNG: PRODUCT GRID */
        .products-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 30px;
            justify-content: flex-start;
            width: 100%;
            margin: 0;
            padding: 0;
            list-style: none;
        }
        
        .product-item {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            width: calc(33.333% - 20px);
            min-width: 280px;
            border: 1px solid #f0f0f0;
            margin: 0;
        }
        
        .product-item:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.15);
        }
        
        .product-badge {
            position: absolute;
            top: 12px;
            left: 12px;
            background: #e74c3c;
            color: white;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 700;
            z-index: 2;
        }
        
        .product-image {
            height: 220px;
            background: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            width: 100%;
            padding: 20px;
        }
        
        .product-image img {
            max-width: 85%;
            max-height: 85%;
            object-fit: contain;
        }
        
        .product-content {
            padding: 25px;
            width: 100%;
        }
        
        .product-company {
            color: #3498db;
            font-weight: 700;
            font-size: 0.9rem;
            margin-bottom: 8px;
        }
        
        .product-title {
            font-weight: 700;
            margin-bottom: 12px;
            font-size: 1.2rem;
            color: #2c3e50;
            line-height: 1.3;
        }
        
        .product-features {
            color: #7f8c8d;
            font-size: 0.9rem;
            margin-bottom: 20px;
            list-style: none;
            padding: 0;
        }
        
        .product-features li {
            margin-bottom: 6px;
            line-height: 1.4;
        }
        
        .product-cost {
            color: #e74c3c;
            font-weight: 800;
            font-size: 1.4rem;
            margin-bottom: 20px;
            text-align: center;
            background: #fff5f5;
            padding: 12px;
            border-radius: 8px;
            border: 2px solid #ffecec;
        }
        
        .product-buttons {
            display: flex;
            gap: 12px;
            width: 100%;
        }
        
        .btn-cart {
            flex: 2;
            background: #2c3e50;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 700;
            font-size: 0.95rem;
            transition: background 0.3s;
        }
        
        .btn-cart:hover {
            background: #3498db;
        }
        
        .btn-view {
            flex: 1;
            background: #3498db;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 0.95rem;
            transition: background 0.3s;
        }
        
        .btn-view:hover {
            background: #2980b9;
        }
        
        /* PAGINATION */
        .products-pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-top: 60px;
            gap: 8px;
        }
        
        .page-link {
            color: #2c3e50;
            padding: 12px 18px;
            text-decoration: none;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .page-link.active {
            background: #3498db;
            color: white;
            border-color: #3498db;
        }
        
        .page-link:hover:not(.active) {
            background: #f8f9fa;
            border-color: #3498db;
        }
        
        /* RESPONSIVE */
        @media (max-width: 1200px) {
            .product-item {
                width: calc(50% - 15px);
            }
        }
        
        @media (max-width: 768px) {
            .products-container {
                width: 95%;
            }
            
            .products-header h1 {
                font-size: 2rem;
            }
            
            .filter-row {
                flex-direction: column;
                gap: 15px;
            }
            
            .filter-item {
                min-width: 100%;
            }
            
            .products-grid {
                justify-content: center;
                gap: 20px;
            }
            
            .product-item {
                width: 100%;
                max-width: 400px;
            }
            
            .product-buttons {
                flex-direction: column;
            }
        }
        
        @media (max-width: 480px) {
            .products-page {
                padding: 20px 0;
            }
            
            .products-header h1 {
                font-size: 1.8rem;
            }
            
            .products-header p {
                font-size: 1rem;
            }
            
            .products-filter {
                padding: 20px;
            }
            
            .product-content {
                padding: 20px;
            }
            
            .page-link {
                padding: 10px 15px;
            }
        }
    </style>
</head>
<body>

    <!-- Products Section -->
    <section class="products-page">
        <div class="products-container">
            <div class="products-header">
                <h1>📱 Danh Sách Sản Phẩm</h1>
                <p>Khám phá những điện thoại thông minh tốt nhất với công nghệ hiện đại</p>
            </div>
            
            <!-- Filter Section -->
            <div class="products-filter">
                <div class="filter-title">Bộ Lọc Sản Phẩm</div>
                <div class="filter-row">
                    <div class="filter-item">
                        <label for="brand">Thương hiệu</label>
                        <select id="brand" class="filter-select">
                            <option value="all">Tất cả thương hiệu</option>
                            <option value="iphone">iPhone</option>
                            <option value="samsung">Samsung</option>
                            <option value="xiaomi">Xiaomi</option>
                            <option value="oppo">Oppo</option>
                            <option value="realme">Realme</option>
                        </select>
                    </div>
                    
                    <div class="filter-item">
                        <label for="price">Mức giá</label>
                        <select id="price" class="filter-select">
                            <option value="all">Tất cả mức giá</option>
                            <option value="under5">Dưới 5 triệu</option>
                            <option value="5to10">5 - 10 triệu</option>
                            <option value="10to20">10 - 20 triệu</option>
                            <option value="over20">Trên 20 triệu</option>
                        </select>
                    </div>
                    
                    <div class="filter-item">
                        <label for="sort">Sắp xếp</label>
                        <select id="sort" class="filter-select">
                            <option value="default">Mặc định</option>
                            <option value="price-asc">Giá thấp đến cao</option>
                            <option value="price-desc">Giá cao đến thấp</option>
                            <option value="name">Theo tên A-Z</option>
                        </select>
                    </div>
                </div>
            </div>
            
            <!-- Product Grid -->
            <ul class="products-grid">
                <!-- Product 1 -->
                <li class="product-item" data-brand="iphone" data-price="28990000">
                    <div class="product-image">
                        <span class="product-badge">Mới</span>
                        <img src="https://via.placeholder.com/250x250/3498db/ffffff?text=iPhone+14+Pro" alt="iPhone 14 Pro Max">
                    </div>
                    <div class="product-content">
                        <div class="product-company">Apple iPhone</div>
                        <div class="product-title">iPhone 14 Pro Max 128GB</div>
                        <ul class="product-features">
                            <li>Màn hình: 6.7" Super Retina XDR</li>
                            <li>Chip: A16 Bionic mạnh mẽ</li>
                            <li>Camera: 48MP + 12MP + 12MP</li>
                            <li>Pin: 4323 mAh - Sạc nhanh 20W</li>
                        </ul>
                        <div class="product-cost">28.990.000₫</div>
                        <div class="product-buttons">
                            <button class="btn-cart">Thêm giỏ hàng</button>
                            <button class="btn-view">Xem ngay</button>
                        </div>
                    </div>
                </li>
                
                <!-- Product 2 -->
                <li class="product-item" data-brand="samsung" data-price="24990000">
                    <div class="product-image">
                        <span class="product-badge">Bán chạy</span>
                        <img src="https://via.placeholder.com/250x250/e74c3c/ffffff?text=S23+Ultra" alt="Samsung Galaxy S23 Ultra">
                    </div>
                    <div class="product-content">
                        <div class="product-company">Samsung Galaxy</div>
                        <div class="product-title">Samsung Galaxy S23 Ultra 5G</div>
                        <ul class="product-features">
                            <li>Màn hình: 6.8" Dynamic AMOLED 2X</li>
                            <li>Chip: Snapdragon 8 Gen 2 for Galaxy</li>
                            <li>Camera: 200MP + 10MP + 10MP + 12MP</li>
                            <li>Pin: 5000 mAh - Sạc 45W</li>
                        </ul>
                        <div class="product-cost">24.990.000₫</div>
                        <div class="product-buttons">
                            <button class="btn-cart">Thêm giỏ hàng</button>
                            <button class="btn-view">Xem ngay</button>
                        </div>
                    </div>
                </li>
                
                <!-- Product 3 -->
                <li class="product-item" data-brand="xiaomi" data-price="18990000">
                    <div class="product-image">
                        <span class="product-badge">Giảm giá</span>
                        <img src="https://via.placeholder.com/250x250/2ecc71/ffffff?text=Xiaomi+13+Pro" alt="Xiaomi 13 Pro">
                    </div>
                    <div class="product-content">
                        <div class="product-company">Xiaomi</div>
                        <div class="product-title">Xiaomi 13 Pro 5G</div>
                        <ul class="product-features">
                            <li>Màn hình: 6.73" LTPO AMOLED 120Hz</li>
                            <li>Chip: Snapdragon 8 Gen 2</li>
                            <li>Camera: 50MP Leica + 50MP + 50MP</li>
                            <li>Pin: 4820 mAh - Sạc 120W</li>
                        </ul>
                        <div class="product-cost">18.990.000₫</div>
                        <div class="product-buttons">
                            <button class="btn-cart">Thêm giỏ hàng</button>
                            <button class="btn-view">Xem ngay</button>
                        </div>
                    </div>
                </li>
                
                <!-- Product 4 -->
                <li class="product-item" data-brand="oppo" data-price="16990000">
                    <div class="product-image">
                        <span class="product-badge">Mới</span>
                        <img src="https://via.placeholder.com/250x250/9b59b6/ffffff?text=Oppo+Find+X5" alt="Oppo Find X5 Pro">
                    </div>
                    <div class="product-content">
                        <div class="product-company">Oppo</div>
                        <div class="product-title">Oppo Find X5 Pro 5G</div>
                        <ul class="product-features">
                            <li>Màn hình: 6.7" LTPO2 AMOLED 120Hz</li>
                            <li>Chip: Snapdragon 8 Gen 1</li>
                            <li>Camera: 50MP + 50MP + 13MP</li>
                            <li>Pin: 5000 mAh - Sạc 80W</li>
                        </ul>
                        <div class="product-cost">16.990.000₫</div>
                        <div class="product-buttons">
                            <button class="btn-cart">Thêm giỏ hàng</button>
                            <button class="btn-view">Xem ngay</button>
                        </div>
                    </div>
                </li>
                
                <!-- Product 5 -->
                <li class="product-item" data-brand="realme" data-price="8990000">
                    <div class="product-image">
                        <span class="product-badge">Phổ biến</span>
                        <img src="https://via.placeholder.com/250x250/e67e22/ffffff?text=Realme+GT+Neo5" alt="Realme GT Neo5">
                    </div>
                    <div class="product-content">
                        <div class="product-company">Realme</div>
                        <div class="product-title">Realme GT Neo5 5G</div>
                        <ul class="product-features">
                            <li>Màn hình: 6.74" AMOLED 144Hz</li>
                            <li>Chip: Snapdragon 8+ Gen 1</li>
                            <li>Camera: 50MP + 8MP + 2MP</li>
                            <li>Pin: 4600 mAh - Sạc 150W</li>
                        </ul>
                        <div class="product-cost">8.990.000₫</div>
                        <div class="product-buttons">
                            <button class="btn-cart">Thêm giỏ hàng</button>
                            <button class="btn-view">Xem ngay</button>
                        </div>
                    </div>
                </li>
                
                <!-- Product 6 -->
                <li class="product-item" data-brand="samsung" data-price="12990000">
                    <div class="product-image">
                        <span class="product-badge">Tiết kiệm</span>
                        <img src="https://via.placeholder.com/250x250/34495e/ffffff?text=Samsung+A54" alt="Samsung Galaxy A54">
                    </div>
                    <div class="product-content">
                        <div class="product-company">Samsung Galaxy</div>
                        <div class="product-title">Samsung Galaxy A54 5G</div>
                        <ul class="product-features">
                            <li>Màn hình: 6.4" Super AMOLED 120Hz</li>
                            <li>Chip: Exynos 1380 5nm</li>
                            <li>Camera: 50MP OIS + 12MP + 5MP</li>
                            <li>Pin: 5000 mAh - Sạc 25W</li>
                        </ul>
                        <div class="product-cost">12.990.000₫</div>
                        <div class="product-buttons">
                            <button class="btn-cart">Thêm giỏ hàng</button>
                            <button class="btn-view">Xem ngay</button>
                        </div>
                    </div>
                </li>
            </ul>
            
            <!-- Pagination -->
            <div class="products-pagination">
                <a href="#" class="page-link">&laquo;</a>
                <a href="#" class="page-link active">1</a>
                <a href="#" class="page-link">2</a>
                <a href="#" class="page-link">3</a>
                <a href="#" class="page-link">&raquo;</a>
            </div>
        </div>
    </section>


    <script>
        document.addEventListener('DOMContentLoaded', function() {
            console.log('Products page loaded');
            
            // Filter functionality
            const brandFilter = document.getElementById('brand');
            const priceFilter = document.getElementById('price');
            const sortFilter = document.getElementById('sort');
            const productItems = document.querySelectorAll('.product-item');
            
            // Add to cart functionality
            const cartButtons = document.querySelectorAll('.btn-cart');
            
            cartButtons.forEach(button => {
                button.addEventListener('click', function() {
                    const productName = this.closest('.product-item').querySelector('.product-title').textContent;
                    
                    // Animation effect
                    const originalText = this.textContent;
                    this.textContent = '✅ Đã thêm!';
                    this.style.background = '#27ae60';
                    
                    setTimeout(() => {
                        this.textContent = originalText;
                        this.style.background = '#2c3e50';
                    }, 2000);
                    
                    alert(`Đã thêm ${productName} vào giỏ hàng!`);
                });
            });
            
            // View details functionality
            const viewButtons = document.querySelectorAll('.btn-view');
            
            viewButtons.forEach(button => {
                button.addEventListener('click', function() {
                    const productName = this.closest('.product-item').querySelector('.product-title').textContent;
                    alert(`Xem chi tiết: ${productName}`);
                });
            });
            
            // Filter products
            function filterProducts() {
                const brandValue = brandFilter.value;
                const priceValue = priceFilter.value;
                
                productItems.forEach(item => {
                    const brand = item.getAttribute('data-brand');
                    const price = parseInt(item.getAttribute('data-price'));
                    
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
                        item.style.display = 'block';
                    } else {
                        item.style.display = 'none';
                    }
                });
            }
            
            // Event listeners for filters
            brandFilter.addEventListener('change', filterProducts);
            priceFilter.addEventListener('change', filterProducts);
        });
    </script>
</body>
</html>