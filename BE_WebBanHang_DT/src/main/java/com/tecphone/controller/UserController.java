package com.tecphone.controller;


import com.tecphone.dto.RegisterDTO;
import com.tecphone.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;


@Controller
public class UserController {


@Autowired
private UserService userService;


@GetMapping("/dangky")
public String showRegisterForm(Model model) {
    model.addAttribute("registerDTO", new RegisterDTO());
    return "user/dangky"; // => /WEB-INF/views/user/dangky.jsp
}


@PostMapping("/dangky")
public String doRegister(@ModelAttribute("registerDTO") RegisterDTO dto, Model model) {
    String err = userService.register(dto);
    if (err != null) {
        model.addAttribute("error", err);
        return "user/dangky";
    }
// nếu thành công chuyển tới trang đăng nhập
return "redirect:/dangnhap";
}
}