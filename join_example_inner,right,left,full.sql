-----------------------------------------------------------------------------
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    course_id INT
)

select * from students

INSERT INTO students (student_name, age, course_id) VALUES
('Arpit', 20, 1),
('Amey', 19, 2),
('Shritej', 21, 3),
('Tanushri', 20, 4),
('Ayush', 22, NULL),
('Abhishek', 18, 5)

select * from students

drop table students 

-----------------------------------------------------------------------------
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(50),
    teacher_id INT
)

select * from courses

INSERT INTO courses (course_name, teacher_id) VALUES
('Mathematics', 1),
('Physics', 2),
('English Lit', 3),
('Computer Sci', 4),
('Biology', 2)

select * from courses

drop table courses

-----------------------------------------------------------------------------
CREATE TABLE teachers (
    teacher_id SERIAL PRIMARY KEY,
    teacher_name VARCHAR(50),
    subject VARCHAR(50)
)

select * from teachers

INSERT INTO teachers (teacher_name, subject) VALUES
('Mr. Sagar Sir', 'Math'),
('Ms. Rokade Mam', 'Science'),
('Mr. Piyush Sir', 'English'),
('Mrs. Kelkar Mam', 'Computer')

select * from teachers

drop table teachers
-----------------------------------------------------------------------------


-------INNER JOIN-------


-- 1. Students with their course names
SELECT s.student_name, c.course_name
FROM students s
INNER JOIN courses c ON s.course_id = c.course_id

-- 2. Courses with teacher names
SELECT c.course_name, t.teacher_name
FROM courses c
INNER JOIN teachers t ON c.teacher_id = t.teacher_id

-- 3. Students with teachers
SELECT s.student_name, t.teacher_name
FROM students s
INNER JOIN courses c ON s.course_id = c.course_id
INNER JOIN teachers t ON c.teacher_id = t.teacher_id

-- 4. Students enrolled in Computer Sci
SELECT s.student_name
FROM students s
INNER JOIN courses c ON s.course_id = c.course_id
WHERE c.course_name = 'Computer Sci'

-- 5. Students older than 19 with their courses
SELECT s.student_name, c.course_name
FROM students s
INNER JOIN courses c ON s.course_id = c.course_id
WHERE s.age > 19

-----------------------------------------------------------------------------


-----LEFT JOIN------

-- 1. All students with courses (even if not enrolled)
SELECT s.student_name, c.course_name
FROM students s
LEFT JOIN courses c ON s.course_id = c.course_id

-- 2. All courses with assigned teachers
SELECT c.course_name, t.teacher_name
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.teacher_id

-- 3. Students without a course
SELECT s.student_name
FROM students s
LEFT JOIN courses c ON s.course_id = c.course_id
WHERE c.course_id IS NULL

-- 4. Teachers with all their courses
SELECT t.teacher_name, c.course_name
FROM teachers t
LEFT JOIN courses c ON t.teacher_id = c.teacher_id

-- 5. Teachers (Science only) with courses
SELECT t.teacher_name, c.course_name
FROM teachers t
LEFT JOIN courses c ON t.teacher_id = c.teacher_id
WHERE t.subject = 'Science'

-----------------------------------------------------------------------------


--------RIGHT JOIN------


-- 1. Courses and their students (all courses)
SELECT s.student_name, c.course_name
FROM students s
RIGHT JOIN courses c ON s.course_id = c.course_id

-- 2. Teachers with all their courses (right join)
SELECT t.teacher_name, c.course_name
FROM teachers t
RIGHT JOIN courses c ON t.teacher_id = c.teacher_id

-- 3. Courses without students
SELECT c.course_name
FROM students s
RIGHT JOIN courses c ON s.course_id = c.course_id
WHERE s.student_id IS NULL;

-- 4. Teachers who teach at least one course
SELECT t.teacher_name
FROM teachers t
RIGHT JOIN courses c ON t.teacher_id = c.teacher_id
GROUP BY t.teacher_name

-- 5. Teacher and course subject match
SELECT t.teacher_name, c.course_name
FROM teachers t
RIGHT JOIN courses c ON t.teacher_id = c.teacher_id
WHERE t.subject IS NOT NULL


-----------------------------------------------------------------------------

------FULL JOIN------

-- 1. All students and courses (even if unmatched)
SELECT s.student_name, c.course_name
FROM students s
FULL JOIN courses c ON s.course_id = c.course_id

-- 2. All courses and teachers (both sides)
SELECT c.course_name, t.teacher_name
FROM courses c
FULL JOIN teachers t ON c.teacher_id = t.teacher_id

-- 3. All students and teachers (via courses)
SELECT s.student_name, t.teacher_name
FROM students s
FULL JOIN courses c ON s.course_id = c.course_id
FULL JOIN teachers t ON c.teacher_id = t.teacher_id;

-- 4. Students without courses OR courses without students
SELECT s.student_name, c.course_name
FROM students s
FULL JOIN courses c ON s.course_id = c.course_id
WHERE s.course_id IS NULL OR c.course_id IS NULL

-- 5. Full join with teacher filter
SELECT t.teacher_name, c.course_name
FROM teachers t
FULL JOIN courses c ON t.teacher_id = c.teacher_id

-----------------------------------------------------------------------------
select * from students
select * from courses
select * from teachers
