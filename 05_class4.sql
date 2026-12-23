

CREATE TABLE IF NOT EXISTS students (
    students_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    branch VARCHAR(50)
); 