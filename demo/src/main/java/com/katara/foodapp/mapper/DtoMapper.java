package com.katara.foodapp.mapper;

import com.katara.foodapp.domain.*;
import com.katara.foodapp.dto.*;

public final class DtoMapper {
    private DtoMapper() {}

    public static RestaurantDto toDto(Restaurant r) {
        if (r == null) return null;
        return RestaurantDto.builder()
                .id(r.getId())
                .name(r.getName())
                .description(r.getDescription())
                .isOpen(Boolean.TRUE.equals(r.getOpen()))
                .deliveryFee(r.getDeliveryFee())
                .imageUrl(r.getImageUrl())               // <—
                .minOrder(r.getMinOrder())
                .build();
    }

    public static CategoryDto toDto(Category c) {
        if (c == null) return null;
        return CategoryDto.builder()
                .id(c.getId())
                .name(c.getName())
                .build();
    }

    public static MenuItemDto toDto(MenuItem m) {
        if (m == null) return null;
        return MenuItemDto.builder()
                .id(m.getId())
                .name(m.getName())
                .description(m.getDescription())
                .price(m.getPrice())
                .isAvailable(Boolean.TRUE.equals(m.getAvailable()))
                .categoryId(m.getCategory() != null ? m.getCategory().getId() : null)
                .imageUrl(m.getImageUrl())               // <—
                .categoryName(m.getCategory() != null ? m.getCategory().getName() : null)
                .build();
    }
}
