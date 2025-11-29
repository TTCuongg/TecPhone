package com.tecphone.dao;


import com.tecphone.entity.User;
import com.tecphone.mapper.UserMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;


import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;


@Repository
public class UserDAO {


    @Autowired
    private JdbcTemplate jdbcTemplate;


    public boolean existsByUsername(String username) {
    String sql = "SELECT COUNT(*) FROM users WHERE username = ?";
    Integer count = jdbcTemplate.queryForObject(sql, Integer.class, username);
    return count != null && count > 0;
    }


    public boolean existsByEmail(String email) {
    String sql = "SELECT COUNT(*) FROM users WHERE email = ?";
    Integer count = jdbcTemplate.queryForObject(sql, Integer.class, email);
    return count != null && count > 0;
    }


    public int save(User user) {
    String sql = "INSERT INTO users(username, password, email, full_name, phone, address, role) VALUES(?,?,?,?,?,?,?)";
    return jdbcTemplate.update(sql,
    user.getUsername(),
    user.getPassword(),
    user.getEmail(),
    user.getFullName(),
    user.getPhone(),
    user.getAddress(),
    user.getRole() == null ? "USER" : user.getRole()
    );
    }


    public User findByUsername(String username) {
    String sql = "SELECT * FROM users WHERE username = ?";
    return jdbcTemplate.queryForObject(sql, new Object[]{username}, new UserRowMapper());
    }


    private static class UserRowMapper implements RowMapper<User> {
    public User mapRow(ResultSet rs, int rowNum) throws SQLException {
    User u = new User();
    u.setUserId(rs.getInt("user_id"));
    u.setUsername(rs.getString("username"));
    u.setPassword(rs.getString("password"));
    u.setEmail(rs.getString("email"));
    u.setFullName(rs.getString("full_name"));
    u.setPhone(rs.getString("phone"));
    u.setAddress(rs.getString("address"));
    u.setRole(rs.getString("role"));
    
    Double balance = rs.getObject("balance") == null ? 0.0 : rs.getDouble("balance");
    u.setBalance(balance);
    
    return u;
    }
    }

    // Hàm đăng nhập
    public User login(String usernameOrEmail, String password) {
        String sql = "SELECT * FROM users WHERE (username = ? OR email = ?) AND password = ?";

        List<User> list = jdbcTemplate.query(
                sql,
                new UserMapper(),
                usernameOrEmail,
                usernameOrEmail,
                password
        );

        return list.isEmpty() ? null : list.get(0);
    }

    // Lấy user theo ID
    public User findUserById(int userId) {
        String sql = "SELECT * FROM users WHERE user_id = ?";
        List<User> list = jdbcTemplate.query(sql, new UserMapper(), userId);
        return list.isEmpty() ? null : list.get(0);
    }

    // Update số dư
    public void updateBalance(int userId, double newBalance) {
        String sql = "UPDATE users SET balance = ? WHERE user_id = ?";
        jdbcTemplate.update(sql, newBalance, userId);
    }


    
    
    public User findByUsernameOrEmail(String usernameOrEmail) {
    String sql = "SELECT * FROM users WHERE username = ? OR email = ?";
    List<User> list = jdbcTemplate.query(sql, new UserMapper(), usernameOrEmail, usernameOrEmail);

    return list.isEmpty() ? null : list.get(0);
    }

}