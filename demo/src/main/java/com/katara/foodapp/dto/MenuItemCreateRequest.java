package com.katara.foodapp.dto;

import jakarta.validation.constraints.*;
import lombok.*;
import java.math.BigDecimal;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class MenuItemCreateRequest {
    @NotNull
    private Long restaurantId;

    private Long categoryId;

    @NotBlank @Size(min = 2, max = 160)
    private String name;

    @Size(max = 1000)
    private String description;

    @NotNull @DecimalMin("0.0")
    private BigDecimal price;

    private Boolean isAvailable = true;

    private String imageUrl;    // <— NEW

}
