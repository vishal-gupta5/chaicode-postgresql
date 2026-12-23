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


/*
 INSERT INTO students
 (name, email, branch)
 VALUES
 ('Vishal Gupta', 'vishal@gmail.com', 'Computer Science'),
 ('Himanshu Gupta', 'himanshu@gmail.com', 'Electronics & Communication'),
 ('Harsh Saxena', 'harsh@gmail.com', 'Business Administration'),
 ('Saurabh Singh', 'saurabh@gmail.com', 'Hotel Management');
 */


/*
 INSERT INTO internships (company_name, role, stipend, status, students_id)
 VALUES
 ('Google', 'Software Engineer Intern', 25000, 'Selected', 1),
 ('Microsoft', 'Backend Developer Intern', 30000, 'Selected', 2),
 ('Amazon', 'Web Developer Intern', 20000, 'Pending', 3),
 ('Infosys', 'Full Stack Developer Intern', 15000, 'Rejected', 4),
 ('Wipro', 'Frontend Developer Intern', 10000, 'Pending', 1),
 ('Accenture', 'Cloud Engineer Intern', 18000, 'Selected', 2),
 ('Flipkart', 'Data Analyst Intern', 22000, 'Pending', 3),
 ('Paytm', 'React Developer Intern', 14000, 'Rejected', 4);
 */


--! INNER JOIN
SELECT 
    students.name,
    students.branch,
    internships.company_name,
    internships.role,
    internships.stipend
FROM students
INNER JOIN internships ON students.students_id = internships.students_id;