package com.beebox.license.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.beebox.license.entity.Product;
import com.beebox.license.service.ProductDao;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.servlet.ModelAndView;

import com.beebox.license.entity.User;
import com.beebox.license.service.UserDao;

@Controller
public class UtilController {

    @Autowired
    UserDao userDao;

    @Autowired
    ProductDao productDao;

    @RequestMapping(value = "/", method = RequestMethod.GET)
    public ModelAndView goIndex() {
        ModelAndView indexModel = new ModelAndView();
        indexModel.setViewName("login");
        return indexModel;
    }

    @GetMapping(value = "/logout")
    public ModelAndView logout(ModelAndView model, HttpServletRequest request) throws ServletException, IOException {
        HttpSession httpSession = request.getSession();
        httpSession.invalidate();
        model.setViewName("login");
        return model;
    }

    @RequestMapping(value = "/welcome", method = RequestMethod.POST)
    public ModelAndView login(@ModelAttribute User user, ModelAndView model, HttpServletRequest request, HttpServletResponse response, HttpSession session) throws ServletException, IOException {
        if (userDao.login(user)) {
            model.setViewName("index");
        } else {
            model.setViewName("login");
        }
        return model;
    }

    @RequestMapping("/addCompanys")
    public String addCompanys(Model model) {
        return "addCompany";
    }

    @RequestMapping("/addProducts")
    public ModelAndView addProducts(Model model) {
        ModelAndView productModel = new ModelAndView();
        List<Product> product = productDao.findAll();
        productModel.addObject("listProduct", product);
        productModel.setViewName("addProduct");
        return productModel;
    }

    @RequestMapping("/addSellers")
    public String addSeller(Model model) {
        return "addSeller";
    }
    
    @RequestMapping("/addLicenses")
    public String addLicense(Model model) {
        return "addLicense";
    }

}
