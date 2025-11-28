package com.tecphone.service;

import com.tecphone.entity.CartItem;
import com.tecphone.entity.Product;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class CartService {

    // Lấy giỏ hàng từ session
    public Map<Integer, CartItem> getCart(Map<Integer, CartItem> sessionCart) {
        if (sessionCart == null) {
            return new HashMap<>();
        }
        return sessionCart;
    }

    // Thêm vào giỏ
    public Map<Integer, CartItem> addToCart(Map<Integer, CartItem> cart, Product product) {

        if (cart.containsKey(product.getProductId())) {
            // tăng số lượng
            CartItem item = cart.get(product.getProductId());
            item.setQuantity(item.getQuantity() + 1);
        } else {
            // thêm mới
            cart.put(product.getProductId(), new CartItem(product, 1));
        }
        return cart;
    }

    // Cập nhật số lượng
    public Map<Integer, CartItem> updateQuantity(Map<Integer, CartItem> cart, int productId, int qty) {

        if (cart.containsKey(productId)) {
            if (qty <= 0) {
                cart.remove(productId);
            } else {
                cart.get(productId).setQuantity(qty);
            }
        }

        return cart;
    }

    // Xóa 1 sản phẩm khỏi giỏ
    public Map<Integer, CartItem> removeItem(Map<Integer, CartItem> cart, int productId) {
        cart.remove(productId);
        return cart;
    }

    // Tổng số tiền
    public double getTotal(Map<Integer, CartItem> cart) {
        return cart.values().stream().mapToDouble(CartItem::getTotalPrice).sum();
    }

    // Tổng số lượng sản phẩm trong giỏ
    public int getTotalQuantity(Map<Integer, CartItem> cart) {
        return cart.values().stream().mapToInt(CartItem::getQuantity).sum();
    }
}
