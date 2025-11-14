package com.beebox.license.service;

import java.util.Collections;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.beebox.license.entity.Company;

@Repository
public class CompanyDaoImp implements CompanyDao {

    @Autowired
    JdbcTemplate jdbcTemplate;

    @Override
    public int saveOrUpdate(Company e) {
        String sqlInsert = "INSERT INTO company ( name, code, mobile, mobile1, address, city, pincode, state, emailid, panno, tanno, gstin, username, usercontact, status, ent_by, ent_date) VALUES ( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, now() );";
        String sqlUpdate = "UPDATE company SET name =?, code =?, mobile =?, mobile1 =?, address =?, city =?, pincode =?, state =?, emailid =?, panno =?, tanno =?, gstin =?, username =?, usercontact =?, status =?, mod_by =?, mod_date =now() WHERE id =?";
        int counter = 0;
        try {
            if (e.getId() != null) {
                counter = jdbcTemplate.update(sqlUpdate, new Object[] { e.getName(), e.getCode(), e.getMobile(), e.getMobile1(), e.getAddress(), e.getCity(), e.getPincode(), e.getState(), e.getEmailId(), e.getPanno(), e.getTanno(), e.getGstin(), e.getUserName(), e.getUserContact(), e.getStatusc(), "admin", e.getId() });
            } else {
                counter = jdbcTemplate.update(sqlInsert, new Object[] { e.getName(), e.getCode(), e.getMobile(), e.getMobile1(), e.getAddress(), e.getCity(), e.getPincode(), e.getState(), e.getEmailId(), e.getPanno(), e.getTanno(), e.getGstin(), e.getUserName(), e.getUserContact(), e.getStatusc(), "admin" });
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return counter;

    }

    @Override
    public List<Company> findAll() {
        String sql = "SELECT id, name, code, mobile, mobile1, address, city, pincode, state, emailid, panno, tanno, gstin, username, usercontact, status, ent_by, ent_date, mod_by, mod_date FROM warrant.company";
        List<Company> company = jdbcTemplate.query(sql, new CompanyRowMapper());
        return company;
    }

    @Override
    public Company findCompanyById(int id) {
        String sql = "SELECT id, name, code, mobile, mobile1, address, city, pincode, state, emailid, panno, tanno, gstin, username, usercontact, status, ent_by, ent_date, mod_by, mod_date FROM warrant.company where id =?";
        Company company = jdbcTemplate.queryForObject(sql, new CompanyRowMapper(), id);
        return company;
    }

    @Override
    public int deleteCompany(int id) {
        String sql = "DELETE FROM warrant.company WHERE id = ?";
        int count=jdbcTemplate.update(sql, id);
        return count;
    }


    @Override
    public List<Company> findAllByCompany(String individualSearch) {

        String sql = "SELECT id, name, code, mobile, mobile1, address, city, pincode, state, emailid, panno, tanno, gstin, username, usercontact, status, ent_by, ent_date, mod_by, mod_date FROM warrant.company";
        if (individualSearch == null || individualSearch.trim().isEmpty()) {
            return Collections.emptyList();
        }
        sql += " WHERE " + individualSearch;
        return jdbcTemplate.query(sql, new CompanyRowMapper());
    }

    @Override
    public List<Company> getAllCompanies() {
        String sql = "SELECT * FROM warrant.company";
        List<Company> companyList = jdbcTemplate.query(sql, new CompanyRowMapper());
        return companyList;
    }

    @Override
    public Long findActive() {
        return jdbcTemplate.queryForObject("SELECT COUNT(*) FROM warrant.company WHERE status = 'Active'", Long.class);
    }

    @Override
    public boolean isPhoneExists(String mobile) {
        String sql = "SELECT COUNT(*) FROM warrant.company WHERE mobile = ?";
        Integer count = jdbcTemplate.queryForObject(sql, new Object[]{mobile}, Integer.class);
        return count != null && count > 0;
    }

    @Override
    public boolean isGstExists(String gstin) {
        String sql = "SELECT COUNT(*) FROM warrant.company WHERE gstin = ?";
        Integer count = jdbcTemplate.queryForObject(sql, new Object[]{gstin}, Integer.class);
        return count != null && count > 0;
    }

    @Override
    public boolean isCodeExists(String code) {
        String sql = "SELECT COUNT(*) FROM warrant.company WHERE code = ?";
        Integer count = jdbcTemplate.queryForObject(sql, new Object[]{code}, Integer.class);
        return count != null && count > 0;
    }

    @Override
    public boolean isPhoneExists1(String mobile1) {
        String sql = "SELECT COUNT(*) FROM warrant.company WHERE mobile1 = ?";
        Integer count = jdbcTemplate.queryForObject(sql, new Object[]{mobile1}, Integer.class);
        return count != null && count > 0;
    }

    @Override
    public boolean isPanExists(String panno) {
        String sql = "SELECT COUNT(*) FROM warrant.company WHERE panno = ?";
        Integer count = jdbcTemplate.queryForObject(sql, new Object[]{panno}, Integer.class);
        return count != null && count > 0;
    }

    @Override
    public Long findActive(String filter) {
        String sql = "SELECT COUNT(*) FROM warrant.company WHERE status = 'Active'";
        if (!filter.isEmpty()) {
            sql += " AND " + filter;
        }
        return jdbcTemplate.queryForObject(sql, Long.class);
    }
}