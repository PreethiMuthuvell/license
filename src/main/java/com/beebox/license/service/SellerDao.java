package com.beebox.license.service;

import java.util.List;

import com.beebox.license.entity.Company;
import com.beebox.license.entity.Seller;

public interface SellerDao {

    int saveOrUpdate(Seller c);

    List<Seller> findAll();

    Seller findSellerById(int id);

    int deleteSeller(int id);

    List<Seller> findAllSeller(String sellerName);

    List<Seller> getAllSellers();

    boolean isPhoneExists1(String phone);

    boolean isGstExists(String gstin);

    boolean isCodeExists(String code);

    boolean isPhoneExists(String phone);
}