package com.example.service;

import java.util.ArrayList;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import com.example.dao.UserDAO;
import com.example.dto.UserDTO;
import com.example.model.User;

@Service
public class UserService {

    private static final Logger logger = LoggerFactory.getLogger(UserService.class);

    private final UserDAO userDAO;

    public UserService(UserDAO userDAO) {
        this.userDAO = userDAO;
    }

    public User registerUser(String name, String email, String address, String contactNumber, String password) {
        logger.info("Registering new user: name={}, email={}", name, email);

        if (userDAO.findByEmail(email) != null) {
            throw new IllegalArgumentException("An account with this email already exists.");
        }

        UserDTO dto = new UserDTO(name, email, address, contactNumber != null ? contactNumber : "", password);
        UserDTO saved = userDAO.save(dto);

        logger.info("User registered successfully with id: {}", saved.getId());
        return toUser(saved);
    }

    public List<User> getAllUsers() {
        List<UserDTO> dtos = userDAO.findAll();
        List<User> users = new ArrayList<>();
        for (UserDTO dto : dtos) {
            users.add(toUser(dto));
        }
        return users;
    }

    public User getUserById(Long id) {
        UserDTO dto = userDAO.findById(id);
        if (dto == null) {
            return null;
        }
        return toUser(dto);
    }

    public User getUserByEmail(String email) {
        UserDTO dto = userDAO.findByEmail(email);
        if (dto == null) {
            return null;
        }
        return toUser(dto);
    }

    public User updateUser(Long id, User updated) {
        UserDTO dto = new UserDTO(
            updated.getName(),
            updated.getEmail(),
            updated.getAddress(),
            updated.getContactNumber() != null ? updated.getContactNumber() : "",
            updated.getPassword()
        );
        UserDTO result = userDAO.update(id, dto);
        if (result == null) {
            return null;
        }
        return toUser(result);
    }

    public boolean deleteUser(Long id) {
        return userDAO.delete(id);
    }

    private User toUser(UserDTO dto) {
        User u = new User(dto.getName(), dto.getEmail(), dto.getAddress(), dto.getContactNumber(), dto.getPassword());
        u.setId(dto.getId());
        return u;
    }
}