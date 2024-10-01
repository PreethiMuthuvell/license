package com.beebox.license.service;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.beebox.license.entity.Seller;

public class SellerRowMapper implements RowMapper<Seller> {

    public Seller mapRow(ResultSet rs, int rowNum) throws SQLException {
        Seller seller = new Seller();
        seller.setId(rs.getString("id"));
        seller.setName(rs.getString("name"));
        seller.setCode(rs.getString("code"));
        seller.setMobile(rs.getString("mobile"));
        seller.setMobile1(rs.getString("mobile1"));
        seller.setAddress(rs.getString("address"));
        seller.setCity(rs.getString("city"));
        seller.setSellerStatus(rs.getString("status"));
        seller.setGstin(rs.getString("gstin"));
        seller.setSellerSold(rs.getString("sellerSold"));
        return seller;
    }
}
