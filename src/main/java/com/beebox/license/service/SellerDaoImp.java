package com.beebox.license.service;

import java.util.Collections;
import java.util.List;

import com.beebox.license.entity.Company;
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
        String sql = "SELECT id, name, code, mobile, mobile1, gstin, address, city, status, ent_by, ent_date, mod_by, mod_date,(SELECT COUNT(*) FROM license li WHERE li.sellercode = code) AS sellerSold FROM seller";
        List<Seller> seller = jdbcTemplate.query(sql, new SellerRowMapper());
        return seller;
    }

    @Override
    public Seller findSellerById(int id) {
        String sql = "SELECT id, name, code, mobile, mobile1, gstin, address, city, status, ent_by, ent_date, mod_by, mod_date,(SELECT COUNT(*) FROM license li WHERE li.sellercode = code) AS sellerSold FROM seller where id =?";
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
        String sql = "SELECT id, name, code, mobile, mobile1, gstin, address, city, status, ent_by, ent_date, mod_by, mod_date,(SELECT COUNT(*) FROM license li WHERE li.sellercode = code) AS sellerSold FROM seller where name ='" + sellerName + "'";
        List<Seller> seller = jdbcTemplate.query(sql, new SellerRowMapper());
        return seller;
    }

    @Override
    public List<Seller> getAllSellers() {
        String sql = "SELECT * , (SELECT COUNT(*) FROM license li WHERE li.productCode = code) AS sellerSold FROM seller";
        List<Seller> sellerList = jdbcTemplate.query(sql, new SellerRowMapper());
        return sellerList;
    }

    @Override
    public boolean isPhoneExists1(String mobile1) {
        String sql = "SELECT COUNT(*) FROM warrant.seller WHERE mobile1 = ?";
        Integer count = jdbcTemplate.queryForObject(sql, new Object[]{mobile1}, Integer.class);
        return count != null && count > 0;
    }

    @Override
    public boolean isGstExists(String gstin) {
        String sql = "SELECT COUNT(*) FROM warrant.seller WHERE gstin = ?";
        Integer count = jdbcTemplate.queryForObject(sql, new Object[]{gstin}, Integer.class);
        return count != null && count > 0;
    }

    @Override
    public boolean isCodeExists(String code) {
        String sql = "SELECT COUNT(*) FROM warrant.seller WHERE code = ?";
        Integer count = jdbcTemplate.queryForObject(sql, new Object[]{code}, Integer.class);
        return count != null && count > 0;
    }

    @Override
    public boolean isPhoneExists(String mobile) {
        String sql = "SELECT COUNT(*) FROM warrant.seller WHERE mobile = ?";
        Integer count = jdbcTemplate.queryForObject(sql, new Object[]{mobile}, Integer.class);
        return count != null && count > 0;
    }

}