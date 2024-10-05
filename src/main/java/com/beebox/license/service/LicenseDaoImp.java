package com.beebox.license.service;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.beebox.license.entity.UserLimits;
import com.google.common.collect.Table;
import org.json.simple.JSONArray;
import org.json.simple.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataAccessException;
import org.springframework.dao.EmptyResultDataAccessException;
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
        String sqlInsert = "INSERT INTO license (essential_id, company_id, productcode, sellercode, userlimit, validdays, expirydate, activatefrom,  status, ent_by, ent_date,baluserlimit ) VALUES ( ?,?, ?, ?, ?, ?, ?, ?, ?, ?,now(),? );";
        String sqlUpdate = "UPDATE license SET essential_id=?, company_id =?, productcode =?, sellercode =?, userlimit =?, validdays =?, expirydate=?, activatefrom=?, status =?, mod_by =?, mod_date =now(),baluserlimit=? WHERE id =?";
        int counter = 0;
        try {
            if (e.getId() != null) {
                int lcount = jdbcTemplate.queryForObject("select count(*) from userlimits where licensekey='" + e.getKey() + "'", Integer.class);
                int balUserLimit = Integer.parseInt(e.getUserLimit()) - lcount;
                counter = jdbcTemplate.update(sqlUpdate, new Object[]{e.getKey(), e.getCompanyId(), e.getProductCode(), e.getSellerCode(), e.getUserLimit(), e.getValidDays(), Utills.expiryDate(e.getValidDays(), e.getActivateFrom()), e.getActivateFrom(), e.getLicenseStatus(), "admin",balUserLimit, e.getId()});
            } else {
                counter = jdbcTemplate.update(sqlInsert, new Object[]{e.getKey(), e.getCompanyId(), e.getProductCode(), e.getSellerCode(), e.getUserLimit(), e.getValidDays(), Utills.expiryDate(e.getValidDays(), e.getActivateFrom()), e.getActivateFrom(), e.getLicenseStatus(), "admin",e.getUserLimit()});
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return counter;
    }

    @Override
    public List<License> findAll() {
        String sql = "SELECT l.id, l.essential_id, l.company_id, l.productcode,l.expirydate, l.sellercode, l.userlimit, \n" +
                "       l.validdays, l.activatefrom, l.status, l.ent_by, l.ent_date, l.mod_by, l.mod_date,l.baluserlimit,\n" +
                "       (SELECT COUNT(*) FROM userlimits ul WHERE ul.licensekey = l.essential_id) AS used_users,\n" +
                "       IF(l.activatefrom IS NULL, NULL, DATEDIFF( STR_TO_DATE(l.expirydate, '%d-%m-%Y'),CURDATE())) AS days_passed\n" +
                "FROM license l;\n" +
                "\n";
        List<License> license = jdbcTemplate.query(sql, new RowMapper<License>() {
            @Override
            public License mapRow(ResultSet rs, int rowNum) throws SQLException {
                License license = new License();
                license.setId(rs.getString("id"));
                license.setKey(rs.getString("essential_id"));
                license.setExpirydate(rs.getString("expirydate"));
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
                LocalDate currentDate = LocalDate.now();
                String activateFromStr = rs.getString("activatefrom");
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy");
                LocalDate activateFromDate = LocalDate.parse(activateFromStr, formatter);
                if (currentDate.isAfter(activateFromDate))
                    license.setBalanceDays(rs.getString("days_passed"));
                else
                    license.setBalanceDays(rs.getString("validdays"));

                license.setBalanceUserLimit(rs.getString("baluserlimit"));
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
                System.out.println(rs.getString("company_id"));
                license.setCompanyId(rs.getString("company_id"));
                System.out.println(rs.getString("productcode"));
                license.setProductCode(rs.getString("productcode"));
                System.out.println(rs.getString("sellercode"));
                license.setSellerCode(rs.getString("sellercode"));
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


    @SuppressWarnings("unchecked")
    @Override
    public JSONArray getCompanyId() {
        return jdbcTemplate.query("select * from company where status='Active'", new ResultSetExtractor<JSONArray>() {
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
        return jdbcTemplate.query("select * from product where status='Active'", new ResultSetExtractor<JSONArray>() {
            @Override
            public JSONArray extractData(ResultSet rs) throws SQLException, DataAccessException {
                JSONArray jsonarray = new JSONArray();
                while (rs.next()) {
                    JSONObject jsonobject = new JSONObject();
                    jsonobject.put("productId", rs.getString("id"));
                    jsonobject.put("productName", rs.getString("name"));
                    jsonobject.put("productCode", rs.getString("code"));
                    jsonarray.add(jsonobject);
                }
                return jsonarray;
            }
        });
    }

    @SuppressWarnings("unchecked")
    @Override
    public JSONArray getSellerId() {
        return jdbcTemplate.query("select * from seller where status='Active'", new ResultSetExtractor<JSONArray>() {
            @Override
            public JSONArray extractData(ResultSet rs) throws SQLException, DataAccessException {
                JSONArray jsonarray = new JSONArray();
                while (rs.next()) {
                    JSONObject jsonobject = new JSONObject();
                    jsonobject.put("sellerId", rs.getString("id"));
                    jsonobject.put("sellerName", rs.getString("name"));
                    jsonobject.put("sellerCode", rs.getString("code"));
                    jsonarray.add(jsonobject);
                }
                return jsonarray;
            }
        });
    }

    @Override
    public List<License> findAllByLicense(String individualSearch) {
        String sql = "SELECT l.id, l.essential_id, l.company_id, l.productcode,l.expirydate, l.sellercode, l.userlimit, \n" +
                "       l.validdays, l.activatefrom, l.status, l.ent_by, l.ent_date, l.mod_by, l.mod_date,l.baluserlimit,\n" +
                "       (SELECT COUNT(*) FROM userlimits ul WHERE ul.licensekey = l.essential_id) AS used_users,\n" +
                "       IF(l.activatefrom IS NULL, NULL, DATEDIFF( STR_TO_DATE(l.expirydate, '%d-%m-%Y'),CURDATE())) AS days_passed\n" +
                "FROM license l where " + individualSearch ;
//                "SELECT id,essential_id,company_id,productcode,sellercode,userlimit,validdays,activatefrom,status,ent_by,ent_date,mod_by,mod_date,expirydate FROM license where " + individualSearch + "";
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
                license.setExpirydate(rs.getString("expirydate"));
                LocalDate currentDate = LocalDate.now();
                String activateFromStr = rs.getString("activatefrom");
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy");
                LocalDate activateFromDate = LocalDate.parse(activateFromStr, formatter);
                if (currentDate.isAfter(activateFromDate))
                    license.setBalanceDays(rs.getString("days_passed"));
                else
                    license.setBalanceDays(rs.getString("validdays"));

                license.setBalanceUserLimit(rs.getString("baluserlimit"));
                return license;
            }
        });

    }

    @Override
    public Map<String, Long> getRecords() {
        List<License> licenses = findAll();
        long expiredRecordsCount = countExpiredLicenses(licenses);
        int thresholdDays = 30;
        long expiredSoonRecordsCount = countExpiredSoonLicenses(licenses, thresholdDays);

        Map<String, Long> response = new HashMap<>();
        response.put("totalRecords", (long) licenses.size());
        response.put("expiredRecordsCount", expiredRecordsCount);
        response.put("expiredSoonRecordsCount", expiredSoonRecordsCount);
        return response;
    }

//    @Override
//    public int deleteCompany() {
//        String sql = "DELETE FROM warrant.license ";
//        int count=jdbcTemplate.update(sql);
//        return count;
//    }


    public long countExpiredLicenses(List<License> licenses) {
        return licenses.stream()
                .filter(license -> {
                    int balanceValidDays = Integer.parseInt(license.getBalanceDays().toString());
                    return balanceValidDays <= 0;
                })
                .count();
    }

    public long countExpiredSoonLicenses(List<License> licenses, int thresholdDays) {
        return licenses.stream()
                .filter(license -> {
                    int balanceValidDays = Integer.parseInt(license.getBalanceDays().toString());
                    return balanceValidDays > 0 && balanceValidDays < thresholdDays;
                })
                .count();
    }


    public String getCompanyName(String id) {
        try {
            String name = jdbcTemplate.queryForObject(
                    "select name from company where id = ?",
                    new Object[]{id},
                    String.class
            );
            return name;
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    public String getProductName(String code) {
        try {
            String name = (String) jdbcTemplate.queryForObject("select name from product where code='" + code + "'", String.class);
            return name;
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    public String getSellerName(String code) {
        try{
        String name = (String) jdbcTemplate.queryForObject("select name from seller where code='" + code + "'", String.class);
        return name;
       } catch(
      EmptyResultDataAccessException e)
      {
        return null;
      }
}
}