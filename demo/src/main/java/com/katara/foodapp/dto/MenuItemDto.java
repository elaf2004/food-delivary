package com.katara.foodapp.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.katara.foodapp.domain.MenuItem;
import lombok.*;

import java.math.BigDecimal;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class MenuItemDto {
    private Long id;
    private String name;
    private String description;
    private BigDecimal price;

    @JsonProperty("isAvailable")   // يحافظ على اسم الحقل في JSON
    private Boolean isAvailable;

    private Long categoryId;
    private String categoryName;
    private String imageUrl;

    // Factory مريحة للتحويل من الـEntity إلى DTO
    public static MenuItemDto from(MenuItem mi) {
        return MenuItemDto.builder()
                .id(mi.getId())
                .name(mi.getName())
                .description(mi.getDescription())
                .price(mi.getPrice())
                .isAvailable(Boolean.TRUE.equals(mi.getAvailable()))
                .categoryId(mi.getCategory() != null ? mi.getCategory().getId() : null)
                .categoryName(mi.getCategory() != null ? mi.getCategory().getName() : null)
                .imageUrl(mi.getImageUrl())
                .build();
    }
}
