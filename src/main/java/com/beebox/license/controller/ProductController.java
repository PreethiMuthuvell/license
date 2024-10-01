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
        model.setViewName("addProduct");
        return model;
    }

    @GetMapping(value = "/viewProduct")
    public ModelAndView goIndex() {
        ModelAndView productModel = new ModelAndView();
        List<Product> product = productDao.findAll();
        productModel.addObject("listProduct", product);
        productModel.setViewName("addProduct");
        return productModel;
    }

    @GetMapping(value = "/productUpdate/{id}")
    public String updateProduct(Model model, @PathVariable("id") int id) {
        Product product = productDao.findProductById(id);
        model.addAttribute("product", product);
        return "editProduct";
    }

    @DeleteMapping(value = "/productDelete/{id}")
    public ResponseEntity<Integer> deleteProduct(@PathVariable("id") int id) {
        int deleteCount = productDao.deleteProduct(id);
        if (deleteCount > 0) {
            return ResponseEntity.ok(deleteCount);
        } else {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(deleteCount);
        }
    }
    @GetMapping("/checkProductCode")
    public ResponseEntity<Boolean> checkProductrCodeExists(@RequestParam("code") String code) {
        System.out.println("Received phone number for checking: " + code);
        boolean codeExists = productDao.isCodeExists(code);
        return ResponseEntity.ok(codeExists); // Return true if GST exists, false otherwise
    }


}
