package com.example.dao;

import com.example.dto.ProductDTO;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

@Repository
public class ProductDAOImpl implements ProductDAO {
    private final JdbcTemplate jdbcTemplate;

    private final RowMapper<ProductDTO> rowMapper = (rs, rowNum) -> new ProductDTO(
            rs.getLong("id"), rs.getString("name"), rs.getString("description"),
            rs.getDouble("price"), rs.getString("offers"), rs.getString("image_path"), rs.getString("other_details"));

    public ProductDAOImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        jdbcTemplate.execute(
                "CREATE TABLE IF NOT EXISTS products (" +
                        "id BIGINT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(255) NOT NULL, description VARCHAR(1024), "
                        +
                        "price DOUBLE NOT NULL, offers VARCHAR(255), image_path VARCHAR(512), other_details VARCHAR(1024))");
    }

    @Override
    public ProductDTO save(ProductDTO product) {
        String sql = "INSERT INTO products (name, description, price, offers, image_path, other_details) VALUES (?, ?, ?, ?, ?, ?)";
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, product.getName());
            ps.setString(2, product.getDescription());
            ps.setDouble(3, product.getPrice());
            ps.setString(4, product.getOffers());
            ps.setString(5, product.getImagePath());
            ps.setString(6, product.getOtherDetails());
            return ps;
        }, keyHolder);
        product.setId(keyHolder.getKey().longValue());
        return product;
    }

    @Override
    public List<ProductDTO> findAll() {
        return jdbcTemplate.query("SELECT * FROM products", rowMapper);
    }

    @Override
    public ProductDTO findById(Long id) {
        List<ProductDTO> results = jdbcTemplate.query("SELECT * FROM products WHERE id = ?", rowMapper, id);
        return results.isEmpty() ? null : results.get(0);
    }
}
