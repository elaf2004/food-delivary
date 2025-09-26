-- restaurants
CREATE TABLE IF NOT EXISTS restaurants (
  id BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  is_open BOOLEAN DEFAULT TRUE,
  delivery_fee NUMERIC(10,2) DEFAULT 0,
  min_order NUMERIC(10,2) DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- categories
CREATE TABLE IF NOT EXISTS categories (
  id BIGSERIAL PRIMARY KEY,
  name TEXT UNIQUE NOT NULL
);

-- menu_items
CREATE TABLE IF NOT EXISTS menu_items (
  id BIGSERIAL PRIMARY KEY,
  restaurant_id BIGINT NOT NULL REFERENCES restaurants(id) ON DELETE CASCADE,
  category_id BIGINT REFERENCES categories(id),
  name TEXT NOT NULL,
  description TEXT,
  price NUMERIC(10,2) NOT NULL,
  is_available BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- فهارس مساعدة
CREATE INDEX IF NOT EXISTS idx_menu_items_restaurant ON menu_items(restaurant_id);
CREATE INDEX IF NOT EXISTS idx_menu_items_category   ON menu_items(category_id);

-- seed آمن
INSERT INTO restaurants (name, description, is_open, delivery_fee, min_order)
SELECT 'Burger House', 'Best burgers in town', TRUE, 8, 30
WHERE NOT EXISTS (SELECT 1 FROM restaurants WHERE name = 'Burger House');

INSERT INTO categories (name)
SELECT 'Burgers'
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Burgers');

INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_available)
SELECT r.id, c.id, 'Classic Burger', 'With cheese', 22, TRUE
FROM restaurants r, categories c
WHERE r.name = 'Burger House' AND c.name = 'Burgers'
  AND NOT EXISTS (
    SELECT 1 FROM menu_items m
    WHERE m.restaurant_id = r.id AND m.name = 'Classic Burger'
  );
