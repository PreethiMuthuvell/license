package com.beebox.license.controller;

import java.io.IOException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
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

    @GetMapping(value = "/deleteSeller/{id}")
    public RedirectView deleteSeller(@PathVariable("id") int id) {
        sellerDao.deleteSeller(id);
        return new RedirectView("/viewSeller");

    }
}