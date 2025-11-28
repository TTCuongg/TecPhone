package com.tecphone.controller;

import com.tecphone.entity.Product;
import com.tecphone.service.ProductService;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class ProductController {

    @Autowired
    private ProductService productService;

    // Trang danh sách sản phẩm
    @GetMapping("/danhsachsanpham")
    public String productList(Model model) {

        List<Product> products = productService.getAllProducts();
        model.addAttribute("products", products);

        return "user/danhsachsanpham";  
    }

    // Trang chi tiết sản phẩm
    @GetMapping("/chitietsanpham/{id}")
    public String productDetail(@PathVariable("id") int id, Model model) {

        Product p = productService.getProductById(id);

        if (p == null) {
            return "redirect:/danhsachsanpham";  // nếu không có ID → quay lại danh sách
        }

        model.addAttribute("product", p);

        return "user/chitietsanpham";
    }

    // Search
    @GetMapping("/timkiem")
    public String search(@RequestParam("keyword") String keyword, Model model) {

        List<Product> list = productService.searchProducts(keyword);

        model.addAttribute("products", list);
        model.addAttribute("keyword", keyword);

        return "user/danhsachsanpham";
    }
}
