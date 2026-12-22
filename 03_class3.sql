/*
CREATE TABLE IF NOT EXISTS canteen_manu (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(100),
    category VARCHAR(50),
    price INT,
    is_available BOOLEAN DEFAULT TRUE
);
*/

--! Insert the data into table

/*
INSERT INTO canteen_manu
(item_name, category, price)
VALUES
('Samosa', 'Snacks', 10),
('Cole Bhature', 'Snacks', 50),
('Paao Bhaji', 'Fast Food', 40),
('Chilli Patato', 'Fast Food', 30),
('Chai', 'Beverages', '10');

*/

/*
--! Update the particular item
UPDATE canteen_manu
SET price = 50
WHERE item_name = 'Paao Bhaji';


--! Update all category's item in one time
UPDATE canteen_manu
SET price = (price - 5)
WHERE category = 'Beverages';

--! Single updatiion
UPDATE canteen_manu
SET is_available = FALSE
WHERE item_name = 'Samosa';

-- ! Dry run in SQL
SELECT * FROM canteen_manu
WHERE price = 15;

--! Update multiple updation
UPDATE canteen_manu
SET is_available = FALSE, price = 20
WHERE item_name = 'Samosa';
*/





--! Delete items from table

/*
DELETE FROM canteen_manu
WHERE item_name = 'Chai';
*/

SELECT * FROM canteen_manu;