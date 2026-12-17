-- Q1: Bütün tələbələri ada görə sırala (A → Z).
SELECT student_id, student_name, student_email
FROM students
ORDER BY student_name ASC;


-- Q2: Krediti 4 və daha çox olan bütün kursları göstər.
SELECT course_code, course_title, credits, dept_id
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code ASC;


-- Q3: Adı 'S' hərfi ilə başlayan tələbələri tap (LIKE).
SELECT student_id, student_name, student_email
FROM students
WHERE student_name LIKE 'S%'
ORDER BY student_name;


-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə göstər (JOIN).
SELECT
    s.student_name,
    c.course_title,
    e.semester,
    e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_code = c.course_code
ORDER BY s.student_name, e.semester, e.grade DESC;


-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə göstər.
SELECT
    c.course_code,
    c.course_title,
    c.credits,
    d.dept_name,
    i.instructor_name
FROM courses c
JOIN departments d ON c.dept_id = d.dept_id
JOIN instructors i ON c.instructor_id = i.instructor_id
ORDER BY c.course_code;


-- Q6: Hər kursdakı tələbələrin sayını göstər, 0 tələbəsi olan kurslar daxil (LEFT JOIN + GROUP BY).
SELECT
    c.course_code,
    c.course_title,
    COUNT(e.student_id) AS enrolled_count
FROM courses c
LEFT JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.course_title
ORDER BY enrolled_count DESC, c.course_code;


-- Q7: Hər kursun orta qiymətini göstər, yalnız ən azı 3 tələbəsi olan kurslar üçün (HAVING).
SELECT
    c.course_code,
    c.course_title,
    COUNT(e.student_id) AS enrolled_count,
    ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c
JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.course_title
HAVING COUNT(e.student_id) >= 3
ORDER BY avg_grade DESC;


-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tap.
SELECT
    s.student_id,
    s.student_name,
    COUNT(e.course_code) AS fall_course_count
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.student_name
HAVING COUNT(e.course_code) > 3
ORDER BY fall_course_count DESC, s.student_id;


-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tap (alt sorğu).
SELECT
    s.student_id,
    s.student_name,
    ROUND(AVG(e.grade), 2) AS avg_grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY avg_grade DESC;


-- Q10: Hər tələbənin Payız 2026-da götürdüyü ümumi krediti çoxdan aza doğru göstər.
SELECT
    s.student_id,
    s.student_name,
    SUM(c.credits) AS total_credits
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_code = c.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.student_name
ORDER BY total_credits DESC, s.student_id;


-- Q11: UPDATE: S102 tələbəsinin DATA101 kursundakı səhv qiymətini düzəlt.
-- Əvvəl yoxla:
SELECT student_id, course_code, semester, grade
FROM enrollments
WHERE student_id = 'S102' AND course_code = 'DATA101' AND semester = 'Payız 2026';

UPDATE enrollments
SET grade = 75
WHERE student_id = 'S102' AND course_code = 'DATA101' AND semester = 'Payız 2026';

-- Sonra yoxla:
SELECT student_id, course_code, semester, grade
FROM enrollments
WHERE student_id = 'S102' AND course_code = 'DATA101' AND semester = 'Payız 2026';


-- Q12: DELETE: S114 tələbəsi ENG205 kursundan çıxır, həmin qeydiyyatı sil.
-- Silməzdən əvvəl yoxla:
SELECT student_id, course_code, semester, grade
FROM enrollments
WHERE student_id = 'S114' AND course_code = 'ENG205' AND semester = 'Payız 2026';

DELETE FROM enrollments
WHERE student_id = 'S114' AND course_code = 'ENG205' AND semester = 'Payız 2026';

-- Silindikdən sonra yoxla (nəticə boş olmalıdır):
SELECT student_id, course_code, semester, grade
FROM enrollments
WHERE student_id = 'S114' AND course_code = 'ENG205' AND semester = 'Payız 2026';