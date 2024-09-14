package com.beebox.license.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.beebox.license.entity.Seller;

@Repository
public class SellerDaoImp implements SellerDao {

    @Autowired
    JdbcTemplate jdbcTemplate;

    @Override
    public int saveOrUpdate(Seller e) {
        String sqlInsert = "INSERT INTO seller ( name, code, mobile, mobile1, gstin, address, city, status, ent_by, ent_date ) VALUES ( ?, ?, ?, ?, ?, ?, ?, ?, ?, now() );";
        String sqlUpdate = "UPDATE seller SET name =?, code =?, mobile =?, mobile1 =?, gstin =?, address =?, city =?, status =?, mod_by =?, mod_date =now() WHERE id =?";
        int counter = 0;
        try {
            if (e.getId() != null) {
                counter = jdbcTemplate.update(sqlUpdate, new Object[] { e.getName(), e.getCode(), e.getMobile(), e.getMobile1(), e.getGstin(), e.getAddress(), e.getCity(), e.getSellerStatus(), "admin", e.getId() });
            } else {
                counter = jdbcTemplate.update(sqlInsert, new Object[] { e.getName(), e.getCode(), e.getMobile(), e.getMobile1(), e.getGstin(), e.getAddress(), e.getCity(), e.getSellerStatus(), "admin" });
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return counter;
    }

    @Override
    public List<Seller> findAll() {
        String sql = "SELECT id, name, code, mobile, mobile1, gstin, address, city, status, ent_by, ent_date, mod_by, mod_date FROM seller";
        List<Seller> seller = jdbcTemplate.query(sql, new SellerRowMapper());
        return seller;
    }

    @Override
    public Seller findSellerById(int id) {
        String sql = "SELECT id, name, code, mobile, mobile1, gstin, address, city, status, ent_by, ent_date, mod_by, mod_date FROM seller where id =?";
        Seller seller = (Seller) jdbcTemplate.queryForObject(sql, new SellerRowMapper(), id);
        return seller;
    }

    @Override
    public int deleteSeller(int id) {
//        String sql = "DELETE FROM seller WHERE id='" + id + "'";
//        jdbcTemplate.update(sql);
        String sql = "DELETE FROM seller WHERE id = ?";
        int count=jdbcTemplate.update(sql, id);
        return count;
    }

    @Override
    public List<Seller> findAllSeller(String sellerName) {
        String sql = "SELECT id, name, code, mobile, mobile1, gstin, address, city, status, ent_by, ent_date, mod_by, mod_date FROM seller where name ='" + sellerName + "'";
        List<Seller> seller = jdbcTemplate.query(sql, new SellerRowMapper());
        return seller;
    }

}