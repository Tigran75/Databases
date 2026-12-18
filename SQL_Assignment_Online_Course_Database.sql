CREATE TABLE students (
    student_id  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name  VARCHAR(100) NOT NULL,
    last_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(255) NOT NULL UNIQUE,
    birth_date  DATE NOT NULL
);

CREATE TABLE teachers (
    teacher_id  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name  VARCHAR(100) NOT NULL,
    last_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE courses (
    course_id   INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    teacher_id  INT NOT NULL,
    course_name VARCHAR(200) NOT NULL,
    description TEXT,
    price       NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    CONSTRAINT c_teacher_ref
        FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE enrollments (
    enrollment_id   INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id      INT NOT NULL,
    course_id       INT NOT NULL,
    enrollment_date DATE NOT NULL,
    CONSTRAINT e_student_ref
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT e_course_ref
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT e_unique_pair
        UNIQUE (student_id, course_id)
);

INSERT INTO students (first_name, last_name, email, birth_date) VALUES
    ('Aram',   'Hakobyan',   'aram.hakobyan.demo@invalid.local',   '2002-04-12'),
    ('Mane',   'Grigoryan',  'mane.grigoryan.demo@invalid.local',  '2000-09-23'),
    ('Narek',  'Vardanyan',  'narek.vardanyan.demo@invalid.local', '2003-01-15'),
    ('Lilit',  'Ghazaryan',  'lilit.ghazaryan.demo@invalid.local', '1999-11-05'),
    ('Tigran', 'Mkrtchyan',  'tigran.mkrtchyan.demo@invalid.local','2001-07-30');

INSERT INTO teachers (first_name, last_name, email) VALUES
    ('Arman', 'Karapetyan',  'arman.karapetyan.demo@invalid.local'),
    ('Ani',   'Baghdasaryan','ani.baghdasaryan.demo@invalid.local'),
    ('Hayk',  'Harutyunyan', 'hayk.harutyunyan.demo@invalid.local');

INSERT INTO courses (teacher_id, course_name, description, price) VALUES
    (1, 'Relational Databases & SQL', 'Design schemas, write joins, and optimize queries.', 79.00),
    (1, 'Data Modeling Fundamentals', 'ER diagrams, normalization, and constraints.',       45.00),
    (2, 'Python for Data Analysis',   'Pandas, NumPy, and exploratory workflows.',         99.00),
    (3, 'Intro to Web APIs',          'REST principles, authentication, and testing.',       0.00);

INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
    (1, 1, '2026-09-01'),
    (1, 2, '2026-09-03'),
    (2, 1, '2026-09-02'),
    (2, 3, '2026-09-05'),
    (3, 1, '2026-09-04'),
    (3, 4, '2026-09-06'),
    (4, 3, '2026-09-07'),
    (5, 4, '2026-09-08');

SELECT student_id, first_name, last_name, email, birth_date
FROM students;

SELECT
    cr.course_id,
    cr.course_name,
    cr.price,
    tc.first_name AS instructor_first,
    tc.last_name  AS instructor_last
FROM courses cr
JOIN teachers tc
    ON cr.teacher_id = tc.teacher_id;

SELECT
    st.student_id,
    st.first_name,
    st.last_name,
    st.email,
    en.enrollment_date
FROM enrollments en
JOIN students st
    ON en.student_id = st.student_id
WHERE en.course_id = 1;

SELECT
    cr.course_id,
    cr.course_name,
    cr.price,
    en.enrollment_date
FROM enrollments en
JOIN courses cr
    ON en.course_id = cr.course_id
WHERE en.student_id = 1;

SELECT
    cr.course_id,
    cr.course_name,
    COUNT(en.student_id) AS student_total
FROM courses cr
LEFT JOIN enrollments en
    ON cr.course_id = en.course_id
GROUP BY cr.course_id, cr.course_name;

SELECT course_id, course_name, description, price
FROM courses
WHERE price > 50;

SELECT student_id, first_name, last_name, email, birth_date
FROM students
ORDER BY last_name;

CREATE VIEW course_students AS
SELECT
    cr.course_name,
    st.first_name AS learner_first,
    st.last_name  AS learner_last,
    en.enrollment_date
FROM enrollments en
JOIN courses cr
    ON en.course_id = cr.course_id
JOIN students st
    ON en.student_id = st.student_id;
