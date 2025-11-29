package com.tecphone.service;

import com.tecphone.dao.OrderDAO;
import com.tecphone.dao.UserDAO;
import com.tecphone.entity.CartItem;
import com.tecphone.entity.Order;
import com.tecphone.entity.OrderItem;
import com.tecphone.entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Map;

@Service
public class CheckoutService {

    @Autowired
    private OrderDAO orderDAO;

    @Autowired
    private UserDAO userDAO;

    public String checkout(User user, Map<Integer, CartItem> cart) {

        if (cart == null || cart.isEmpty()) {
            return "Giỏ hàng trống!";
        }

        double total = cart.values().stream()
                .mapToDouble(item -> item.getQuantity() * item.getProduct().getPrice())
                .sum();

        if (user.getBalance() < total) {
            return "Số dư tài khoản không đủ!";
        }

        // 1) Tạo đơn hàng
        Order order = new Order();
        order.setUserId(user.getUserId());
        order.setTotalAmount(total);
        order.setStatus("PAID");

        int orderId = orderDAO.createOrder(order);

        // 2) Lưu từng item
        for (CartItem ci : cart.values()) {
            OrderItem item = new OrderItem();
            item.setOrderId(orderId);
            item.setProductId(ci.getProduct().getProductId());
            item.setQuantity(ci.getQuantity());
            item.setPrice(ci.getProduct().getPrice());

            orderDAO.addOrderItem(item);
        }

        // 3) Trừ tiền user
        double newBalance = user.getBalance() - total;
        userDAO.updateBalance(user.getUserId(), newBalance);

        return null; // OK
    }
}
