package com.beebox.license.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.beebox.license.entity.*;
import com.beebox.license.service.*;
import com.google.common.collect.Table;
import org.json.simple.JSONArray;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import org.springframework.web.servlet.view.RedirectView;

import javax.servlet.http.HttpServletResponse;

@Controller
public class LicenseController {

    @Autowired
    LicenseDao licenseDao;
    @Autowired
    UserLimitsDao userLimitsDao;
    @Autowired
    CompanyDao companyDao;
    @Autowired
    ProductDao productDao;
    @Autowired
    SellerDao sellerDao;

    @PostMapping(value = "/addLicense")
    public ModelAndView addLicense(@ModelAttribute License c, ModelAndView model) {
        licenseDao.saveOrUpdate(c);
        List<License> license = licenseDao.findAll();
        model.addObject("listLicense", license);
        model.setViewName("viewLicenses");
        return model;
    }

    @GetMapping(value = "/viewLicense")
    public ModelAndView goIndex() {
        ModelAndView licenseModel = new ModelAndView();
        List<License> license = licenseDao.findAll();
        licenseModel.addObject("listLicense", license);
        licenseModel.setViewName("viewLicenses");
        return licenseModel;
    }

    @PostMapping(value = "/searchLicense")
    public ModelAndView findMemberByMutiple(@RequestParam("companyId") String companyId, @RequestParam("sellerCode") String sellerCode, @RequestParam("productCode") String productCode, ModelAndView model) throws IOException {
        List<String> addFilterData = new ArrayList<String>();
        if (companyId != null && companyId != "") {
            String companyIds = " company_id ='" + companyId + "'";
            addFilterData.add(companyIds);
        }
        if (sellerCode != null && sellerCode != "") {
            String sellerCodes = " sellercode='" + sellerCode + "'";
            addFilterData.add(sellerCodes);

        }
        if (productCode != null && productCode != "") {
            String productCodes = " productcode  ='" + productCode + "'";
            addFilterData.add(productCodes);
        }

        String individualSearch = "";
        if (addFilterData.size() == 1) {
            individualSearch = addFilterData.get(0);
        } else if (addFilterData.size() > 1) {
            for (int i = 0; i < addFilterData.size() - 1; i++) {
                individualSearch += addFilterData.get(i) + " or ";
            }
            individualSearch += addFilterData.get(addFilterData.size() - 1);
        }
        List<License> license = licenseDao.findAllByLicense(individualSearch);
        long expiredRecordsCount = licenseDao.countExpiredLicenses(license);
        int thresholdDays = 30;
        long expiredSoonRecordsCount = licenseDao.countExpiredSoonLicenses(license, thresholdDays);
        model.addObject("listLicense", license);
        model.addObject("expiredCount", expiredRecordsCount);
        model.addObject("expiredSoonCount", expiredSoonRecordsCount);
        model.addObject("listLicense", license);
        model.addObject("selectedCompanyId", companyId);
        model.addObject("selectedSellerCode", sellerCode);
        model.addObject("selectedProductCode", productCode);
        model.setViewName("viewLicenses");
        return model;
    }

    @GetMapping(value = "/licenseUpdate/{id}")
    public String updateLicense(Model model, @PathVariable("id") String id) {
        System.out.println("id is"+id);
        License license = licenseDao.findLicenseById(id);
        model.addAttribute("license", license);
        String licenseKey = license.getKey();
        List<UserLimits> userLimitsList = userLimitsDao.findAllUser(licenseKey);
        model.addAttribute("userLimitsList", userLimitsList);
        List<Company>  companyList = companyDao.getAllCompanies();
        model.addAttribute("companyList", companyList);
        List<Seller>  sellerList = sellerDao.getAllSellers();
        model.addAttribute("sellerList", sellerList);
        List<Product>  productList = productDao.getAllProducts();
        model.addAttribute("productList",productList );
        return "editLicense";
    }

    @GetMapping(value = "/getAllCompany")
    @ResponseBody
    public JSONArray getAllCompanyId() {
        return licenseDao.getCompanyId();
    }

    @GetMapping(value = "/getAllProduct")
    @ResponseBody
    public JSONArray getAllProductId() {
        return licenseDao.getProductId();
    }

    @GetMapping(value = "/getAllSeller")
    @ResponseBody
    public JSONArray getAllSellerId() {
        return licenseDao.getSellerId();
    }

    @PostMapping(value = "/generate")
    @ResponseBody
    public String getLicenseKey(@ModelAttribute License c, Model model) {
        final String id = Utills.createLicenseKey(c.getCompanyId(), c.getProductCode(), c.getUserLimit());
        c.setKey(id);
        model.addAttribute("license", c);
        return id;
    }
    @GetMapping("/records")
    @ResponseBody
    public Map<String, Long> getRecords() {
        Map<String, Long> response=licenseDao.getRecords();
        return response;
    }
//    @DeleteMapping(value = "/delete")
//    public ResponseEntity<Integer> deleteCompany() {
//        int deleteCount = licenseDao.deleteCompany();
//        if (deleteCount > 0) {
//            return ResponseEntity.ok(deleteCount);
//        } else {
//            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(deleteCount);
//        }
//    }
}
