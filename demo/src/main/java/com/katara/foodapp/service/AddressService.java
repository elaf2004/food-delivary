package com.katara.foodapp.service;

import com.katara.foodapp.domain.Address;
import com.katara.foodapp.domain.User;
import com.katara.foodapp.dto.AddressCreateReq;
import com.katara.foodapp.repo.AddressRepo;
import com.katara.foodapp.repo.UserRepo;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.OffsetDateTime;
import java.util.List;

@Service @RequiredArgsConstructor
public class AddressService {
    private final AddressRepo addressRepo;
    private final UserRepo userRepo;

    public Address create(Long userId, AddressCreateReq r) {
        User u = userRepo.findById(userId).orElseThrow();
        Address a = new Address();
        a.setUser(u);
        a.setLabel(r.getLabel());
        a.setLine1(r.getLine1());
        a.setLine2(r.getLine2());
        a.setCity(r.getCity());
        a.setLatitude(r.getLatitude());
        a.setLongitude(r.getLongitude());
        a.setIsDefault(Boolean.TRUE.equals(r.getIsDefault()));
        a.setCreatedAt(OffsetDateTime.now());
        if (Boolean.TRUE.equals(r.getIsDefault())) {
            // ألغِ الافتراض السابق
            addressRepo.findByUserId(userId).forEach(ad -> {
                if (Boolean.TRUE.equals(ad.getIsDefault())) { ad.setIsDefault(false); }
            });
        }
        return addressRepo.save(a);
    }

    public List<Address> list(Long userId) { return addressRepo.findByUserId(userId); }
}
