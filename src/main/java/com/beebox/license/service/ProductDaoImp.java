package com.beebox.license.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.beebox.license.entity.Product;

@Repository
public class ProductDaoImp implements ProductDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;  // Ensure this is properly initialized

    @Override
    public int saveOrUpdate(Product e) {
        String sqlInsert = "INSERT INTO product (name, code, status, ent_by, ent_date) VALUES (?, ?, ?, ?, now())";
        String sqlUpdate = "UPDATE product SET name = ?, code = ?, status = ?, mod_by = ?, mod_date = now() WHERE id = ?";
        int counter = 0;
        try {
            if (e.getId() != null) {
                counter = jdbcTemplate.update(sqlUpdate, e.getName(), e.getCode(), e.getProductStatus(), "admin", e.getId());
            } else {
                counter = jdbcTemplate.update(sqlInsert, e.getName(), e.getCode(), e.getProductStatus(), "admin");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return counter;
    }

    @Override
    public List<Product> findAll() {
        String sql = "SELECT id, name, code, status, ent_by, ent_date, mod_by, mod_date, (SELECT COUNT(*) FROM license li WHERE li.productCode = code) AS productSold FROM product";
        return jdbcTemplate.query(sql, new ProductRowMapper());
    }

    @Override
    public Product findProductById(int id) {
        String sql = "SELECT id, name, code, status, ent_by, ent_date, mod_by, mod_date, (SELECT COUNT(*) FROM license li WHERE li.productCode = code) AS productSold FROM product WHERE id = ?";
        return jdbcTemplate.queryForObject(sql, new ProductRowMapper(), id);
    }

    @Override
    public int deleteProduct(int id) {
        String sql = "DELETE FROM product WHERE id = ?";
        return jdbcTemplate.update(sql, id);
    }

    @Override
    public List<Product> getAllProducts() {
        String sql = "SELECT *, (SELECT COUNT(*) FROM license li WHERE li.productCode = code) AS productSold FROM product";
        return jdbcTemplate.query(sql, new ProductRowMapper());
    }

    @Override
    public boolean isCodeExists(String code) {
        String sql = "SELECT COUNT(*) FROM warrant.product WHERE code = ?";
        Integer count = jdbcTemplate.queryForObject(sql, new Object[]{code}, Integer.class);
        return count != null && count > 0;
    }
}
