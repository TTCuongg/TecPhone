package com.tecphone.controller;

import com.tecphone.dao.TestDAO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class TestController {

    @Autowired
    private TestDAO testDAO;

@GetMapping(value = "/api/test-sql", produces = "text/plain;charset=UTF-8")
    @ResponseBody
    public String testSQL() {
        try {
            int result = testDAO.testConnection();
            return "Kết nối MySQL thành công! Kết quả: " + result;
        } catch (Exception e) {
            return "Kết nối MySQL thất bại: " + e.getMessage();
        }
    }
}
