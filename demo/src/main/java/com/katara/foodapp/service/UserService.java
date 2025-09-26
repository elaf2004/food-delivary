package com.katara.foodapp.service;

import com.katara.foodapp.domain.User;
import com.katara.foodapp.dto.RegisterRequest;
import com.katara.foodapp.repo.UserRepo;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import java.time.OffsetDateTime;

@Service @RequiredArgsConstructor
public class UserService {
    private final UserRepo userRepo;
    private final BCryptPasswordEncoder encoder;

    public User register(RegisterRequest r) {
        userRepo.findByEmail(r.getEmail()).ifPresent(u -> { throw new RuntimeException("Email already used"); });
        userRepo.findByPhone(r.getPhone()).ifPresent(u -> { throw new RuntimeException("Phone already used"); });

        var u = new User();
        u.setFullName(r.getFullName());
        u.setEmail(r.getEmail());
        u.setPhone(r.getPhone());
        u.setPasswordHash(encoder.encode(r.getPassword()));
        u.setCreatedAt(OffsetDateTime.now());
        u.setIsActive(true);
        return userRepo.save(u);
    }
}
