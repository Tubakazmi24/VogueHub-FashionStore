package com.ecommerce.util;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;
import java.util.List;

public class VerifyData {
    public static void main(String[] args) {
        ProductDAO dao = new ProductDAO();
        List<Product> products = dao.getAllProducts();
        
        System.out.println("Total Products in Database: " + products.size());
        System.out.println("-------------------------------------------");
        for (Product p : products) {
            System.out.println("ID: " + p.getId() + " | Name: " + p.getName() + " | Image: " + p.getImageUrl());
        }
        System.out.println("-------------------------------------------");
    }
}
