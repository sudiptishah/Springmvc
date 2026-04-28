package com.example.controller;

import com.example.security.JwtUtil;
import com.example.service.UserService;
import jakarta.servlet.http.HttpSession;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;

import org.springframework.web.bind.annotation.*;
import org.springframework.http.ResponseEntity;

import java.util.HashMap;
import java.util.Map;

/**
 * Handles user registration, login, and logout.
 */
@Controller
public class UserController {

    private static final Logger logger = LoggerFactory.getLogger(UserController.class);

    @Autowired
    private UserService userService;

    @Autowired
    private JwtUtil jwtUtil;

    // ==================== API REGISTER (JSON) ====================

    @PostMapping("/api/users/register")
    @ResponseBody
    public ResponseEntity<?> registerUserApi(@RequestBody Map<String, String> data) {

        String username = data.get("name");
        String password = data.get("password");
        String email = data.get("email");

        Map<String, Object> response = new HashMap<>();

        // Validation
        if (username == null || username.isBlank() ||
            password == null || password.isBlank() ||
            email == null || email.isBlank()) {

            response.put("status", "error");
            response.put("message", "All fields are required.");
            return ResponseEntity.badRequest().body(response);
        }

        try {
            boolean isRegistered = userService.registerUser(username.trim(), password, email.trim());

            if (isRegistered) {
                response.put("status", "success");
                response.put("message", "User registered successfully.");
                return ResponseEntity.ok(response);
            } else {
                response.put("status", "error");
                response.put("message", "Username already exists.");
                return ResponseEntity.badRequest().body(response);
            }

        } catch (Exception e) {
            logger.error("Registration error: ", e);
            response.put("status", "error");
            response.put("message", "Server error.");
            return ResponseEntity.status(500).body(response);
        }
    }

    // ==================== LOGIN ====================

    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String login(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        if (userService.authenticate(username, password)) {

            session.setAttribute("loggedInUser", username);

            // Generate JWT token
            String token = jwtUtil.generateToken(username);
            session.setAttribute("jwtToken", token);

            return "redirect:/products/add";
        }

        model.addAttribute("errorMessage", "Invalid username or password.");
        return "login";
    }

    // ==================== SIGNUP PAGE ====================

    @GetMapping("/signup")
    public String showSignupPage() {
        return "signup";
    }

    @PostMapping("/signup")
    public String signup(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam("email") String email,
            Model model) {

        if (username.isBlank() || password.isBlank() || email.isBlank()) {
            model.addAttribute("error", "All fields are required.");
            return "signup";
        }

        if (password.length() < 6) {
            model.addAttribute("error", "Password must be at least 6 characters.");
            return "signup";
        }

        if (userService.registerUser(username, password, email)) {
            return "redirect:/login?registered=true";
        }

        model.addAttribute("error", "Username already exists.");
        return "signup";
    }

    // ==================== LOGOUT ====================

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login?loggedOut=true";
    }
}