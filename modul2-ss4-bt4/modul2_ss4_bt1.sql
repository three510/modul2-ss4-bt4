USE sql_ss04;
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(50) NOT NULL,
    birth_date DATE NOT NULL ,
    gender ENUM ('Male', 'Female', 'Other'),
    email VARCHAR(50)
);

INSERT INTO students(full_name, birth_date,gender,email)
VALUES('Duong Van Thinh','1997-12-14','Male', 'dvthinh110419@gamil.com'),
      ('Nguyen Van A','2000-12-11', 'Male', 'nguyenvanA@gmail.com'),
      ('Vu Van B','2002-04-07', 'Male', 'vuvanB@gmail.com'),
      ('Nguyen Thi C','2001-05-23', 'Female', 'nguyenthiC@gmail.com'),
      ('Dam Thi D','1999-12-28','Female','');
SELECT * FROM students;
SELECT student_id,full_name,email FROM students;

-- EX2
-- cập nhật dữ liệu cho h.sinh có id= 5
UPDATE students
SET email = 'damthiD@gmail.com'
WHERE student_id = 5;

 SELECT * FROM students;
-- delete đi h.sinh có id=3
DELETE FROM students WHERE student_id = 3;

SELECT  * FROM students;

-- EX3
-- lấy tất cả các h.sinh có năm sinh từ 2003-2005
SELECT * FROM students WHERE birth_date BETWEEN 2003 AND 2005;
SELECT * FROM students WHERE gender IN ('Male', 'Female');
SELECT * FROM students WHERE student_id IN (1,4,5);
SELECT student_id, full_name, birth_date FROM students;

-- EX4
INSERT INTO students(full_name, birth_date,gender)
VALUES('Nguyen Thi E','2001-10-14','Female'),
      ('Nguyen Van F','2002-09-20', 'Male'),
      ('Ngo Van G','2001-03-05', 'Male');
SELECT * FROM students;

SELECT * FROM students WHERE email IS NULL ;
SELECT * FROM students WHERE email IS NOT NULL ;
SELECT * FROM students WHERE full_name LIKE 'Ng%';
SELECT * FROM students WHERE gender <> 'Male';
