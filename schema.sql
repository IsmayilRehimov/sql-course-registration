DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id VARCHAR(10) PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    dept_building VARCHAR(50) NOT NULL
);

CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(100) NOT NULL,
    dept_id VARCHAR(10) NOT NULL,
    CONSTRAINT fk_instructors_department
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE students (
    student_id VARCHAR(20) PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    student_email VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE student_phones (
    student_id VARCHAR(20) NOT NULL,
    phone VARCHAR(25) NOT NULL,
    CONSTRAINT pk_student_phones
        PRIMARY KEY (student_id, phone),
    CONSTRAINT fk_student_phones_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
);

CREATE TABLE courses (
    course_code VARCHAR(20) PRIMARY KEY,
    course_title VARCHAR(120) NOT NULL,
    credits INT NOT NULL CHECK (credits BETWEEN 1 AND 6),
    dept_id VARCHAR(10) NOT NULL,
    instructor_id INT NOT NULL,
    CONSTRAINT fk_courses_department
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

CREATE TABLE enrollments (
    student_id VARCHAR(20) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    semester VARCHAR(30) NOT NULL,
    grade INT CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT pk_enrollments
        PRIMARY KEY (student_id, course_code, semester),
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_code) REFERENCES courses(course_code)
);