package com.tecphone.controller;

import com.tecphone.entity.Product;
import com.tecphone.entity.CartItem;
import com.tecphone.service.CartService;
import com.tecphone.service.ProductService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

import java.util.Map;
import java.util.HashMap;

@Controller
@RequestMapping("/giohang")
public class CartController {

    @Autowired
    private CartService cartService;

    @Autowired
    private ProductService productService;

    // ===== Thêm sản phẩm =====
    @GetMapping("/add")
    public String addToCart(@RequestParam("id") int productId, HttpSession session) {

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");

        if (cart == null) {
            cart = new HashMap<>();
        }

        Product p = productService.getProductById(productId);
        cart = cartService.addToCart(cart, p);

        session.setAttribute("CART", cart);

        return "redirect:/giohang";  // chuyển sang trang giỏ hàng
    }

    // ===== Hiển thị giỏ hàng =====
    @GetMapping
    public String viewCart(HttpSession session, Model model) {

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");

        if (cart == null) cart = new HashMap<>();

        model.addAttribute("cart", cart);
        model.addAttribute("total", cartService.getTotal(cart));

        return "user/giohang";
    }

    // ===== Cập nhật số lượng =====
    @PostMapping("/update")
    public String updateQuantity(
            @RequestParam("productId") int productId,
            @RequestParam("quantity") int quantity,
            HttpSession session
    ) {

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");
        cart = cartService.updateQuantity(cart, productId, quantity);

        session.setAttribute("CART", cart);

        return "redirect:/giohang";
    }

    // ===== Xóa một món =====
    @GetMapping("/remove")
    public String removeItem(@RequestParam("id") int productId, HttpSession session) {

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");
        cart = cartService.removeItem(cart, productId);

        session.setAttribute("CART", cart);

        return "redirect:/giohang";
    }
}
