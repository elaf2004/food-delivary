package com.katara.foodapp.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.*;
import lombok.*;
import java.math.BigDecimal;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class RestaurantCreateRequest {
    @NotBlank @Size(min = 2, max = 120)
    private String name;

    @Size(max = 1000)
    private String description;

    @JsonProperty("isOpen")
    private boolean isOpen = true;

    @NotNull @DecimalMin(value = "0.0")
    private BigDecimal deliveryFee = BigDecimal.ZERO;

    @NotNull @DecimalMin(value = "0.0")
    private BigDecimal minOrder = BigDecimal.ZERO;
    private String imageUrl;     // <— optional

}
