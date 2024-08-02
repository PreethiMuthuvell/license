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

import com.beebox.license.entity.Product;
import com.beebox.license.service.ProductDao;
import org.springframework.web.servlet.view.RedirectView;

@Controller
public class ProductController {

    @Autowired
    ProductDao productDao;

    @PostMapping(value = "/addProduct")
    public ModelAndView addProduct(@ModelAttribute Product c, ModelAndView model) {
        productDao.saveOrUpdate(c);
        List<Product> product = productDao.findAll();
        model.addObject("listProduct", product);
        model.setViewName("viewProduct");
        return model;
    }

    @GetMapping(value = "/viewProduct")
    public ModelAndView goIndex() {
        ModelAndView productModel = new ModelAndView();
        List<Product> product = productDao.findAll();
        productModel.addObject("listProduct", product);
        productModel.setViewName("viewProduct");
        return productModel;
    }

    @PostMapping(value = "/searchProduct")
    public ModelAndView findMemberByMutiple(@RequestParam("productName") String productName, ModelAndView model) throws IOException {
        List<Product> product = productDao.findAllProduct(productName);
        model.addObject("listProduct", product);
        model.setViewName("viewProduct");
        return model;
    }

    @GetMapping(value = "/productUpdate/{id}")
    public String updateProduct(Model model, @PathVariable("id") int id) {
        Product product = productDao.findProductById(id);
        model.addAttribute("product", product);
        return "editProduct";
    }

    @GetMapping(value = "/productDelete/{id}")
    public RedirectView deleteProduct(@PathVariable("id") int id) {
        productDao.deleteProduct(id);
        return new RedirectView("/viewProduct");
    }

}
