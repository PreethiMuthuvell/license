package com.beebox.license.service;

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
        String sql = "SELECT id, name, code, mobile, mobile1, address, city, pincode, state, emailid, panno, tanno, gstin, username, usercontact, status, ent_by, ent_date, mod_by, mod_date FROM warrant.company where " + individualSearch + "";
        List<Company> company = jdbcTemplate.query(sql, new CompanyRowMapper());
        return company;
    }


}