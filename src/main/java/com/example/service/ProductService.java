package com.example.service;

import com.example.dao.ProductDAO;
import com.example.dto.ProductDTO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class ProductService {
    @Autowired
    private ProductDAO productDAO;

    public ProductDTO addProduct(ProductDTO product) {
        return productDAO.save(product);
    }

    public List<ProductDTO> getAllProducts() {
        return productDAO.findAll();
    }

    public ProductDTO getProductById(Long id) {
        return productDAO.findById(id);
    }
}
