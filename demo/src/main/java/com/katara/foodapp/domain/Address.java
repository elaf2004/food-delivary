package com.katara.foodapp.domain;

import jakarta.persistence.*;
import lombok.Getter; import lombok.Setter;
import java.time.OffsetDateTime;

@Entity @Table(name = "addresses")
@Getter @Setter
public class Address {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @ManyToOne(fetch = FetchType.LAZY) @JoinColumn(name = "user_id")
    private User user;
    private String label;
    private String line1;
    private String line2;
    private String city;
    private Double latitude;
    private Double longitude;
    private Boolean isDefault = false;
    private OffsetDateTime createdAt;
}
