-- 1. students table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

-- 2. attendance table
CREATE TABLE attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    total_classes INT,
    attended_classes INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- 3. performance table
CREATE TABLE performance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course VARCHAR(100),
    score DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- SAMPLE DATA
INSERT INTO students (student_id, name, department) VALUES
(1, 'Alice', 'CSE'),
(2, 'Bob', 'EEE'),
(3, 'Charlie', 'BBA'),
(4, 'David', 'CSE'),
(5, 'Eva', 'CSE');

INSERT INTO attendance (student_id, total_classes, attended_classes) VALUES
(1, 40, 36),
(2, 42, 28),
(3, 38, 38),
(4, 40, 30),
(5, 45, 44);

INSERT INTO performance (student_id, course, score) VALUES
(1, 'Database Systems', 85),
(1, 'Operating Systems', 78),
(2, 'Circuits', 45),
(3, 'Marketing', 92),
(4, 'Algorithms', 49),
(5, 'AI', 95),
(5, 'ML', 88);

---------------------------------------------------------
-- QUERIES (Modified but same result)
---------------------------------------------------------

-- Q1: Display all students’ names, IDs, and departments.
SELECT 
    student_id, 
    name, 
    department 
FROM students;

-- Q2: Calculate attendance percentage for each student.
SELECT 
    student_id,
    ROUND((attended_classes / total_classes) * 100, 2) AS attendance_percentage
FROM attendance;

-- Q3: Show students with attendance below 75%.
SELECT 
    s.name, 
    ROUND((a.attended_classes / a.total_classes) * 100, 2) AS attendance_percentage
FROM students AS s
INNER JOIN attendance AS a ON a.student_id = s.student_id
WHERE (a.attended_classes / a.total_classes) * 100 < 75;

-- Q4: Find average score for each student.
SELECT 
    s.name,
    AVG(p.score) AS avg_score
FROM performance AS p
JOIN students AS s ON p.student_id = s.student_id
GROUP BY s.student_id;

-- Q5: Display names and courses of students who scored less than 50.
SELECT 
    s.name,
    p.course,
    p.score
FROM performance p
JOIN students s ON s.student_id = p.student_id
WHERE p.score < 50;

-- Q6: List all students with perfect (100%) attendance.
SELECT 
    s.name
FROM students s
JOIN attendance a ON s.student_id = a.student_id
WHERE a.attended_classes = a.total_classes;

-- Q7: Find top 3 students with the highest average score.
SELECT 
    s.name,
    AVG(p.score) AS avg_score
FROM performance p
JOIN students s ON s.student_id = p.student_id
GROUP BY s.student_id
ORDER BY avg_score DESC
LIMIT 3;

-- Q8: Display names of CSE students with average score above 80.
SELECT 
    s.name,
    AVG(p.score) AS avg_score
FROM performance p
JOIN students s ON s.student_id = p.student_id
WHERE s.department = 'CSE'
GROUP BY s.student_id
HAVING AVG(p.score) > 80;

-- Q9: Show courses where no student scored more than 90.
SELECT 
    course
FROM performance
GROUP BY course
HAVING MAX(score) <= 90;

-- Q10: Identify “at-risk” students (attendance <75% and avg score <50).
SELECT 
    s.name,
    ROUND((a.attended_classes / a.total_classes) * 100, 2) AS attendance_percentage,
    AVG(p.score) AS avg_score
FROM students s
JOIN attendance a ON s.student_id = a.student_id
JOIN performance p ON s.student_id = p.student_id
GROUP BY s.student_id, s.name, a.attended_classes, a.total_classes
HAVING (a.attended_classes / a.total_classes) * 100 < 75
   AND AVG(p.score) < 50;
