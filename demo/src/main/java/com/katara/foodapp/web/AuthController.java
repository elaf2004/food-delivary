package com.katara.foodapp.web;

import com.katara.foodapp.dto.*;
import com.katara.foodapp.repo.UserRepo;
import com.katara.foodapp.security.JwtService;
import com.katara.foodapp.service.UserService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController @RequestMapping("/api/auth") @RequiredArgsConstructor
public class AuthController {
    private final UserService userService;
    private final AuthenticationManager am;
    private final JwtService jwt;
    private final UserRepo userRepo;

    @PostMapping("/register")
    public AuthResponse register(@RequestBody @Valid RegisterRequest req) {
        var u = userService.register(req);
        var token = jwt.generate(u.getEmail(), Map.of("uid", u.getId(), "name", u.getFullName()));
        return new AuthResponse(token, u.getId(), u.getFullName(), u.getEmail());
    }

    @PostMapping("/login")
    public AuthResponse login(@RequestBody @Valid LoginRequest req) {
        am.authenticate(new UsernamePasswordAuthenticationToken(req.getEmail(), req.getPassword()));
        var u = userRepo.findByEmail(req.getEmail()).orElseThrow();
        var token = jwt.generate(u.getEmail(), Map.of("uid", u.getId(), "name", u.getFullName()));
        return new AuthResponse(token, u.getId(), u.getFullName(), u.getEmail());
    }
}
