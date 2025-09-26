package com.katara.foodapp.dto;

import jakarta.validation.constraints.Size;
import jakarta.validation.constraints.DecimalMin;
import lombok.*;
import java.math.BigDecimal;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class MenuItemUpdateRequest {
    private Long categoryId;

    @Size(min = 2, max = 160)
    private String name;

    @Size(max = 1000)
    private String description;

    @DecimalMin("0.0")
    private BigDecimal price;

    private Boolean isAvailable;

    private String imageUrl;    // <— NEW

}
