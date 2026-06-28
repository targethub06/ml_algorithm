/* =========================================================
   DATABASE IMPLEMENTATION USING SQL
   TOPICS:
   1. DDL Commands
   2. Constraints
   3. Views
   TABLE: STUDENT
   ========================================================= */


/* =========================================================
   1. CREATE DATABASE
   ========================================================= */

CREATE DATABASE CollegeDB;
USE CollegeDB;


/* =========================================================
   2. CREATE TABLE USING DDL
   ========================================================= */

CREATE TABLE Student (
    Student_ID INT,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Gender CHAR(1),
    Age INT,
    Department VARCHAR(50),
    Email VARCHAR(100),
    Marks DECIMAL(5,2)
);
   -- 5. INSERT SAMPLE DATA
--    ========================================================= */

INSERT INTO Student
(Student_ID, First_Name, Last_Name, Gender, Age, Department, Email, Marks)
VALUES
(101, 'Arun', 'Kumar', 'M', 20, 'Computer Science', 'arun@gmail.com', 85.50),

(102, 'Priya', 'Sharma', 'F', 21, 'Electronics', 'priya@gmail.com', 90.00),

(103, 'Rahul', 'Verma', 'M', 19, 'Mechanical', 'rahul@gmail.com', 78.25);

select * from student;

/* =========================================================
   3. DDL COMMANDS
   ========================================================= */

/* ADD COLUMN */
ALTER TABLE Student
ADD Phone_Number VARCHAR(15);

/* MODIFY COLUMN */
ALTER TABLE Student
MODIFY Department VARCHAR(100);

/* RENAME COLUMN */
ALTER TABLE Student
RENAME COLUMN Phone_Number TO Mobile_Number;

/* DROP COLUMN */
ALTER TABLE Student
DROP COLUMN Mobile_Number;


/* =========================================================
   4. ADDING CONSTRAINTS
   ========================================================= */

/* PRIMARY KEY */
ALTER TABLE Student
ADD CONSTRAINT PK_Student
PRIMARY KEY (Student_ID);

/* NOT NULL */
ALTER TABLE Student
MODIFY First_Name VARCHAR(50) NOT NULL;

/* UNIQUE */
ALTER TABLE Student
ADD CONSTRAINT UQ_Email
UNIQUE (Email);

/* CHECK CONSTRAINT */
ALTER TABLE Student
ADD CONSTRAINT CHK_Age
CHECK (Age >= 18);

/* DEFAULT CONSTRAINT */
ALTER TABLE Student
ALTER COLUMN Department
SET DEFAULT 'Computer Science';


/* =========================================================



/* =========================================================
   6. VIEW CREATION
   ========================================================= */

/* CREATE VIEW */
CREATE VIEW Student_View AS
SELECT
    Student_ID,
    First_Name,
    Department,
    Marks
FROM Student;


/* DISPLAY VIEW DATA */
SELECT * FROM Student_View;


/* =========================================================
   7. DROP VIEW
   ========================================================= */

DROP VIEW Student_View;


/* =========================================================
   8. DROP TABLE
   ========================================================= */

DROP TABLE Student;