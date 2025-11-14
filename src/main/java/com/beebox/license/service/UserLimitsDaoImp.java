package com.beebox.license.service;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataAccessException;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.ResultSetExtractor;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.beebox.license.entity.UserLimits;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestBody;

import static java.time.LocalTime.now;

@Repository
public class UserLimitsDaoImp implements UserLimitsDao {

    @Autowired
    JdbcTemplate jdbcTemplate;

    @Override
    public UserLimits register(UserLimits userLimitReq) {
        if (invalidKey(userLimitReq)) {
            String sql = "SELECT id, essential_id, company_id, productcode, sellercode, userlimit,baluserlimit, validdays, expirydate, activatefrom, status, ent_by, ent_date, mod_by, mod_date from license where essential_id='" + userLimitReq.getLicenseKey() + "'";
            return jdbcTemplate.query(sql, new ResultSetExtractor<UserLimits>() {
                @Override
                public UserLimits extractData(ResultSet rs) throws SQLException, DataAccessException {
                    UserLimits userLimit = new UserLimits();
                    if (rs.next()) {
                        if (!productValid((rs.getString("productcode")),userLimitReq.getProductCode())) {
                            userLimit = new UserLimits();
                            userLimit.setCode(424);
                            userLimit.setMessage("Product Invalid");
                            return userLimit;
                        }
                        if (keyExpired(rs.getString("expirydate"))) {
                            userLimit = new UserLimits();
                            userLimit.setCode(423);
                            userLimit.setMessage("Licence Key Expired");
                            return userLimit;
                        }
                        if (!licenseExceeded(rs.getString("essential_id"), rs.getInt("userlimit"))) {
                            String sql = "INSERT INTO userlimits ( licensekey, motherbordid, harddriveid, networkid, machinename, macaddressid, status, ent_by, ent_date ) VALUES ( ?, ?, ?, ?, ?, ?, ?, ?, NOW() );";
                            int counter = jdbcTemplate.update(sql, new Object[] { rs.getString("essential_id"), userLimitReq.getMotherbordId(), userLimitReq.getHarddriveId(), userLimitReq.getMacAddressId(), userLimitReq.getMachineName(), userLimitReq.getMacAddressId(), "Active", "admin" });
                            if (counter == 0) {
                                userLimit = new UserLimits();
                                userLimit.setCode(500);
                                userLimit.setMessage("Please connect support team");
                                return userLimit;
                            }
                            sql = "UPDATE license SET baluserlimit =?, status =?, mod_by =?, mod_date =? WHERE id =?";
                            counter = jdbcTemplate.update(sql, new Object[] { rs.getInt("baluserlimit") - 1, "Active", "admin",new Date(),rs.getString("id") });
                        } else {
                            userLimit = new UserLimits();
                            userLimit.setCode(422);
                            userLimit.setMessage("Licence Exceeded");
                            return userLimit;
                        }
                        userLimit.setCompanyId(rs.getString("company_id"));
                        userLimit.setProductCode(rs.getString("productcode"));
                        userLimit.setExpiryDate(rs.getString("expirydate"));
                        userLimit.setCode(201);
                        userLimit.setMessage("Licence Successfully Activated. !!");
                        System.out.println("Licence Successfully Activated. !!");
                        return userLimit;
                    }
                    return userLimit;
                }
            });
        } else {
            UserLimits userLimitResponse = new UserLimits();
            userLimitResponse.setCode(400);
            userLimitResponse.setMessage("Invalid Licence key");
            return userLimitResponse;
        }
    }

    private boolean productValid(String productcode, String productCode1) {
        return productcode.equals(productCode1);
    }

