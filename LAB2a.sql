Create database ITvedant;

use ITvedant;

CREATE TABLE courses (
    course_id    INT            PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(100) not null,
    Duration VARCHAR(50) not null,
    Fees decimal(10,2) not null
);
  
    
insert into Courses (CourseName, Duration, Fees)
Values   ('Python Programming', '3 months', 15000.00),
    ('Full Stack Development', '8 months', 60000.00),
    ('Data Analytics', '4 months', 30000.00);

SELECT * FROM Courses;

-- Verify structure
DESC courses;

use ITvedant;

CREATE TABLE students (
    student_id    INT           PRIMARY KEY AUTO_INCREMENT,
    student_name  VARCHAR(50)   NOT NULL,
    email         VARCHAR(100)  UNIQUE NOT NULL,
    mobile        VARCHAR(15)   NOT NULL,
    city          VARCHAR(50)   NOT NULL,
    course_id     INT           NOT NULL,      -- FK column
    
      CONSTRAINT fk_course  -- (Optional)
    FOREIGN KEY (course_id) REFERENCES courses(course_id)    -- links to courses table
);




