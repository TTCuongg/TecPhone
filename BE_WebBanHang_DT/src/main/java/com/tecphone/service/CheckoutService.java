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

    public String checkout(User user, Map<Integer, CartItem> cart, String shippingType) {

        if (cart == null || cart.isEmpty()) {
            return "Giỏ hàng trống!";
        }

        // Tính tổng giá các sản phẩm
        double productTotal = cart.values().stream()
                .mapToDouble(item -> item.getQuantity() * item.getProduct().getPrice())
                .sum();

        // Tính phí vận chuyển
        double shippingFee = 0;
        switch (shippingType) {
            case "fast":
                shippingFee = 50000;
                break;
            case "express":
                shippingFee = 150000;
                break;
            default: // slow
                shippingFee = 0;
        }

        double finalTotal = productTotal + shippingFee;

        // Kiểm tra số dư
        if (user.getBalance() < finalTotal) {
            return "Số dư tài khoản không đủ!";
        }

        // 1) Tạo đơn hàng
        Order order = new Order();
        order.setUserId(user.getUserId());
        order.setTotalAmount(finalTotal);
        order.setStatus("PAID");
        order.setShippingType(shippingType);
        order.setShippingFee(shippingFee);

        int orderId = orderDAO.createOrder(order);

        // 2) Lưu từng sản phẩm
        for (CartItem ci : cart.values()) {
            OrderItem item = new OrderItem();
            item.setOrderId(orderId);
            item.setProductId(ci.getProduct().getProductId());
            item.setQuantity(ci.getQuantity());
            item.setPrice(ci.getProduct().getPrice());

            orderDAO.addOrderItem(item);

            // Trừ số lượng tồn kho
            orderDAO.reduceProductQuantity(ci.getProduct().getProductId(), ci.getQuantity());
        }

        // 3) Trừ tiền user
        double newBalance = user.getBalance() - finalTotal;
        userDAO.updateBalance(user.getUserId(), newBalance);

        // Cập nhật lại session user
        user.setBalance(newBalance);

        return null; // thành công
    }

}
