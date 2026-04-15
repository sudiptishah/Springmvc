package com.example.controller;

import com.example.security.JwtUtil;
import com.example.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

/**
 * Handles user registration, login, and logout.
 * Stores the logged-in username and JWT token in the HTTP session.
 * See AUTHENTICATION_DOCUMENTATION.md for full details.
 */
@Controller
public class UserController {

    private static final Logger logger = LoggerFactory.getLogger(UserController.class);

    @Autowired
    private UserService userService;

    @Autowired
    private JwtUtil jwtUtil;

    // ==================== API REGISTER (JSON Form Submit) ====================

    @PostMapping("/api/users")
    @org.springframework.web.bind.annotation.ResponseBody
    public org.springframework.http.ResponseEntity<?> registerUserApi(@org.springframework.web.bind.annotation.RequestBody java.util.Map<String, String> data) {
        try {
            String username = data.get("name") != null ? data.get("name").trim() : null;
            String password = data.get("password");
            String email = data.get("email") != null ? data.get("email").trim() : null;

            java.util.Map<String, Object> response = new java.util.HashMap<>();
            if (username == null || username.isBlank() || password == null || password.isBlank() || email == null || email.isBlank()) {
                response.put("status", "error");
                response.put("message", "Validation error: essential fields are missing.");
                return org.springframework.http.ResponseEntity.badRequest().body(response);
            }

            if (userService.registerUser(username, password, email)) {
                response.put("status", "success");
                return org.springframework.http.ResponseEntity.ok(response);
            } else {
                response.put("status", "error");
                response.put("message", "Username already exists. Please choose another.");
                return org.springframework.http.ResponseEntity.badRequest().body(response);
            }
        } catch (Exception e) {
            java.util.Map<String, Object> errorRes = new java.util.HashMap<>();
            errorRes.put("status", "error");
            errorRes.put("message", "Server error: " + e.getMessage());
            return org.springframework.http.ResponseEntity.status(500).body(errorRes);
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
            // Generate a JWT token and store it in the session so that the
            // employee form's JavaScript fetch() can send it in the Authorization
            // header when calling JWT-protected API endpoints like /api/register.
            String token = jwtUtil.generateToken(username);
            session.setAttribute("jwtToken", token);
            return "redirect:/register";
        }

        model.addAttribute("errorMessage", "Invalid username or password.");
        return "login";
    }

    // ==================== REGISTER (User Account) ====================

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

        model.addAttribute("error", "Username already exists. Please choose another.");
        return "signup";
    }

    // ==================== LOGOUT ====================

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login?loggedOut=true";
    }
}
