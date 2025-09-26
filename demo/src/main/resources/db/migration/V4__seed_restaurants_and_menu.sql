-- =========================================
-- V4__seed_restaurants_and_menu.sql
-- Seed categories, restaurants, and menu items
-- =========================================

-- ---------- Categories ----------
INSERT INTO categories (name)
SELECT 'Burgers' WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name='Burgers');

INSERT INTO categories (name)
SELECT 'Pizza'   WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name='Pizza');

INSERT INTO categories (name)
SELECT 'Sushi'   WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name='Sushi');

INSERT INTO categories (name)
SELECT 'Shawarma' WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name='Shawarma');

INSERT INTO categories (name)
SELECT 'Drinks'  WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name='Drinks');

INSERT INTO categories (name)
SELECT 'Desserts' WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name='Desserts');

-- ---------- Restaurants ----------
-- 1) Pizza Palace
INSERT INTO restaurants (name, description, is_open, delivery_fee, min_order, image_url)
SELECT 'Pizza Palace', 'Wood-fired pizzas & Italian sides', TRUE, 7.00, 30.00,
       'https://images.unsplash.com/photo-1548365328-9f547fb0953d'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name='Pizza Palace');

-- 2) Sushi Story
INSERT INTO restaurants (name, description, is_open, delivery_fee, min_order, image_url)
SELECT 'Sushi Story', 'Fresh nigiri, maki rolls & ramen bowls', TRUE, 10.00, 40.00,
       'https://images.unsplash.com/photo-1546069901-eacef0df6022'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name='Sushi Story');

-- 3) Shawarma Spot
INSERT INTO restaurants (name, description, is_open, delivery_fee, min_order, image_url)
SELECT 'Shawarma Spot', 'Authentic shawarma wraps & plates', TRUE, 6.00, 25.00,
       'https://images.unsplash.com/photo-1619095209879-8f0a2b70a1de'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name='Shawarma Spot');

-- 4) Burger Barn
INSERT INTO restaurants (name, description, is_open, delivery_fee, min_order, image_url)
SELECT 'Burger Barn', 'Smash burgers & loaded fries', TRUE, 8.00, 35.00,
       'https://images.unsplash.com/photo-1550547660-d9450f859349'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name='Burger Barn');

-- 5) Sweet & Sips (café)
INSERT INTO restaurants (name, description, is_open, delivery_fee, min_order, image_url)
SELECT 'Sweet & Sips', 'Coffee, smoothies & desserts', TRUE, 5.00, 20.00,
       'https://images.unsplash.com/photo-1511920170033-f8396924c348'
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name='Sweet & Sips');

-- ---------- Helper CTEs ----------
WITH cte AS (
  SELECT
    (SELECT id FROM categories WHERE name='Pizza')    AS cat_pizza,
    (SELECT id FROM categories WHERE name='Sushi')    AS cat_sushi,
    (SELECT id FROM categories WHERE name='Shawarma') AS cat_shawarma,
    (SELECT id FROM categories WHERE name='Burgers')  AS cat_burgers,
    (SELECT id FROM categories WHERE name='Drinks')   AS cat_drinks,
    (SELECT id FROM categories WHERE name='Desserts') AS cat_desserts,
    (SELECT id FROM restaurants WHERE name='Pizza Palace')   AS r_pizza,
    (SELECT id FROM restaurants WHERE name='Sushi Story')    AS r_sushi,
    (SELECT id FROM restaurants WHERE name='Shawarma Spot')  AS r_shawarma,
    (SELECT id FROM restaurants WHERE name='Burger Barn')    AS r_burger,
    (SELECT id FROM restaurants WHERE name='Sweet & Sips')   AS r_cafe
)
-- لا شيء هنا؛ نستخدم الـCTE لاحقًا في INSERTs
SELECT 1;

-- ---------- Menu Items: Pizza Palace ----------
INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_available, image_url)
SELECT r.id, c.id, 'Margherita', 'Tomato, mozzarella, basil', 28.00, TRUE,
       'https://images.unsplash.com/photo-1541745537413-b8040cda4381'
FROM restaurants r, categories c
WHERE r.name='Pizza Palace' AND c.name='Pizza'
  AND NOT EXISTS (
    SELECT 1 FROM menu_items mi
    WHERE mi.restaurant_id=r.id AND mi.name='Margherita'
  );

INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_available, image_url)
SELECT r.id, c.id, 'Pepperoni', 'Beef pepperoni, mozzarella', 32.00, TRUE,
       'https://images.unsplash.com/photo-1542831371-d531d36971e6'
