package com.beebox.license.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import com.beebox.license.entity.Company;
import com.beebox.license.service.CompanyDao;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.servlet.view.RedirectView;

@Controller
public class CompanyController {

    @Autowired
    CompanyDao companyDao;

    @PostMapping(value = "/addCompany")
    public ModelAndView addCompany(@ModelAttribute Company c, ModelAndView model) {
        companyDao.saveOrUpdate(c);
        List<Company> company = companyDao.findAll();
        model.addObject("listCompany", company);
        Long activeCompanyy = companyDao.findActive();
        model.addObject("activeCompany", activeCompanyy);
        model.setViewName("viewCompany");
        return model;
    }

    @PostMapping(value = "/searchCompany")
    public ModelAndView findMemberByMutiple(@RequestParam("companyName") String companyName, @RequestParam("customerMobileNo") String customerMobileNo, @RequestParam("customerName") String customerName, ModelAndView model) throws IOException {
        List<String> addFilterData = new ArrayList<String>();
        if (companyName != null && companyName != "") {
            String companyNames = " name ='" + companyName + "'";
            addFilterData.add(companyNames);
        }
        if (customerMobileNo != null && customerMobileNo != "") {
            String usercontact = " usercontact='" + customerMobileNo + "'";
            addFilterData.add(usercontact);

        }
        if (customerName != null && customerName != "") {
            String username = " username  ='" + customerName + "'";
            addFilterData.add(username);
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
        List<Company> company = companyDao.findAllByCompany(individualSearch);
        model.addObject("listCompany", company);
        model.addObject("selectedCompanyId", companyName);
        long activeCount = individualSearch.isEmpty() ?
                companyDao.findActive() :
                companyDao.findActive(individualSearch);
        model.addObject("activeCompany", activeCount);
        model.setViewName("viewCompany");
        return model;
    }

    @GetMapping(value = "/viewCompany")
    public ModelAndView goIndex() {
        ModelAndView companyModel = new ModelAndView();
        List<Company> company = companyDao.findAll();
        companyModel.addObject("listCompany", company);
        Long activeCompanyy = companyDao.findActive();
        companyModel.addObject("activeCompany", activeCompanyy);
        companyModel.setViewName("viewCompany");
        return companyModel;
    }

    @GetMapping(value = "/update/{id}")
    public String updateCompany(Model model, @PathVariable("id") int id) {
        Company company = companyDao.findCompanyById(id);
        model.addAttribute("company", company);
        return "editCompany";
    }

    @GetMapping("/checkphone")
    public ResponseEntity<Boolean> checkPhoneExists(@RequestParam("phone") String phone) {
        System.out.println("Received phone number for checking: " + phone);
        boolean phoneExists = companyDao.isPhoneExists(phone);
        System.out.println("Phone exists: " + phoneExists);
        return ResponseEntity.ok(phoneExists); // Return true if phone exists, false otherwise
    }
    @GetMapping("/checkphone1")
    public ResponseEntity<Boolean> checkPhone1Exists(@RequestParam("phone") String phone) {
        System.out.println("Received phone number for checking: " + phone);
        boolean phoneExists = companyDao.isPhoneExists1(phone);
        System.out.println("Phone exists: " + phoneExists);
        return ResponseEntity.ok(phoneExists); // Return true if phone exists, false otherwise
    }
    @GetMapping("/checkgst")
    public ResponseEntity<Boolean> checkGstExists(@RequestParam("gstin") String gstin) {
        boolean gstExists = companyDao.isGstExists(gstin);
        return ResponseEntity.ok(gstExists); // Return true if GST exists, false otherwise
    }
    @GetMapping("/checkcode")
    public ResponseEntity<Boolean> checkCodeExists(@RequestParam("code") String code) {
        System.out.println("Received phone number for checking: " + code);
        boolean codeExists = companyDao.isCodeExists(code);
        return ResponseEntity.ok(codeExists); // Return true if GST exists, false otherwise
    }
    @GetMapping("/checkpan")
    public ResponseEntity<Boolean> checkPanExists(@RequestParam("panno") String panno) {
        System.out.println("Received phone number for checking: " + panno);
        boolean codeExists = companyDao.isPanExists(panno);
        return ResponseEntity.ok(codeExists); // Return true if GST exists, false otherwise
    }

//    @DeleteMapping(value = "/delete/{id}")
//    public ResponseEntity<Integer> deleteCompany(@PathVariable("id") int id) {
//        int deleteCount = companyDao.deleteCompany(id);
//        if (deleteCount > 0) {
//            return ResponseEntity.ok(deleteCount);
//        } else {
//            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(deleteCount);
//        }
//    }

}
