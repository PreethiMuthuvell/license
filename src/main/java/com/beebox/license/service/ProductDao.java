package com.beebox.license.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.beebox.license.entity.Product;

@Service
public interface ProductDao {

    int saveOrUpdate(Product e);

    List<Product> findAll();

    Product findProductById(int id);

    void deleteProduct(int id);

    List<Product> findAllProduct(String productName);

	
}