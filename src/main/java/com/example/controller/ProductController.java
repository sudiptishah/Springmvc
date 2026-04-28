package com.example.controller;

import com.example.dto.ProductDTO;
import com.example.service.ProductService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.util.*;

@Controller
@RequestMapping("/products")
public class ProductController {

    @Autowired
    private ProductService productService;

    // ================= SHOW FORM =================
    @GetMapping("/add")
    public String showProductForm(HttpSession session) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        return "productForm";
    }

    // ================= WEB FORM SUBMIT =================
    @PostMapping("/add")
    public String addProduct(
            @RequestParam("name") String name,
            @RequestParam("description") String description,
            @RequestParam("price") Double price,
            @RequestParam(value = "offers", required = false) String offers,
            @RequestParam("otherDetails") String otherDetails,
            @RequestParam("image") MultipartFile image,
            HttpServletRequest request,
            Model model) {

        try {
            String imagePath = saveImage(image, request);

            ProductDTO product = new ProductDTO(
                    null, name, description, price,
                    offers, imagePath, otherDetails
            );

            productService.addProduct(product);

            return "redirect:/products/list";

        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
            return "productForm";
        }
    }

    // ================= API ADD PRODUCT (FIXED) =================
    @PostMapping(
            value = "/api/add",
            consumes = MediaType.MULTIPART_FORM_DATA_VALUE
    )
    @ResponseBody
    public ResponseEntity<?> addProductApi(
            @RequestParam("name") String name,
            @RequestParam("description") String description,
            @RequestParam("price") Double price,
            @RequestParam(value = "offers", required = false) String offers,
            @RequestParam("otherDetails") String otherDetails,
            @RequestParam("image") MultipartFile image,
            HttpServletRequest request) {

        Map<String, Object> response = new HashMap<>();

        try {
            String imagePath = saveImage(image, request);

            ProductDTO product = new ProductDTO(
                    null, name, description, price,
                    offers, imagePath, otherDetails
            );

            productService.addProduct(product);

            response.put("status", "success");
            response.put("message", "Product added");

            return ResponseEntity.ok(response);

        } catch (Exception e) {
            response.put("status", "error");
            response.put("message", e.getMessage());
            return ResponseEntity.badRequest().body(response);
        }
    }

    // ================= GET ALL PRODUCTS (FIX FOR 404) =================
    @GetMapping("/api")
    @ResponseBody
    public List<ProductDTO> getAllProducts() {
        return productService.getAllProducts();
    }

    // ================= SUMMARY =================
    @GetMapping("/summary")
    public String summary(@RequestParam("id") Long id, Model model) {
        model.addAttribute("product", productService.getProductById(id));
        return "productSummary";
    }

    // ================= LIST PAGE =================
    @GetMapping("/list")
    public String list(Model model) {
        model.addAttribute("products", productService.getAllProducts());
        return "productSummary";
    }

    // ================= IMAGE UPLOAD METHOD =================
    private String saveImage(MultipartFile image, HttpServletRequest request) throws Exception {
        if (image == null || image.isEmpty()) return null;

        String uploadDir = request.getServletContext().getRealPath("/uploads/");
        File dir = new File(uploadDir);
        if (!dir.exists()) dir.mkdirs();

        String filename = UUID.randomUUID() + "_" + image.getOriginalFilename();
        File file = new File(dir, filename);
        image.transferTo(file);

        return filename;
    }
}