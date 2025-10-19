CREATE DATABASE school_db;
USE school_db;


-- Students table
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    age INT,
    major VARCHAR(50)
);

-- Courses table
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50),
    department VARCHAR(50)
);

-- Enrollments table
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);




INSERT INTO courses (course_name, department)
VALUES 
-- Economics
('Economics 101', 'Economics'),
('Economics 102', 'Economics'),
('Microeconomics', 'Economics'),
('Macroeconomics', 'Economics'),
('Econometrics', 'Economics'),
('Financial Economics', 'Economics'),
('International Trade', 'Economics'),
('Development Economics', 'Economics'),

-- Computer Science
('Data Structures', 'CS'),
('Algorithms', 'CS'),
('Operating Systems', 'CS'),
('Databases', 'CS'),
('Computer Networks', 'CS'),
('Artificial Intelligence', 'CS'),
('Machine Learning', 'CS'),
('Software Engineering', 'CS'),
('Cybersecurity', 'CS'),
('Web Development', 'CS'),

-- Mathematics
('Calculus I', 'Math'),
('Calculus II', 'Math'),
('Linear Algebra', 'Math'),
('Discrete Mathematics', 'Math'),
('Probability & Statistics', 'Math'),
('Numerical Methods', 'Math'),
('Differential Equations', 'Math'),

-- Physics
('Physics I', 'Physics'),
('Physics II', 'Physics'),
('Quantum Mechanics', 'Physics'),
('Classical Mechanics', 'Physics'),
('Thermodynamics', 'Physics'),
('Electromagnetism', 'Physics'),

-- Biology
('Biology I', 'Biology'),
('Biology II', 'Biology'),
('Genetics', 'Biology'),
('Cell Biology', 'Biology'),
('Microbiology', 'Biology'),
('Ecology', 'Biology');


SELECT * FROM courses;

INSERT INTO students (name, age, major)
SELECT 
    CONCAT('Student_', seq) AS name,
    FLOOR(18 + RAND()*10) AS age,
    CASE FLOOR(RAND()*5)
        WHEN 0 THEN 'Economics'
        WHEN 1 THEN 'CS'
        WHEN 2 THEN 'Math'
        WHEN 3 THEN 'Physics'
        ELSE 'Biology'
    END AS major
FROM (
    SELECT @row := @row + 1 AS seq
    FROM (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) t1,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) t2,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) t3,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) t4,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) t5,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) t6,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) t7,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) t8,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) t9,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) t10,
         (SELECT @row := 0) t0
) seqs
LIMIT 1000000;

INSERT INTO enrollments (student_id, course_id, grade)
SELECT 
    s.student_id,
    c.course_id,
    CASE FLOOR(RAND()*5)
        WHEN 0 THEN 'A'
        WHEN 1 THEN 'B'
        WHEN 2 THEN 'C'
        WHEN 3 THEN 'D'
        ELSE 'F'
    END AS grade
FROM (
    SELECT student_id
    FROM students
    ORDER BY RAND()
    LIMIT 2000000
) s
CROSS JOIN (
    SELECT course_id
    FROM courses
    ORDER BY RAND()
) c
LIMIT 2000000;


