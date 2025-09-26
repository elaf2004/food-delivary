package com.katara.foodapp.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class AddressCreateReq {
    @NotBlank private String label;
    @NotBlank private String line1;
    private String line2;
    private String city;
    private Double latitude;
    private Double longitude;
    private Boolean isDefault = false;
}