FROM restaurants r, categories c
WHERE r.name='Pizza Palace' AND c.name='Pizza'
  AND NOT EXISTS (
    SELECT 1 FROM menu_items mi
    WHERE mi.restaurant_id=r.id AND mi.name='Pepperoni'
  );

-- ---------- Menu Items: Sushi Story ----------
INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_available, image_url)
SELECT r.id, c.id, 'Salmon Nigiri (6pc)', 'Fresh salmon over vinegared rice', 38.00, TRUE,
       'https://images.unsplash.com/photo-1562158070-09fc3b75cc2a'
FROM restaurants r, categories c
WHERE r.name='Sushi Story' AND c.name='Sushi'
  AND NOT EXISTS (
    SELECT 1 FROM menu_items mi
    WHERE mi.restaurant_id=r.id AND mi.name='Salmon Nigiri (6pc)'
  );

INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_available, image_url)
SELECT r.id, c.id, 'California Roll', 'Crab, avocado, cucumber', 29.00, TRUE,
       'https://images.unsplash.com/photo-1604908554035-55d7a079ae2f'
FROM restaurants r, categories c
WHERE r.name='Sushi Story' AND c.name='Sushi'
  AND NOT EXISTS (
    SELECT 1 FROM menu_items mi
    WHERE mi.restaurant_id=r.id AND mi.name='California Roll'
  );

-- ---------- Menu Items: Shawarma Spot ----------
INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_available, image_url)
SELECT r.id, c.id, 'Chicken Shawarma Wrap', 'Garlic sauce, pickles, fries', 22.00, TRUE,
       'https://images.unsplash.com/photo-1604908554035-55d7a079ae2f'
FROM restaurants r, categories c
WHERE r.name='Shawarma Spot' AND c.name='Shawarma'
  AND NOT EXISTS (
    SELECT 1 FROM menu_items mi
    WHERE mi.restaurant_id=r.id AND mi.name='Chicken Shawarma Wrap'
  );

INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_available, image_url)
SELECT r.id, c.id, 'Beef Shawarma Plate', 'Rice, tahini, salad', 35.00, TRUE,
       'https://images.unsplash.com/photo-1617191519500-1d3b7a2d5f42'
FROM restaurants r, categories c
WHERE r.name='Shawarma Spot' AND c.name='Shawarma'
  AND NOT EXISTS (
    SELECT 1 FROM menu_items mi
    WHERE mi.restaurant_id=r.id AND mi.name='Beef Shawarma Plate'
  );

-- ---------- Menu Items: Burger Barn ----------
INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_available, image_url)
SELECT r.id, c.id, 'Smash Burger', 'Double patty, cheese, house sauce', 26.00, TRUE,
       'https://images.unsplash.com/photo-1550317138-10000687a72b'
FROM restaurants r, categories c
WHERE r.name='Burger Barn' AND c.name='Burgers'
  AND NOT EXISTS (
    SELECT 1 FROM menu_items mi
    WHERE mi.restaurant_id=r.id AND mi.name='Smash Burger'
  );

INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_available, image_url)
SELECT r.id, c.id, 'BBQ Bacon Burger', 'Beef patty, bacon, BBQ glaze', 34.00, TRUE,
       'https://images.unsplash.com/photo-1568901346375-23c9450c58cd'
FROM restaurants r, categories c
WHERE r.name='Burger Barn' AND c.name='Burgers'
  AND NOT EXISTS (
    SELECT 1 FROM menu_items mi
    WHERE mi.restaurant_id=r.id AND mi.name='BBQ Bacon Burger'
  );

-- ---------- Menu Items: Sweet & Sips (drinks/desserts) ----------
INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_available, image_url)
SELECT r.id, c.id, 'Iced Latte', 'Double shot espresso over ice', 16.00, TRUE,
       'https://images.unsplash.com/photo-1517701604599-bb29b565090c'
FROM restaurants r, categories c
WHERE r.name='Sweet & Sips' AND c.name='Drinks'
  AND NOT EXISTS (
    SELECT 1 FROM menu_items mi
    WHERE mi.restaurant_id=r.id AND mi.name='Iced Latte'
  );

INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_available, image_url)
SELECT r.id, c.id, 'Cheesecake Slice', 'Classic New York style', 18.00, TRUE,
       'https://images.unsplash.com/photo-1562440499-64c9a111f713'
FROM restaurants r, categories c
WHERE r.name='Sweet & Sips' AND c.name='Desserts'
  AND NOT EXISTS (
    SELECT 1 FROM menu_items mi
    WHERE mi.restaurant_id=r.id AND mi.name='Cheesecake Slice'
  );
