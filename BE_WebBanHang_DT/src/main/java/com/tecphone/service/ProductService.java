package com.tecphone.service;

import com.tecphone.dao.ProductDAO;
import com.tecphone.entity.Product;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class ProductService {

    @Autowired
    private ProductDAO productDAO;

    public List<Product> getAllProducts() {
        return productDAO.getAllProducts();
    }

    public Product getProductById(int id) {
        return productDAO.getProductById(id);
    }

    public List<Product> getProductsByBrand(String brand) {
        return productDAO.getProductsByBrand(brand);
    }

    public List<Product> searchProducts(String keyword) {
        return productDAO.search(keyword);
    }
}
