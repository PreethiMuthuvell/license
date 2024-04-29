package com.beebox.license.service;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.beebox.license.entity.Company;

public class CompanyRowMapper implements RowMapper<Company> {

    @Override
    public Company mapRow(ResultSet rs, int rowNum) throws SQLException {
        Company company = new Company();
        company.setId(rs.getString("id"));
        company.setName(rs.getString("name"));
        company.setCode(rs.getString("code"));
        company.setMobile(rs.getString("mobile"));
        company.setMobile1(rs.getString("mobile1"));
        company.setAddress(rs.getString("address"));
        company.setCity(rs.getString("city"));
        company.setPincode(rs.getString("pincode"));
        company.setState(rs.getString("state"));
        company.setEmailId(rs.getString("emailid"));
        company.setPanno(rs.getString("panno"));
        company.setTanno(rs.getString("tanno"));
        company.setGstin(rs.getString("gstin"));
        company.setUserName(rs.getString("username"));
        company.setUserContact(rs.getString("usercontact"));
        company.setStatusc(rs.getString("status"));
        return company;
    }

}
