package com.tecphone.dao;

import com.tecphone.entity.Order;
import com.tecphone.entity.OrderItem;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class OrderDAO {

    @Autowired
    private JdbcTemplate jdbc;

    // Tạo order mới
    public int createOrder(Order order) {
        String sql = "INSERT INTO orders (user_id, total_amount, status, shipping_type, shipping_fee) " +
                     "VALUES (?, ?, ?, ?, ?)";

        jdbc.update(sql,
                order.getUserId(),
                order.getTotalAmount(),
                order.getStatus(),
                order.getShippingType(),
                order.getShippingFee()
        );

        return jdbc.queryForObject("SELECT LAST_INSERT_ID()", Integer.class);
    }

    // Thêm sản phẩm vào order_items
    public void addOrderItem(OrderItem item) {
        String sql = "INSERT INTO order_items (order_id, product_id, quantity, price) " +
                     "VALUES (?, ?, ?, ?)";

        jdbc.update(sql,
                item.getOrderId(),
                item.getProductId(),
                item.getQuantity(),
                item.getPrice()
        );
    }

    // Giảm số lượng sản phẩm trong kho
    public void reduceProductQuantity(int productId, int qty) {
        String sql = "UPDATE products SET quantity = quantity - ? WHERE product_id = ?";
        jdbc.update(sql, qty, productId);
    }
}