    @Override
    public UserLimits login(UserLimits userLimitReq) {
        String sql = "SELECT l.essential_id, ul.licensekey, l.company_id, l.productcode, l.sellercode, l.userlimit, l.validdays, l.expirydate, l.activatefrom FROM userlimits ul INNER JOIN license l ON ul.licensekey = l.essential_id where ul.motherbordid='" + userLimitReq.getMotherbordId() + "' or ul.harddriveid ='" + userLimitReq.getHarddriveId() + "' or ul.networkid ='" + userLimitReq.getNetworkId() + "' or machinename ='" + userLimitReq.getMachineName() + "' or ul.macaddressid='" + userLimitReq.getMacAddressId() + "'";
        return jdbcTemplate.query(sql, new ResultSetExtractor<UserLimits>() {
            @Override
            public UserLimits extractData(ResultSet rs) throws SQLException, DataAccessException {
                UserLimits userLimitResponse = new UserLimits();
                while (rs.next()) {
                    if (rs.getString("l.productcode").equals(userLimitReq.getProductCode())) {
                        if (keyExpired(rs.getString("l.expirydate"))) {
                            userLimitResponse = new UserLimits();
                            userLimitResponse.setCode(423);
                            userLimitResponse.setMessage("Licence Key Expired");
                            return userLimitResponse;
                        }
//                        if (licenseExceeded(rs.getString("ul.licensekey"), rs.getInt("l.userlimit"))) {
//                            userLimitResponse = new UserLimits();
//                            userLimitResponse.setCode(422);
//                            userLimitResponse.setMessage("Licence Exceeded");
//                            return userLimitResponse;
//                        }
                        userLimitResponse.setCompanyId(rs.getString("company_id"));
                        userLimitResponse.setProductCode(rs.getString("productcode"));
                        userLimitResponse.setExpiryDate(rs.getString("expirydate"));
                        userLimitResponse.setCode(200);
                        userLimitResponse.setKeyStatus("0");
                        userLimitResponse.setMessage("Licence Successfully Activated. !!");
                        return userLimitResponse;
                    }
                }
                return userLimitResponse;
            }
        });
    }

    private boolean invalidKey(UserLimits userLimits) {
        String sql = "SELECT COUNT(*) FROM license WHERE essential_id ='" + userLimits.getLicenseKey() + "'";
        int count = jdbcTemplate.queryForObject(sql, Integer.class);
        return count != 0;
    }

    private boolean licenseExceeded(String key, int count) {
        int lcount = jdbcTemplate.queryForObject("select count(*) from userlimits where licensekey='" + key + "'", Integer.class);
        return count <= lcount;
    }

    private boolean keyExpired(String expiryDate) {
        SimpleDateFormat sdfo = new SimpleDateFormat("dd-MM-yyyy");
        try {
            Date expirydate = sdfo.parse(expiryDate);
            Date date = new Date();
            Date todates = sdfo.parse(sdfo.format(date));
            return expirydate.compareTo(todates) == -1;
        } catch (ParseException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public List<UserLimits> findAllUser(String licenseKey) {
        String sql = "SELECT machinename, macaddressid, ent_date, status FROM userlimits WHERE licensekey = ?";
        List<UserLimits> userLimitsList = jdbcTemplate.query(sql, new RowMapper<UserLimits>() {
            @Override
            public UserLimits mapRow(ResultSet rs, int rowNum) throws SQLException {
                UserLimits userLimits = new UserLimits();
                userLimits.setMachineName(rs.getString("machinename"));
                userLimits.setMacAddressId(rs.getString("macaddressid"));
                userLimits.setEntDate(rs.getString("ent_date"));
                userLimits.setStatus(rs.getString("status"));
                return userLimits;
            }
        }, licenseKey);
        return userLimitsList;
    }

    @Override
    public String expiryDate(UserLimits userLimits) {
        String sql = "SELECT expirydate FROM license WHERE essential_id = '" + userLimits.getLicenseKey() + "'";
        try {
            // Debugging logs
            System.out.println("Executing SQL: " + sql);

            // Execute the query
            String expiryDate = jdbcTemplate.queryForObject(sql, String.class);

            // Return the fetched expiry date
            System.out.println("Expiry Date retrieved: " + expiryDate);
            return expiryDate;
        } catch (EmptyResultDataAccessException e) {
            // Handle case where no result is found
            System.err.println("No expiry date found for essential_id: " + userLimits.getLicenseKey());
            return null;
        } catch (Exception e) {
            // Handle any other exceptions
            System.err.println("Error fetching expiry date for essential_id: " + userLimits.getLicenseKey());
            e.printStackTrace();
            return null;
        }
    }
}