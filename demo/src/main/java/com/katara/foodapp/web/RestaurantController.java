package com.katara.foodapp.web;

import com.katara.foodapp.domain.Restaurant;
import com.katara.foodapp.dto.MenuItemDto;
import com.katara.foodapp.dto.RestaurantDto;
import com.katara.foodapp.repo.MenuItemRepo;
import com.katara.foodapp.repo.RestaurantRepo;
import lombok.RequiredArgsConstructor;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/restaurants")
@RequiredArgsConstructor
public class RestaurantController {
    private final RestaurantRepo restaurants;
    private final MenuItemRepo menuItems;

    // ===== Restaurant mapper =====
    private static RestaurantDto toDto(Restaurant r) {
        return new RestaurantDto(
                r.getId(),
                r.getName(),
                r.getDescription(),
                r.getImageUrl(),
                Boolean.TRUE.equals(r.getOpen()),
                r.getDeliveryFee(),
                r.getMinOrder()
        );
    }

    // ===== Restaurants list =====
    @GetMapping
    @Transactional(readOnly = true)
    public List<RestaurantDto> list() {
        return restaurants.findAll().stream()
                .map(RestaurantController::toDto)
                .toList();
    }

    // ===== Single restaurant =====
    @GetMapping("{id}")
    @Transactional(readOnly = true)
    public RestaurantDto getOne(@PathVariable Long id) {
        var r = restaurants.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Restaurant not found"));
        return toDto(r);
    }

    // ===== Menu for a specific restaurant =====
    @GetMapping("{id}/menu")
    @Transactional(readOnly = true)
    public List<MenuItemDto> menu(@PathVariable Long id) {
        return menuItems.findAvailableByRestaurantIdWithCategory(id)
                .stream()
                .map(MenuItemDto::from)
                .toList();
    }

    // ===== All available items (optional search ?q=) =====
    @GetMapping("/menu")
    @Transactional(readOnly = true)
    public List<MenuItemDto> allMenu(@RequestParam(name = "q", required = false) String q) {
        var items = (q == null || q.isBlank())
                ? menuItems.findAllAvailableWithCategory()
                : menuItems.searchAvailableWithCategory(q.trim().toLowerCase());

        return items.stream()
                .map(MenuItemDto::from)
                .toList();
    }
}
