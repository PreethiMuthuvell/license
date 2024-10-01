package com.beebox.license.service;

import java.util.List;

import com.beebox.license.entity.Company;
import org.springframework.stereotype.Service;

import com.beebox.license.entity.Product;

@Service
public interface ProductDao {

    int saveOrUpdate(Product e);

    List<Product> findAll();

    Product findProductById(int id);

    int deleteProduct(int id);

    List<Product> getAllProducts();

    boolean isCodeExists(String code);
}