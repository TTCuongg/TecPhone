package com.tecphone.controller;

import com.tecphone.dto.RegisterDTO;
import com.tecphone.entity.User;
import com.tecphone.service.userService;
import javax.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class UserController {

    @Autowired
    private userService userService;

    // -------------------- ĐĂNG KÝ --------------------
    @GetMapping("/dangky")
    public String showRegisterForm(Model model) {
        model.addAttribute("registerDTO", new RegisterDTO());
        return "user/dangky";
    }

    @PostMapping("/dangky")
    public String doRegister(@ModelAttribute("registerDTO") RegisterDTO dto, Model model) {

        String err = userService.register(dto);

        if (err != null) {
            model.addAttribute("error", err);
            return "user/dangky";
        }

        return "redirect:/dangnhap";
    }

    // -------------------- ĐĂNG NHẬP --------------------
    @GetMapping("/dangnhap")
    public String loginPage() {
        return "user/dangnhap";
    }

    @PostMapping("/dangnhap")
    public String login(
            @RequestParam("username") String usernameOrEmail,
            @RequestParam("password") String password,
            Model model,
            HttpSession session
    ) {

        User user = userService.login(usernameOrEmail, password);

        if (user == null) {
            model.addAttribute("error", "Tên đăng nhập hoặc mật khẩu không đúng!");
            return "user/dangnhap";
        }

        // Lưu session đúng key "userLogin"
        session.setAttribute("userLogin", user);

        return "redirect:/trangchu";
    }

    // -------------------- ĐĂNG XUẤT --------------------
    @GetMapping("/dangxuat")
    public String logout(HttpSession session) {
        session.removeAttribute("userLogin");
        session.invalidate();
        return "redirect:/dangnhap";
    }

    // -------------------- TRANG TÀI KHOẢN --------------------
    @GetMapping("/taikhoan")
    public String accountPage(HttpSession session, Model model) {

        User sessionUser = (User) session.getAttribute("userLogin");

        if (sessionUser == null) {
            return "redirect:/dangnhap";
        }

        // Lấy thông tin cập nhật nhất trong DB
        User freshUser = userService.getUserById(sessionUser.getUserId());

        model.addAttribute("user", freshUser);

        return "user/taikhoan";
    }

    // -------------------- NẠP TIỀN --------------------
    @PostMapping("/nap-tien")
    public String addMoney(
            @RequestParam("amount") double amount,
            HttpSession session
    ) {
        User sessionUser = (User) session.getAttribute("userLogin");

        if (sessionUser == null) {
            return "redirect:/dangnhap";
        }

        userService.addMoney(sessionUser.getUserId(), amount);

        return "redirect:/taikhoan";
    }
}
