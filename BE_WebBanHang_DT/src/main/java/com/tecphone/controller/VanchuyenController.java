package com.tecphone.controller;

import com.tecphone.entity.User;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
public class VanchuyenController {

        @GetMapping("/vanchuyen")
    public String shippingPage(HttpSession session, Model model,
                               @RequestParam(value = "totalAmount", required = false) Double totalAmount) {
        User user = (User) session.getAttribute("userLogin");
        if(user == null) return "redirect:/dangnhap";

        model.addAttribute("user", user);
        model.addAttribute("totalAmount", totalAmount != null ? totalAmount : 0);
        return "user/vanchuyen"; // Trang chọn vận chuyển
    }

    @PostMapping("/vanchuyen")
    public String processShipping(HttpSession session,
                                  @RequestParam(value = "shipping", required = false) String shippingMethod,
                                  @RequestParam("totalAmount") double totalAmount,
                                  Model model) {
        User user = (User) session.getAttribute("userLogin");
        if(user == null) return "redirect:/dangnhap";

        if(shippingMethod == null || shippingMethod.isEmpty()) {
            model.addAttribute("error", "Vui lòng chọn phương thức vận chuyển!");
            model.addAttribute("user", user);
            model.addAttribute("totalAmount", totalAmount);
            return "user/vanchuyen";
        }

        double shippingFee = 0;
        switch(shippingMethod) {
            case "fast": shippingFee = 50000; break;
            case "express": shippingFee = 150000; break;
        }

        double finalAmount = totalAmount + shippingFee;

        if(user.getBalance() < finalAmount) {
            model.addAttribute("error", "⚠️ Không đủ số dư để thanh toán!");
            model.addAttribute("user", user);
            model.addAttribute("totalAmount", totalAmount);
            return "user/vanchuyen";
        }

        // Trừ tiền và xóa giỏ hàng
        user.setBalance(user.getBalance() - finalAmount);
        session.setAttribute("userLogin", user);
        session.removeAttribute("cart"); // xóa giỏ hàng sau khi thanh toán

        model.addAttribute("success", "✅ Thanh toán thành công!");
        model.addAttribute("finalAmount", finalAmount);

        return "user/vanchuyen-success";
    }

}
