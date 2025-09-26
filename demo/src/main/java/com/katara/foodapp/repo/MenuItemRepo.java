package com.katara.foodapp.repo;

import com.katara.foodapp.domain.MenuItem;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface MenuItemRepo extends JpaRepository<MenuItem, Long> {

    @Query("""
           select mi
           from MenuItem mi
           left join fetch mi.category c
           where mi.isAvailable = true
             and mi.restaurant.id = :restaurantId
           order by mi.id desc
           """)
    List<MenuItem> findAvailableByRestaurantIdWithCategory(@Param("restaurantId") Long restaurantId);

    @Query("""
           select mi
           from MenuItem mi
           left join fetch mi.category c
           where mi.isAvailable = true
           order by mi.id desc
           """)
    List<MenuItem> findAllAvailableWithCategory();

    @Query("""
           select mi
           from MenuItem mi
           left join fetch mi.category c
           where mi.isAvailable = true
             and (
                 lower(mi.name) like concat('%', :q, '%')
                 or lower(coalesce(mi.description, '')) like concat('%', :q, '%')
             )
           order by mi.id desc
           """)
    List<MenuItem> searchAvailableWithCategory(@Param("q") String q);
}
