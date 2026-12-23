-- ! Create a table
/*
 CREATE TABLE smart_watches_seles (
 seles_id SERIAL PRIMARY KEY,
 brand VARCHAR(50),
 model VARCHAR(100),
 city VARCHAR(50),
 units_sold INT,
 price_per_unit  DECIMAL(10, 2), 
 seles_date DATE
 );
 */
--! Insert the data into table 
/*
 INSERT INTO smart_watches_seles
 (brand, model, city, units_sold, price_per_unit, seles_date)
 VALUES
 ('Apple', 'Watch Series 9', 'Delhi', 25, 39999.00, '2026-01-05'),
 ('Samsung', 'Galaxy Watch 6', 'Mumbai', 18, 24999.00, '2026-01-07'),
 ('Noise', 'ColorFit Pro 5', 'Bangalore', 45, 4999.00, '2026-01-10'),
 ('boAt', 'Wave Sigma 3', 'Hyderabad', 35, 2999.00, '2026-01-12'),
 ('Garmin', 'Forerunner 255', 'Pune', 12, 29999.00, '2026-01-15'),
 ('Apple', 'Watch Ultra 2', 'Mumbai', 10, 89999.00, '2026-01-18'),
 ('Samsung', 'Galaxy Watch 5', 'Delhi', 22, 19999.00, '2026-01-20'),
 ('Noise', 'NoiseFit Halo', 'Jaipur', 50, 3499.00, '2026-01-22'),
 ('boAt', 'Wave Elevate', 'Lucknow', 40, 3999.00, '2026-01-25'),
 ('Garmin', 'Venu 3', 'Bangalore', 8, 44999.00, '2026-01-28'),
 ('Apple', 'Watch SE 2', 'Hyderabad', 30, 24999.00, '2026-02-02'),
 ('Samsung', 'Galaxy Watch 7', 'Pune', 20, 29999.00, '2026-02-05'),
 ('Noise', 'ColorFit Ultra 3', 'Mumbai', 55, 5999.00, '2026-02-08'),
 ('boAt', 'Storm Call 3', 'Delhi', 60, 2499.00, '2026-02-12'),
 ('Garmin', 'Fenix 7', 'Jaipur', 6, 69999.00, '2026-02-15');
 */
-- SELECT * from smart_watches_seles;
-- ! Count total Transactions
/*
 SELECT COUNT(*) as total_transactions
 FROM smart_watches_seles;
 */


-- ! Sum :- total revenue
/*
SELECT SUM(units_sold * price_per_unit) as total_revenue
FROM smart_watches_seles;
*/

-- ! Average

/*
SELECT
    AVG(price_per_unit) as average_price
FROM smart_watches_seles;
*/


-- ! MIN, MAX in table

/*
SELECT
    MIN(price_per_unit) as cheapest,
    MAX(price_per_unit) as costliest
FROM smart_watches_seles;
*/


-- ! Group by using brand

/*
SELECT
    brand,
    SUM(units_sold) as total_units_sold
FROM smart_watches_seles
GROUP BY brand;
*/

-- ! ORDER BY

/*
SELECT
    brand,
    SUM(units_sold) as total_units_sold
FROM smart_watches_seles
GROUP BY brand
ORDER BY total_units_sold DESC;
*/

--! GROUP BY WITH MULTIPLE COLUMN

/*
SELECT
    city,
    brand,
    SUM(units_sold) as units
FROM smart_watches_seles
GROUP BY city, brand
ORDER BY city ASC, brand DESC;
*/

--! HAVING CLAUSE

/*
SELECT
    brand,
    SUM(units_sold) AS total_units
FROM smart_watches_seles
GROUP BY brand
HAVING SUM(units_sold) > 20;
*/