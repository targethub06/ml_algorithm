/* =========================================================
   SQL PROGRAMMING USING STUDENT TABLE
   TOPICS:
   1. CREATE TABLE
   2. INSERT VALUES
   3. CONSTRAINTS
   4. STORED PROCEDURE
   5. FUNCTION
   6. TRIGGERS
   ========================================================= */


/* =========================================================
   1. CREATE DATABASE
   ========================================================= */

CREATE DATABASE CollegeDB;

USE CollegeDB;


/* =========================================================
   2. CREATE STUDENT TABLE
   ========================================================= */

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50),
    Gender CHAR(1),

    Age INT CHECK (Age >= 18),

    Department VARCHAR(50) DEFAULT 'Computer Science',

    Email VARCHAR(100) UNIQUE,

    Marks DECIMAL(5,2) CHECK (Marks BETWEEN 0 AND 100)
);


/* =========================================================
   3. INSERT VALUES
   ========================================================= */

INSERT INTO Student
(Student_ID, First_Name, Last_Name, Gender, Age, Department, Email, Marks)
VALUES
(101, 'Arun', 'Kumar', 'M', 20, 'Computer Science',
 'arun@gmail.com', 85.50),

(102, 'Priya', 'Sharma', 'F', 21, 'Electronics',
 'priya@gmail.com', 91.00),

(103, 'Rahul', 'Verma', 'M', 19, 'Mechanical',
 'rahul@gmail.com', 76.25);


/* =========================================================
   4. DISPLAY TABLE DATA
   ========================================================= */

SELECT * FROM Student;


/* =========================================================
   5. STORED PROCEDURE
   ========================================================= */

/* PROCEDURE TO DISPLAY ALL STUDENTS */

DELIMITER $$

CREATE PROCEDURE ShowStudents()
BEGIN
    SELECT * FROM Student;
END $$

DELIMITER ;

/* EXECUTE PROCEDURE */

CALL ShowStudents();


/* =========================================================
   6. STORED FUNCTION
   ========================================================= */

/* FUNCTION TO CALCULATE GRADE */

DELIMITER $$

CREATE FUNCTION GetGrade(m DECIMAL(5,2))
RETURNS VARCHAR(10)

DETERMINISTIC

BEGIN

    DECLARE Grade VARCHAR(10);

    IF m >= 90 THEN
        SET Grade = 'A';

    ELSEIF m >= 75 THEN
        SET Grade = 'B';

    ELSEIF m >= 50 THEN
        SET Grade = 'C';

    ELSE
        SET Grade = 'FAIL';

    END IF;

    RETURN Grade;

END $$

DELIMITER ;

/* USING FUNCTION */

SELECT
    Student_ID,
    First_Name,
    Marks,
    GetGrade(Marks) AS Grade
FROM Student;


/* =========================================================
   7. TRIGGERS
   ========================================================= */

/* TRIGGER TO PREVENT NEGATIVE MARKS */

DELIMITER $$

CREATE TRIGGER CheckMarks
BEFORE INSERT
ON Student
FOR EACH ROW

BEGIN

    IF NEW.Marks < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Marks cannot be negative';

    END IF;

END $$

DELIMITER ;


/* =========================================================
   8. TEST TRIGGER
   ========================================================= */

/* THIS INSERT WILL FAIL */

INSERT INTO Student
(Student_ID, First_Name, Last_Name, Gender,
 Age, Department, Email, Marks)

VALUES
(104, 'Kiran', 'Rao', 'M', 20,
 'Civil', 'kiran@gmail.com', -10);


/* =========================================================
   9. FINAL DISPLAY
   ========================================================= */

SELECT * FROM Student;