package com.tecphone.service;


import com.tecphone.dao.UserDAO;
import com.tecphone.dto.RegisterDTO;
import com.tecphone.entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;


@Service
public class userService {


    @Autowired
    private UserDAO userDAO;


    private BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();


    /**
    * Trả về null nếu thành công, ngược lại trả chuỗi lỗi
    */
    public String register(RegisterDTO dto) {
    // 1. validate cơ bản
    if (dto.getUsername() == null || dto.getUsername().trim().length() < 5) {
    return "Username phải có ít nhất 5 ký tự";
    }
    if (dto.getPassword() == null || dto.getPassword().length() < 8) {
    return "Mật khẩu phải có ít nhất 8 ký tự";
    }
    if (!dto.getPassword().equals(dto.getConfirmPassword())) {
    return "Mật khẩu và xác nhận mật khẩu không khớp";
    }
    if (dto.getEmail() == null || dto.getEmail().trim().isEmpty()) {
    return "Email không được để trống";
    }


    // 2. kiểm tra trùng
    if (userDAO.existsByUsername(dto.getUsername())) {
    return "Username đã tồn tại";
    }
    if (userDAO.existsByEmail(dto.getEmail())) {
    return "Email đã được đăng ký";
    }


    // 3. mã hóa mật khẩu
    String hashed = passwordEncoder.encode(dto.getPassword());


    // 4. tạo entity và lưu
    User user = new User();
    user.setUsername(dto.getUsername());
    user.setPassword(hashed);
    user.setEmail(dto.getEmail());
    String fullName = (dto.getFirstName() != null ? dto.getFirstName().trim() : "") +
    (dto.getLastName() != null && !dto.getLastName().trim().isEmpty() ? " " + dto.getLastName().trim() : "");
    user.setFullName(fullName.trim());
    user.setPhone(dto.getPhone());
    user.setAddress(dto.getAddress());
    user.setRole("USER");


    int rows = userDAO.save(user);
    if (rows > 0) return null;
    return "Lỗi lưu dữ liệu";
    }

    
    
    
    
    public User login(String usernameOrEmail, String password) {
        User user = userDAO.findByUsernameOrEmail(usernameOrEmail);

        if (user == null) {
            return null; // không tìm thấy tài khoản
        }

        // kiểm tra mật khẩu đã mã hóa
        if (!passwordEncoder.matches(password, user.getPassword())) {
            return null; // sai mật khẩu
        }

        return user;
    }


    //Thêm hàm trả về thông tin user theo id
    public User getUserById(int id) {
    return userDAO.findUserById(id);
    }

    //Thêm hàm nạp tiền
    public void addMoney(int userId, double amount) {
    User user = userDAO.findUserById(userId);
    double newBalance = user.getBalance() + amount;
    userDAO.updateBalance(userId, newBalance);
    }

    
}