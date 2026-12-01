# The Hunger Shift

*What's everyone eating? The answer changes hourly.*

[Data Modeling · Medium · on DataDriven](https://datadriven.io/problems/the_hunger_shift)

## How it went

| | |
|---|---|
| Solved | 2026-12-01 |
| Accepted | on the first submission |
| Hints | none |
| Concepts | Data Types, Denormalization, Dimension Tables, Fact Tables, Foreign Keys, Grain Definition, One-to-Many, Pre-Aggregation, Primary Keys, Star Schema, Surrogate Keys |

## The design

```mermaid
erDiagram
    cities {
        INT city_id PK
        VARCHAR city_name
        CHAR country_code
        VARCHAR region_code
        VARCHAR timezone
    }
    canonical_dishes {
        INT canonical_dish_id PK
        VARCHAR canonical_name
        VARCHAR cuisine_type
        VARCHAR category
    }
    menu_item_mappings {
        INT menu_item_id PK
        INT restaurant_id FK
        INT city_id FK
        VARCHAR raw_item_name
        INT canonical_dish_id FK
        FLOAT mapping_confidence
        VARCHAR mapping_method
        TIMESTAMP updated_at
    }
    orders {
        BIGINT order_id PK
        INT city_id FK
        INT restaurant_id FK
        TIMESTAMP order_timestamp
        VARCHAR status
    }
    order_items {
        BIGINT order_item_id PK
        BIGINT order_id FK
        INT menu_item_id FK
        INT canonical_dish_id FK
        DECIMAL quantity
    }
    restaurants {
        INT restaurant_id PK
        VARCHAR restaurant_name
        INT city_id FK
        BOOLEAN is_active
    }
    cities only one optionally to zero or more menu_item_mappings : "city_id"
    canonical_dishes only one optionally to zero or more menu_item_mappings : "canonical_dish_id"
    cities only one optionally to zero or more orders : "city_id"
    menu_item_mappings only one optionally to zero or more order_items : "menu_item_id"
    canonical_dishes only one optionally to zero or more order_items : "canonical_dish_id"
    cities only one optionally to zero or more restaurants : "city_id"
    restaurants only one optionally to zero or more menu_item_mappings : "restaurant_id"
    restaurants only one optionally to zero or more orders : "restaurant_id"
    orders only one optionally to zero or more order_items : "order_id"
```

The accepted design is in [`schema.sql`](./schema.sql) as DDL and in [`schema.json`](./schema.json) as JSON.
