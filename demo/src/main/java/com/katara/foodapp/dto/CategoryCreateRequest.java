package com.katara.foodapp.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.*;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class CategoryCreateRequest {
    @NotBlank @Size(min = 2, max = 120)
    private String name;
}
