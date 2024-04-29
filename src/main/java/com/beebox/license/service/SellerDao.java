package com.beebox.license.service;

import java.util.List;

import com.beebox.license.entity.Seller;

public interface SellerDao {

    int saveOrUpdate(Seller c);

    List<Seller> findAll();

    Seller findSellerById(int id);

    void deleteSeller(int id);

    List<Seller> findAllSeller(String sellerName);

}