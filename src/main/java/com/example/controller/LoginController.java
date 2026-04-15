package com.example.controller;

import com.example.dto.UserDTO;
import com.example.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

// This class is disabled to prevent ambiguous mapping conflicts with UserController.
// @Controller
// @RequestMapping("/login")
public class LoginController {

    @Autowired
    private UserService userService;

    // SHOW LOGIN PAGE
    @GetMapping
    public String showForm() {
        return "Login";
    }

    // Login logic is now handled in UserController.java
    // Removed old handleLogin method here to prevent compilation errors and redundant logic.
}