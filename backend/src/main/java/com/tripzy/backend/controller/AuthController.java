package com.tripzy.backend.controller;

import com.tripzy.backend.model.User;
import com.tripzy.backend.repository.UserRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.Map;

@RestController
@RequestMapping("/api/auth")
@CrossOrigin(origins = "*")
public class AuthController {
    private final UserRepository userRepository;

    public AuthController(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Map<String, String> body) {
        String email = body.get("email");
        String password = body.get("password");

        return userRepository.findByEmail(email)
            .filter(u -> u.getPasswordHash().equals(password))
            .map(u -> ResponseEntity.ok(Map.of(
                "userId", u.getUserId(),
                "name", u.getName(),
                "email", u.getEmail(),
                "role", u.getRole().name()
            )))
            .orElse(ResponseEntity.status(401).body(Map.of("error", "Invalid email or password")));
    }

    @PostMapping("/register")
    public ResponseEntity<?> register(@RequestBody User user) {
        if (userRepository.findByEmail(user.getEmail()).isPresent()) {
            return ResponseEntity.badRequest().body(Map.of("error", "Email already registered"));
        }
        if (user.getRole() == null) {
            user.setRole(User.Role.TOURIST);
        }
        User saved = userRepository.save(user);
        return ResponseEntity.ok(Map.of(
            "userId", saved.getUserId(),
            "name", saved.getName(),
            "email", saved.getEmail(),
            "role", saved.getRole().name()
        ));
    }
}