package com.katara.foodapp.repo;

import com.katara.foodapp.domain.Restaurant;
import org.springframework.data.jpa.repository.JpaRepository;
public interface RestaurantRepo extends JpaRepository<Restaurant, Long> {}