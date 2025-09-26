package com.katara.foodapp.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.*;
import java.math.BigDecimal;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class RestaurantDto {
    private Long id;
    private String name;
    private String description;
    private String imageUrl;

    // ليظهر في JSON باسم isOpen
    @JsonProperty("isOpen")
    private boolean isOpen;

    private BigDecimal deliveryFee;
    private BigDecimal minOrder;
}
