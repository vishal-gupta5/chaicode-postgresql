-- CREATE TABLE ipl_players (
--     players_id SERIAL PRIMARY KEY,
--     name VARCHAR(100) NOT NULL,
--     team VARCHAR(50),

--     role VARCHAR(50),
--     runs_scored INT CHECK (runs_scored >= 0),
--     wickets_taken INT CHECK (wickets_taken >= 0),

--     aution_in_crores INT
-- );

-- ALTER TABLE ipl_players
-- ADD COLUMN nicknames VARCHAR(50);


--! Insert the data into the ipl_players table

-- INSERT INTO ipl_players
-- (name, team, role, runs_scored, wickets_taken, aution_in_crores, nicknames)
-- VALUES
-- ('Virat Kohli', 'RCB', 'Batsman', 8004, 4, 21, 'King Kohli'),
-- ('Rohit Sharma', 'MI', 'Batsman', 6628, 15, 16, 'Hitman'),
-- ('MS Dhoni', 'CSK', 'Wicketkeeper', 5243, 0, 4, 'Thala'),
-- ('Jasprit Bumrah', 'MI', 'Bowler', 69, 183, 12, 'Boom Boom'),
-- ('Ravindra Jadeja', 'CSK', 'All-rounder', 3260, 160, 18, 'Sir Jadeja'),
-- ('KL Rahul', 'DC', 'Wicketkeeper', 5222, 0, 14, 'KL'),
-- ('Hardik Pandya', 'MI', 'All-rounder', 2525, 74, 16, 'Kung Fu Pandya'),
-- ('Shubman Gill', 'GT', 'Batsman', 3866, 0, 16, 'Prince'),
-- ('Rashid Khan', 'GT', 'Bowler', 585, 149, 18, 'Rashid'),
-- ('Suryakumar Yadav', 'MI', 'Batsman', 4311, 0, 16, 'SKY');

-- SELECT * FROM ipl_players;

-- SELECT name, nicknames, team FROM ipl_players;


--! Filtering 

/*
SELECT * FROM ipl_players WHERE team = 'RCB';

SELECT name, team, nicknames, aution_in_crores
FROM ipl_players
WHERE aution_in_crores >= 17;
*/


--! Logical Operators (AND, OR)


/*
SELECT * FROM ipl_players WHERE wickets_taken > 10 AND role = 'All-rounder';
SELECT name, role, team, runs_scored, wickets_taken FROM ipl_players WHERE wickets_taken > 125 OR runs_scored >= 5000;
*/


--! Pattern Matching

-- SELECT * FROM ipl_players WHERE name LIKE '__r%'; 


--! Pagination

/*
SELECT name, nicknames, aution_in_crores
FROM ipl_players
ORDER BY aution_in_crores DESC
LIMIT 3;


SELECT name, nicknames, aution_in_crores
FROM ipl_players
ORDER BY aution_in_crores DESC
LIMIT 3 OFFSET 3; -- It will skip top 3 rows
*/

--! Modifying data in runtime

/*
    SELECT 
        name, nicknames, aution_in_crores,
        (aution_in_crores * 100) AS price_in_lakh 
    FROM ipl_players;
*/

--! How you can get distinct values

-- SELECT DISTINCT role FROM ipl_players;


--! DQL --> Data Query Language
+

