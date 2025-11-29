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

    // Tạo order mới và trả về order_id
    public int createOrder(Order order) {
        String sql = "INSERT INTO orders (user_id, total_amount, status) VALUES (?, ?, ?)";

        jdbc.update(sql, order.getUserId(), order.getTotalAmount(), order.getStatus());

        return jdbc.queryForObject("SELECT LAST_INSERT_ID()", Integer.class);
    }

    // Thêm item vào order_items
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
}
