package com.beebox.license.service;

import java.util.List;

import com.beebox.license.entity.Company;

public interface CompanyDao {

    int saveOrUpdate(Company e);

    List<Company> findAll();

    Company findCompanyById(int id);

    int  deleteCompany(int id);

    List<Company> findAllByCompany(String individualSearch);


    List<Company> getAllCompanies();

    Long findActive();

    boolean isPhoneExists(String phone);

    boolean isGstExists(String gst);

    boolean isCodeExists(String code);

    boolean isPhoneExists1(String phone);

    boolean isPanExists(String pan);

    Long findActive(String company);
}