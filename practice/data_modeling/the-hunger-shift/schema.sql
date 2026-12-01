CREATE TABLE cities (
    city_id INT,
    city_name VARCHAR,
    country_code CHAR,
    region_code VARCHAR,
    timezone VARCHAR,
    PRIMARY KEY (city_id)
);

CREATE TABLE canonical_dishes (
    canonical_dish_id INT,
    canonical_name VARCHAR,
    cuisine_type VARCHAR,
    category VARCHAR,
    PRIMARY KEY (canonical_dish_id)
);

CREATE TABLE menu_item_mappings (
    menu_item_id INT,
    restaurant_id INT,
    city_id INT,
    raw_item_name VARCHAR,
    canonical_dish_id INT,
    mapping_confidence FLOAT,
    mapping_method VARCHAR,
    updated_at TIMESTAMP,
    PRIMARY KEY (menu_item_id)
);

CREATE TABLE orders (
    order_id BIGINT,
    city_id INT,
    restaurant_id INT,
    order_timestamp TIMESTAMP,
    status VARCHAR,
    PRIMARY KEY (order_id)
);

CREATE TABLE order_items (
    order_item_id BIGINT,
    order_id BIGINT,
    menu_item_id INT,
    canonical_dish_id INT,
    quantity DECIMAL,
    PRIMARY KEY (order_item_id)
);

CREATE TABLE restaurants (
    restaurant_id INT,
    restaurant_name VARCHAR,
    city_id INT,
    is_active BOOLEAN,
    PRIMARY KEY (restaurant_id)
);

ALTER TABLE menu_item_mappings
    ADD FOREIGN KEY (city_id) REFERENCES cities (city_id);

ALTER TABLE menu_item_mappings
    ADD FOREIGN KEY (canonical_dish_id) REFERENCES canonical_dishes (canonical_dish_id);

ALTER TABLE orders
    ADD FOREIGN KEY (city_id) REFERENCES cities (city_id);

ALTER TABLE order_items
    ADD FOREIGN KEY (menu_item_id) REFERENCES menu_item_mappings (menu_item_id);

ALTER TABLE order_items
    ADD FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD FOREIGN KEY (canonical_dish_id) REFERENCES canonical_dishes (canonical_dish_id);

ALTER TABLE restaurants
    ADD FOREIGN KEY (city_id) REFERENCES cities (city_id);

ALTER TABLE orders
    ADD FOREIGN KEY (restaurant_id) REFERENCES restaurants (restaurant_id);

ALTER TABLE menu_item_mappings
    ADD FOREIGN KEY (restaurant_id) REFERENCES restaurants (restaurant_id);
