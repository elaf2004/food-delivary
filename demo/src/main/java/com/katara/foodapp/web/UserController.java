package com.katara.foodapp.web;

import com.katara.foodapp.domain.User;
import com.katara.foodapp.dto.AddressCreateReq;
import com.katara.foodapp.service.AddressService;
import com.katara.foodapp.repo.UserRepo;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

@RestController @RequestMapping("/api/me") @RequiredArgsConstructor
public class UserController {
    private final UserRepo userRepo;
    private final AddressService addressService;

    @GetMapping
    public User me(@AuthenticationPrincipal UserDetails principal) {
        var u = userRepo.findByEmail(principal.getUsername()).orElseThrow();
        // مبدئيًا نرجّع الكيان كما هو. لاحقًا نستخدم DTO.
        return u;
    }

    @PostMapping("/addresses")
    public Object addAddress(@AuthenticationPrincipal UserDetails principal,
                             @RequestBody @Valid AddressCreateReq req) {
        var u = userRepo.findByEmail(principal.getUsername()).orElseThrow();
        return addressService.create(u.getId(), req);
    }

    @GetMapping("/addresses")
    public Object listAddresses(@AuthenticationPrincipal UserDetails principal) {
        var u = userRepo.findByEmail(principal.getUsername()).orElseThrow();
        return addressService.list(u.getId());
    }
}
