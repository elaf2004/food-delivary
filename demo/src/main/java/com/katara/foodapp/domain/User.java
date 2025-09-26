package com.katara.foodapp.domain;

import jakarta.persistence.*;
import lombok.Getter; import lombok.Setter;
import java.time.OffsetDateTime;

@Entity @Table(name = "users",
        indexes = {
                @Index(columnList = "email", unique = true),
                @Index(columnList = "phone", unique = true)
        })
@Getter @Setter
public class User {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String fullName;
    private String email;
    private String phone;

    @Column(nullable = false)
    private String passwordHash;

    private OffsetDateTime createdAt;
    private Boolean isActive = true;
    private String token; // اختياري (للجلسات القصيرة). نستخدم JWT فعليًا.
}
