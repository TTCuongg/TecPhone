package com.tecphone.controller;

import com.tecphone.entity.CartItem;
import com.tecphone.entity.User;
import com.tecphone.service.CheckoutService;
import java.util.Map;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class CheckoutController {

    @Autowired
    private CheckoutService checkoutService;

    // Trang thanh toán
    @GetMapping("/thanhtoan")
    public String checkoutPage(HttpSession session, Model model) {

        // >>> SỬA Ở ĐÂY <<<  
        User user = (User) session.getAttribute("userLogin");

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");

        if (user == null) {
            return "redirect:/dangnhap";
        }

        if (cart == null || cart.isEmpty()) {
            model.addAttribute("error", "Giỏ hàng trống!");
        }

        model.addAttribute("cart", cart);
        model.addAttribute("user", user);

        return "user/thanhtoan";  // JSP thanh toán
    }

    // Xử lý thanh toán
    @PostMapping("/thanhtoan")
    public String doCheckout(HttpSession session, Model model) {

        // >>> SỬA Ở ĐÂY <<<  
        User user = (User) session.getAttribute("userLogin");

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");

        if (user == null) return "redirect:/dangnhap";

        String err = checkoutService.checkout(user, cart);

        if (err != null) {
            model.addAttribute("error", err);
            return "user/thanhtoan";
        }

        // Xóa giỏ hàng
        session.removeAttribute("CART");

        return "user/thanhtoanthanhcong";
    }
}
