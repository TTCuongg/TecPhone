package com.tecphone.dao;


import com.tecphone.entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;


import java.sql.ResultSet;
import java.sql.SQLException;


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
return u;
}
}
}