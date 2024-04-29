package com.beebox.license.service;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.json.simple.JSONArray;
import org.json.simple.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.ResultSetExtractor;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.beebox.license.controller.Utills;
import com.beebox.license.entity.License;

@Repository
public class LicenseDaoImp implements LicenseDao {

    @Autowired
    JdbcTemplate jdbcTemplate;

    @Override
    public int saveOrUpdate(License e) {
        String sqlInsert = "INSERT INTO license (essential_id, company_id, productcode, sellercode, userlimit, validdays, expirydate, activatefrom,  status, ent_by, ent_date ) VALUES ( ?, ?, ?, ?, ?, ?, ?, ?, ?, now() );";
        String sqlUpdate = "UPDATE license SET essential_id=?, company_id =?, productcode =?, sellercode =?, userlimit =?, validdays =?, expirydate=?, activatefrom=?, status =?, mod_by =?, mod_date =now() WHERE id =?";
        int counter = 0;
        try {
            if (e.getId() != null) {
                counter = jdbcTemplate.update(sqlUpdate, new Object[] { e.getCompanyId(), e.getProductCode(), e.getSellerCode(), e.getUserLimit(), e.getValidDays(), Utills.expiryDate(e.getValidDays(), e.getActivateFrom()), e.getActivateFrom(), e.getLicenseStatus(), "admin", e.getId() });
            } else {
                final String id = Utills.createLicenseKey(e.getCompanyId(), e.getProductCode(), e.getUserLimit());
                counter = jdbcTemplate.update(sqlInsert, new Object[] { id, e.getCompanyId(), e.getProductCode(), e.getSellerCode(), e.getUserLimit(), e.getValidDays(), Utills.expiryDate(e.getValidDays(), e.getActivateFrom()), e.getActivateFrom(), e.getLicenseStatus(), "admin" });
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return counter;
    }

    @Override
    public List<License> findAll() {
        String sql = "SELECT id,essential_id,company_id,productcode,sellercode,userlimit,validdays,activatefrom,status,ent_by,ent_date,mod_by,mod_date FROM license";
        List<License> license = jdbcTemplate.query(sql, new RowMapper<License>() {
            @Override
            public License mapRow(ResultSet rs, int rowNum) throws SQLException {
                License license = new License();
                license.setId(rs.getString("id"));
                license.setKey(rs.getString("essential_id"));
                license.setCompanyId(getCompanyName(rs.getString("company_id")));
                license.setProductCode(getProductName(rs.getString("productcode")));
                license.setSellerCode(getSellerName(rs.getString("sellercode")));
                license.setUserLimit(rs.getString("userlimit"));
                license.setValidDays(rs.getInt("validdays"));
                license.setActivateFrom(rs.getString("activatefrom"));
                license.setLicenseStatus(rs.getString("status"));
                license.setEntBy(rs.getString("ent_by"));
                license.setEntDate(rs.getString("ent_date"));
                license.setModBy(rs.getString("mod_by"));
                license.setModDate(rs.getString("mod_date"));
                return license;
            }
        });
        return license;
    }

    @Override
    public License findLicenseById(String id) {
        String sql = "SELECT id,essential_id,company_id,productcode,sellercode,userlimit,validdays,activatefrom,status,ent_by,ent_date,mod_by,mod_date FROM license where id ='" + id + "'";
        List<License> license = jdbcTemplate.query(sql, new RowMapper<License>() {
            @Override
            public License mapRow(ResultSet rs, int rowNum) throws SQLException {
                License license = new License();
                license.setId(rs.getString("id"));
                license.setKey(rs.getString("essential_id"));
                license.setCompanyId(getCompanyName(rs.getString("company_id")));
                license.setProductCode(getProductName(rs.getString("productcode")));
                license.setSellerCode(getSellerName(rs.getString("sellercode")));
                license.setUserLimit(rs.getString("userlimit"));
                license.setValidDays(rs.getInt("validdays"));
                license.setActivateFrom(rs.getString("activatefrom"));
                license.setLicenseStatus(rs.getString("status"));
                license.setEntBy(rs.getString("ent_by"));
                license.setEntDate(rs.getString("ent_date"));
                license.setModBy(rs.getString("mod_by"));
                license.setModDate(rs.getString("mod_date"));
                return license;
            }
        });
        return license.get(0);
    }

    @Override
    public void deleteLicense(String id) {
        String sql = "DELETE FROM license WHERE id='" + id + "'";
        jdbcTemplate.update(sql);
    }

    @SuppressWarnings("unchecked")
    @Override
    public JSONArray getCompanyId() {
        return jdbcTemplate.query("select * from company where status='Yes'", new ResultSetExtractor<JSONArray>() {
            @Override
            public JSONArray extractData(ResultSet rs) throws SQLException, DataAccessException {
                JSONArray jsonarray = new JSONArray();
                while (rs.next()) {
                    JSONObject jsonobject = new JSONObject();
                    jsonobject.put("companyId", rs.getString("id"));
                    jsonobject.put("companyName", rs.getString("name"));
                    jsonarray.add(jsonobject);
                }
                return jsonarray;
            }
        });
    }

    @SuppressWarnings("unchecked")
    @Override
    public JSONArray getProductId() {
        return jdbcTemplate.query("select * from product where status='Yes'", new ResultSetExtractor<JSONArray>() {
            @Override
            public JSONArray extractData(ResultSet rs) throws SQLException, DataAccessException {
                JSONArray jsonarray = new JSONArray();
                while (rs.next()) {
                    JSONObject jsonobject = new JSONObject();
                    jsonobject.put("productId", rs.getString("id"));
                    jsonobject.put("productName", rs.getString("name"));
                    jsonarray.add(jsonobject);
                }
                return jsonarray;
            }
        });
    }

    @SuppressWarnings("unchecked")
    @Override
    public JSONArray getSellerId() {
        return jdbcTemplate.query("select * from seller where status='Yes'", new ResultSetExtractor<JSONArray>() {
            @Override
            public JSONArray extractData(ResultSet rs) throws SQLException, DataAccessException {
                JSONArray jsonarray = new JSONArray();
                while (rs.next()) {
                    JSONObject jsonobject = new JSONObject();
                    jsonobject.put("sellerId", rs.getString("id"));
                    jsonobject.put("sellerName", rs.getString("name"));
                    jsonarray.add(jsonobject);
                }
                return jsonarray;
            }
        });
    }

    @Override
    public List<License> findAllByLicense(String individualSearch) {
        String sql = "SELECT id,essential_id,company_id,productcode,sellercode,userlimit,validdays,activatefrom,status,ent_by,ent_date,mod_by,mod_date FROM license where " + individualSearch + "";
        return jdbcTemplate.query(sql, new RowMapper<License>() {
            @Override
            public License mapRow(ResultSet rs, int rowNum) throws SQLException {
                License license = new License();
                license.setId(rs.getString("id"));
                license.setKey(rs.getString("essential_id"));
                license.setCompanyId(getCompanyName(rs.getString("company_id")));
                license.setProductCode(getProductName(rs.getString("productcode")));
                license.setSellerCode(getSellerName(rs.getString("sellercode")));
                license.setUserLimit(rs.getString("userlimit"));
                license.setValidDays(rs.getInt("validdays"));
                license.setActivateFrom(rs.getString("activatefrom"));
                license.setLicenseStatus(rs.getString("status"));
                license.setEntBy(rs.getString("ent_by"));
                license.setEntDate(rs.getString("ent_date"));
                license.setModBy(rs.getString("mod_by"));
                license.setModDate(rs.getString("mod_date"));
                return license;
            }
        });

    }

    public String getCompanyName(String id) {
        String name = jdbcTemplate.queryForObject("select name from company where id='" + id + "'", String.class);
        return name;
    }

    public String getProductName(String id) {
        String name = (String) jdbcTemplate.queryForObject("select name from product where id='" + id + "'", String.class);
        return name;
    }

    public String getSellerName(String id) {
        String name = (String) jdbcTemplate.queryForObject("select name from seller where id='" + id + "'", String.class);
        return name;
    }

}