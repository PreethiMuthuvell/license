package com.beebox.license.controller;

import java.io.IOException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import com.beebox.license.entity.Seller;
import com.beebox.license.service.SellerDao;
import org.springframework.web.servlet.view.RedirectView;

@Controller
public class SellerController {

    @Autowired
    SellerDao sellerDao;

    @PostMapping(value = "/addSeller")
    public ModelAndView addSeller(@ModelAttribute Seller c, ModelAndView model) {
        sellerDao.saveOrUpdate(c);
        List<Seller> seller = sellerDao.findAll();
        model.addObject("listSeller", seller);
        model.setViewName("viewSeller");
        return model;
    }

    @PostMapping(value = "/searchSeller")
    public ModelAndView findMemberByMutiple(@RequestParam("sellerName") String sellerName, ModelAndView model) throws IOException {
        List<Seller> seller = sellerDao.findAllSeller(sellerName);
        model.addObject("listSeller", seller);
        model.addObject("selectedSellerCode", sellerName);
        model.setViewName("viewSeller");
        return model;
    }

    @GetMapping(value = "/viewSeller")
    public ModelAndView goIndex() {
        ModelAndView sellerModel = new ModelAndView();
        List<Seller> seller = sellerDao.findAll();
        sellerModel.addObject("listSeller", seller);
        sellerModel.setViewName("viewSeller");
        return sellerModel;
    }

    @GetMapping(value = "/sellerUpdate/{id}")
    public String updateSeller(Model model, @PathVariable("id") int id) {
        Seller seller = sellerDao.findSellerById(id);
        model.addAttribute("seller", seller);
        return "editSeller";
    }

//    @DeleteMapping(value = "/deleteSeller/{id}")
//    public RedirectView deleteSeller(@PathVariable("id") int id) {
//        sellerDao.deleteSeller(id);
//        return new RedirectView("/viewSeller");
//    }
@DeleteMapping(value = "/deleteSeller/{id}")
public ResponseEntity<Integer> deleteSeller(@PathVariable("id") int id) {
    int deleteCount = sellerDao.deleteSeller(id);
    if (deleteCount > 0) {
        return ResponseEntity.ok(deleteCount);
    } else {
        return ResponseEntity.status(HttpStatus.NOT_FOUND).body(deleteCount);
    }
}
    @GetMapping("/checkSellerphone")
    public ResponseEntity<Boolean> checkSellerPhoneExists(@RequestParam("phone") String phone) {
        System.out.println("Received phone number for checking: " + phone);
        boolean phoneExists = sellerDao.isPhoneExists(phone);
        System.out.println("Phone exists: " + phoneExists);
        return ResponseEntity.ok(phoneExists); // Return true if phone exists, false otherwise
    }
    @GetMapping("/checkSellerphone1")
    public ResponseEntity<Boolean> checkSellerPhone1Exists(@RequestParam("phone") String phone) {
        System.out.println("Received phone number for checking: " + phone);
        boolean phoneExists = sellerDao.isPhoneExists1(phone);
        System.out.println("Phone exists: " + phoneExists);
        return ResponseEntity.ok(phoneExists); // Return true if phone exists, false otherwise
    }
    @GetMapping("/checkSellerGst")
    public ResponseEntity<Boolean> checkSellerGstExists(@RequestParam("gstin") String gstin) {
        boolean gstExists = sellerDao.isGstExists(gstin);
        return ResponseEntity.ok(gstExists); // Return true if GST exists, false otherwise
    }
    @GetMapping("/checkSellercode")
    public ResponseEntity<Boolean> checkSellerCodeExists(@RequestParam("code") String code) {
        System.out.println("Received phone number for checking: " + code);
        boolean codeExists = sellerDao.isCodeExists(code);
        return ResponseEntity.ok(codeExists); // Return true if GST exists, false otherwise
    }

}