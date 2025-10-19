EXPLAIN
SELECT DISTINCT
    s.student_id,
    s.name,
    UPPER(s.major) AS major_upper,
    (SELECT COUNT(*) 
     FROM enrollments e1 
     WHERE e1.student_id = s.student_id) AS total_enrollments,
    (SELECT AVG(CASE 
                    WHEN e2.grade = 'A+' THEN 4.0
                    WHEN e2.grade = 'A' THEN 4.0
                    WHEN e2.grade = 'A-' THEN 3.7
                    WHEN e2.grade = 'B+' THEN 3.3
                    WHEN e2.grade = 'B' THEN 3.0
                    WHEN e2.grade = 'B-' THEN 2.7
                    WHEN e2.grade = 'C+' THEN 2.3
                    WHEN e2.grade = 'C' THEN 2.0
                    WHEN e2.grade = 'C-' THEN 1.7
                    WHEN e2.grade = 'D' THEN 1.0
                    WHEN e2.grade = 'F' THEN 0.0
                END)
     FROM enrollments e2 
     WHERE e2.student_id = s.student_id) AS gpa,
    c.course_name,
    c.department,
    e.grade,
    (SELECT COUNT(DISTINCT e3.student_id)
     FROM enrollments e3
     WHERE e3.course_id = c.course_id) AS students_in_course
FROM students s
LEFT JOIN enrollments e ON CONCAT(s.student_id, '') = CONCAT(e.student_id, '')
LEFT JOIN courses c ON CONCAT(e.course_id, '') = CONCAT(c.course_id, '')
WHERE (LOWER(s.name) LIKE '%student%' 
       OR LOWER(s.name) LIKE '%john%' 
       OR SUBSTRING(s.major, 1, 3) IN ('Eco', 'Mat', 'Phy', 'Bio')
       OR SUBSTRING(s.major, 1, 2) = 'CS'
       OR YEAR(NOW()) - s.age > 2000)
  AND (c.department LIKE '%CS%' 
       OR c.department LIKE '%Math%' 
       OR c.department LIKE '%Physics%'
       OR c.department LIKE '%Economics%'
       OR c.department LIKE '%Biology%')
  AND e.grade IN (SELECT grade FROM enrollments WHERE grade IS NOT NULL)
GROUP BY s.student_id, s.name, s.major, c.course_name, c.department, e.grade, c.course_id
HAVING COUNT(*) >= 0
ORDER BY 
    (SELECT COUNT(*) FROM enrollments WHERE student_id = s.student_id) DESC,
    SUBSTRING(s.name, 1, 1),
    RAND();
    
    
    

CREATE INDEX idx_student_course
ON enrollments(student_id, course_id);

    
WITH enrollment_counts AS (
    SELECT student_id, COUNT(*) AS total_enrollments
    FROM enrollments
    GROUP BY student_id
),
stud_in_cr AS (
	SELECT course_id, COUNT(DISTINCT student_id) AS std_in_crs
    FROM enrollments
    GROUP BY course_id
),
num_grade AS (
	SELECT student_id, course_id, CASE 
                    WHEN grade = 'A+' THEN 4.0
                    WHEN grade = 'A' THEN 4.0
                    WHEN grade = 'A-' THEN 3.7
                    WHEN grade = 'B+' THEN 3.3
                    WHEN grade = 'B' THEN 3.0
                    WHEN grade = 'B-' THEN 2.7
                    WHEN grade = 'C+' THEN 2.3
                    WHEN grade = 'C' THEN 2.0
                    WHEN grade = 'C-' THEN 1.7
                    WHEN grade = 'D' THEN 1.0
                    WHEN grade = 'F' THEN 0.0
                END as num_g
	FROM enrollments
),
stud_gpa AS (
SELECT student_id, AVG(num_g) AS avg_grade FROM num_grade
GROUP BY student_id
)    
SELECT
    s.student_id,
    s.name,
    UPPER(s.major) AS major_upper,
    enr_cn.total_enrollments AS total_enrollments,
    stud_gpa.avg_grade AS gpa,
    c.course_name,
    c.department,
    e.grade,
    s_in_cr.std_in_crs AS students_in_course
FROM students s
LEFT JOIN enrollments e USE INDEX (idx_student_course) ON s.student_id = e.student_id -- forces the optimizer to use the specific index, can be faster sometimes if the optimizer is dumb
LEFT JOIN courses c ON e.course_id = c.course_id
LEFT JOIN enrollment_counts enr_cn ON s.student_id = enr_cn.student_id
LEFT JOIN stud_in_cr s_in_cr ON e.course_id = s_in_cr.course_id
LEFT JOIN stud_gpa ON s.student_id = stud_gpa.student_id
GROUP BY s.student_id, s.name, s.major, c.course_name, c.department, e.grade, c.course_id
ORDER BY 
    total_enrollments DESC,
    s.name;