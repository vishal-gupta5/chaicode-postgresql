CREATE TABLE smart_watches_seles (
    seles_id SERIAL PRIMARY KEY,
    brand VARCHAR(50),
    model VARCHAR(100),
    city VARCHAR(50),
    units_sold INT,
    price_per_unit  DECIMAL(10, 2),
    seles_date DATE
);