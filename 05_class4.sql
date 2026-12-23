
/*

CREATE TABLE IF NOT EXISTS students (
    students_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    branch VARCHAR(50)
); 


CREATE TABLE IF NOT EXISTS internships (
    internships_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    role VARCHAR(100),
    stipend INT CHECK (stipend > 1000),
    status VARCHAR(100), -- Selected / Pending / Rejected

    students_id INT REFERENCES students(students_id) ON DELETE CASCADE
);


CREATE TABLE IF NOT EXISTS profiles (
    profile_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    avatar_url VARCHAR(100),
    students_id INT REFERENCES students(students_id) ON DELETE CASCADE
);

*/


INSERT INTO students
(name, email, branch)
VALUES
('Vishal Gupta', 'vishal@gmail.com', 'Computer Science'),
('Himanshu Gupta', 'himanshu@gmail.com', 'Electronics & Communication'),
('Harsh Saxena', 'harsh@gmail.com', 'Business Administration'),
('Saurabh Singh', 'saurabh@gmail.com', 'Hotel Management');