package com.beebox.license.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.beebox.license.entity.Product;

@Repository
public class ProductDaoImp implements ProductDao {

    @Autowired
    JdbcTemplate jdbcTemplate;

    @Override
    public int saveOrUpdate(Product e) {
        String sqlInsert = "INSERT INTO product ( name, code, status, ent_by, ent_date ) VALUES ( ?, ?, ?, ?, now());";
        String sqlUpdate = "UPDATE product SET name =?, code =?, status =?, mod_by =?, mod_date =now() WHERE id =?";
        int counter = 0;
        try {
            if (e.getId() != null) {
                counter = jdbcTemplate.update(sqlUpdate, new Object[] { e.getName(), e.getCode(), e.getProductStatus(), "admin", e.getId() });
            } else {
                counter = jdbcTemplate.update(sqlInsert, new Object[] { e.getName(), e.getCode(), e.getProductStatus(), "admin" });
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return counter;
    }

    @Override
    public List<Product> findAll() {
        String sql = "SELECT id, name, code, status, ent_by, ent_date, mod_by, mod_date FROM product";
        List<Product> product = jdbcTemplate.query(sql, new ProductRowMapper());
        return product;
    }

    @Override
    public Product findProductById(int id) {
        String sql = "SELECT id, name, code, status, ent_by, ent_date, mod_by, mod_date FROM product where id =?";
        Product product = (Product) jdbcTemplate.queryForObject(sql, new ProductRowMapper(), id);
        return product;
    }

    @Override
    public int deleteProduct(int id) {
        String sql = "DELETE FROM product  WHERE id = ?";
        int count=jdbcTemplate.update(sql, id);
        return count;
    }

    @Override
    public List<Product> findAllProduct(String productName) {
        String sql = "SELECT id, name, code, status, ent_by, ent_date, mod_by, mod_date FROM product where name='" + productName + "'";
        List<Product> product = jdbcTemplate.query(sql, new ProductRowMapper());
        return product;
    }

}