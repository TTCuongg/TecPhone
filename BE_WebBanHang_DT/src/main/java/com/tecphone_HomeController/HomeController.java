/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.tecphone_HomeController;

import com.tecphone.entity.User;
import com.tecphone.service.userService;
import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
@Controller
/**
 *
 * @author truon
 */
public class HomeController {
//        @GetMapping({"/", "/trang-chu"})
//    public String home(Model model) {
//        model.addAttribute("message", "Xin chào Spring MVC!");
//        return "user/index"; // 
//    }
    
        @GetMapping({"/", "/trangchu"})
    public String trangChu(Model model){
        model.addAttribute("message","Trang chủ");
        return "user/trangchu";
    }    
    
        @GetMapping({"/gioithieu"})
    public String product(Model model){
        model.addAttribute("message","Giới thiệu");
        return "user/gioithieu";
    }
//
//    @GetMapping({"/danhsachsanpham"})
//    public String tinTuc(Model model){
//        model.addAttribute("message","Đăng ký");
//        return "user/danhsachsanpham";
//    }
      
    
    
        @GetMapping({"/tintuc"})
    public String DangKy(Model model){
        model.addAttribute("message","Tin tức ");
        return "user/tintuc";
    }
    
    
        @GetMapping({"/lienhe"})
    public String LienHe(Model model){
        model.addAttribute("message","Liên hệ");
        return "user/lienhe";
    }
    
  

}
