package com.tecphone.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class TestDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public int testConnection() {
        return jdbcTemplate.queryForObject("SELECT 1", Integer.class);
    }
}
