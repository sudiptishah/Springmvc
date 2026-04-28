package com.example.dao;

import com.example.dto.ProductDTO;
import java.util.List;

public interface ProductDAO {
    ProductDTO save(ProductDTO product);

    List<ProductDTO> findAll();

    ProductDTO findById(Long id);
}
