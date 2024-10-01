package com.beebox.license.service;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.beebox.license.entity.Product;

public class ProductRowMapper implements RowMapper<Product> {

    public Product mapRow(ResultSet rs, int rowNum) throws SQLException {
        Product product = new Product();
        product.setId(rs.getString("id"));
        product.setName(rs.getString("name"));
        product.setCode(rs.getString("code"));
        product.setProductStatus(rs.getString("status"));
        product.setProductSold(rs.getString("productSold"));
        return product;
    }

}
