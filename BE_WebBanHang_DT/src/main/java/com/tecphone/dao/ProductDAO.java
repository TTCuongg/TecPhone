package com.tecphone.dao;

import com.tecphone.entity.Product;
import com.tecphone.mapper.ProductMapper;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class ProductDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // Lấy tất cả sản phẩm
    public List<Product> getAllProducts() {
        String sql = "SELECT * FROM products ORDER BY product_id DESC";
        return jdbcTemplate.query(sql, new ProductMapper());
    }

    // Lấy sản phẩm theo ID
    public Product getProductById(int id) {
        String sql = "SELECT * FROM products WHERE product_id = ?";
        List<Product> list = jdbcTemplate.query(sql, new ProductMapper(), id);

        return list.isEmpty() ? null : list.get(0);
    }

    // Lấy sản phẩm theo thương hiệu
    public List<Product> getProductsByBrand(String brand) {
        String sql = "SELECT * FROM products WHERE brand = ?";
        return jdbcTemplate.query(sql, new ProductMapper(), brand);
    }

    // Search sản phẩm
    public List<Product> search(String keyword) {
        String sql = "SELECT * FROM products WHERE name LIKE ?";
        return jdbcTemplate.query(sql, new ProductMapper(), "%" + keyword + "%");
    }
}
