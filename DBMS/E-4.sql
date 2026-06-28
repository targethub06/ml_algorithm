/* =========================================================
   SQL DATA MANIPULATION LANGUAGE (DML)
   TABLE: STUDENT
   OPERATIONS:
   1. INSERT
   2. SELECT
   3. UPDATE
   4. DELETE
   ========================================================= */


/* =========================================================
   1. INSERT RECORDS INTO STUDENT TABLE
   ========================================================= */

INSERT INTO Student
(Student_ID, First_Name, Last_Name, Gender, Age, Department, Email, Marks)
VALUES
(101, 'Arun', 'Kumar', 'M', 20, 'Computer Science', 'arun@gmail.com', 85.50);

INSERT INTO Student
(Student_ID, First_Name, Last_Name, Gender, Age, Department, Email, Marks)
VALUES
(102, 'Priya', 'Sharma', 'F', 21, 'Electronics', 'priya@gmail.com', 90.00);

INSERT INTO Student
(Student_ID, First_Name, Last_Name, Gender, Age, Department, Email, Marks)
VALUES
(103, 'Rahul', 'Verma', 'M', 19, 'Mechanical', 'rahul@gmail.com', 78.25);


/* =========================================================
   2. SELECT QUERIES
   ========================================================= */

/* DISPLAY ALL RECORDS */
SELECT * FROM Student;

/* DISPLAY SPECIFIC COLUMNS */
SELECT First_Name, Department, Marks
FROM Student;

/* USING WHERE CONDITION */
SELECT *
FROM Student
WHERE Department = 'Computer Science';

/* USING ORDER BY */
SELECT *
FROM Student
ORDER BY Marks DESC;

/* USING DISTINCT */
SELECT DISTINCT Department
FROM Student;


/* =========================================================
   3. UPDATE RECORDS
   ========================================================= */

/* UPDATE MARKS OF A STUDENT */
UPDATE Student
SET Marks = 92.50
WHERE Student_ID = 102;

/* UPDATE DEPARTMENT */
UPDATE Student
SET Department = 'Information Technology'
WHERE Student_ID = 103;


/* =========================================================
   4. DELETE RECORDS
   ========================================================= */

/* DELETE A PARTICULAR STUDENT */
DELETE FROM Student
WHERE Student_ID = 101;


/* =========================================================
   5. DISPLAY FINAL TABLE DATA
   ========================================================= */

SELECT * FROM Student;