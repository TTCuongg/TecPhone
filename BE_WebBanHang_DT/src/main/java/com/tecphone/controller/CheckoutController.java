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
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class CheckoutController {

    @Autowired
    private CheckoutService checkoutService;

    @GetMapping("/thanhtoan")
    public String checkoutPage(HttpSession session, Model model) {

        User user = (User) session.getAttribute("userLogin");
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");

        if (user == null) return "redirect:/dangnhap";

        model.addAttribute("user", user);
        model.addAttribute("cart", cart);

        return "user/thanhtoan";
    }

    @PostMapping("/thanhtoan")
    public String doCheckout(
            @RequestParam("shipping") String shippingType,
            HttpSession session,
            Model model) {

        User user = (User) session.getAttribute("userLogin");
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART");

        if (user == null) return "redirect:/dangnhap";

        String err = checkoutService.checkout(user, cart, shippingType);

        if (err != null) {
            model.addAttribute("error", err);
            model.addAttribute("cart", cart);
            model.addAttribute("user", user);
            return "user/thanhtoan";
        }

        session.removeAttribute("CART");

        return "user/thanhtoanthanhcong";
    }
}
