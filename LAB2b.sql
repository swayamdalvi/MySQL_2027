Create database VEDANT;

use VEDANT;
CREATE TABLE courses (
    course_id    INT            PRIMARY KEY AUTO_INCREMENT,
    course_name  VARCHAR(100)   NOT NULL,
    duration     VARCHAR(50)    NOT NULL,
    fees         DECIMAL(10,2)  NOT NULL
);

insert into courses (course_name, duration, fees)
Values   ('Python Programming', '3 months', 15000.00),
    ('Full Stack Development', '8 months', 60000.00),
    ('Data Analytics', '4 months', 30000.00);
    
 INSERT INTO courses (course_name, duration, fees)
VALUES
    ('Data Science', '6 months', 45000.00),
    ('Python Programming', '3 months', 15000.00),
    ('Full Stack Development', '8 months', 60000.00);   
    
SELECT * FROM courses;

-- Verify structure
DESC courses;

-- ===== Create child table Students =====
CREATE TABLE students (
    student_id    INT           PRIMARY KEY AUTO_INCREMENT,
    student_name  VARCHAR(50)   NOT NULL,
    email         VARCHAR(100)  UNIQUE NOT NULL,
    mobile        VARCHAR(15)   NOT NULL,
    city          VARCHAR(50)   NOT NULL,
    course_id     INT           NOT NULL,      -- FK column


    FOREIGN KEY (course_id) REFERENCES courses(course_id)    -- links to courses table
);
INSERT INTO students (student_name, email, mobile, city, course_id)
VALUES
    ('Aarav Sharma', 'aarav@example.com', '9000000001', 'Mumbai', 1),
    ('Priya Patil', 'priya@example.com', '9000000002', 'Pune', 2),
    ('Rohan Mehta', 'rohan@example.com', '9000000003', 'Thane', 3);

SELECT * FROM students;

-- Verify structure
DESC students;

SELECT * FROM courses;

DELETE FROM students WHERE course_id IN (4, 5, 6);

DELETE FROM courses WHERE course_id IN (4, 5, 6);