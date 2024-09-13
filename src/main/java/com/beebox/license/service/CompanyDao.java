package com.beebox.license.service;

import java.util.List;

import com.beebox.license.entity.Company;

public interface CompanyDao {

    int saveOrUpdate(Company e);

    List<Company> findAll();

    Company findCompanyById(int id);

//    void deleteCompany(int id);

    List<Company> findAllByCompany(String individualSearch);



    void deleteCompanyByCode(String code);
}