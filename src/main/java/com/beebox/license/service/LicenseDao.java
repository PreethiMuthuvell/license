package com.beebox.license.service;

import java.util.List;
import java.util.Map;

import org.json.simple.JSONArray;

import com.beebox.license.entity.License;

public interface LicenseDao {

    int saveOrUpdate(License c);

    List<License> findAll();

    License findLicenseById(String id);

    JSONArray getCompanyId();

    JSONArray getSellerId();

    JSONArray getProductId();

    List<License> findAllByLicense(String individualSearch);

    Map<String, Long>  getRecords();

    Long countExpiredLicenses(List<License> licenses);
    long countExpiredSoonLicenses(List<License> licenses, int thresholdDays);


//    int deleteCompany();
}