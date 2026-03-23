package com.example.controller;

import com.example.model.UserForm;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class UserController {

    @GetMapping("/userRegister")
    public String showRegisterForm(Model model) {

        model.addAttribute("user", new UserForm());
        return "userRegistration";
    }

    @PostMapping("/userRegister")
    public String processRegistration(@ModelAttribute("user") UserForm user, Model model) {

        model.addAttribute("user", user);
        return "userSummary";
    }
}