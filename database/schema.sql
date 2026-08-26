CREATE DATABASE IF NOT EXISTS fods_lms
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE fods_lms;

CREATE TABLE roles (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    role_code VARCHAR(30) NOT NULL UNIQUE,
    role_name VARCHAR(60) NOT NULL
);

CREATE TABLE users (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    role_id INT UNSIGNED NOT NULL,
    name VARCHAR(120) NOT NULL,
    email VARCHAR(160) NOT NULL UNIQUE,
    roll_no VARCHAR(60) NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    last_login DATETIME NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_users_role
        FOREIGN KEY (role_id) REFERENCES roles(id)
);

CREATE TABLE courses (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(30) NOT NULL UNIQUE,
    course_name VARCHAR(180) NOT NULL,
    description TEXT NULL,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE course_enrollments (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    course_id INT UNSIGNED NOT NULL,
    student_id INT UNSIGNED NOT NULL,
    enrolled_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('active','completed','withdrawn') NOT NULL DEFAULT 'active',
    UNIQUE KEY uq_course_student (course_id, student_id),
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES courses(id),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES users(id)
);

CREATE TABLE chapters (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    course_id INT UNSIGNED NOT NULL,
    chapter_no INT UNSIGNED NOT NULL,
    title VARCHAR(180) NOT NULL,
    description TEXT NULL,
    display_order INT UNSIGNED NOT NULL DEFAULT 1,
    is_published TINYINT(1) NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_course_chapter_no (course_id, chapter_no),
    CONSTRAINT fk_chapter_course
        FOREIGN KEY (course_id) REFERENCES courses(id)
        ON DELETE CASCADE
);

CREATE TABLE lessons (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    chapter_id INT UNSIGNED NOT NULL,
    lesson_no VARCHAR(20) NULL,
    title VARCHAR(180) NOT NULL,
    content LONGTEXT NULL,
    lesson_order INT UNSIGNED NOT NULL DEFAULT 1,
    estimated_minutes INT UNSIGNED NOT NULL DEFAULT 10,
    is_published TINYINT(1) NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_lesson_chapter
        FOREIGN KEY (chapter_id) REFERENCES chapters(id)
        ON DELETE CASCADE
);

CREATE TABLE lesson_progress (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    student_id INT UNSIGNED NOT NULL,
    lesson_id INT UNSIGNED NOT NULL,
    status ENUM('not_started','in_progress','completed')
        NOT NULL DEFAULT 'not_started',
    started_at DATETIME NULL,
    completed_at DATETIME NULL,
    time_spent_seconds INT UNSIGNED NOT NULL DEFAULT 0,
    last_position INT UNSIGNED NOT NULL DEFAULT 0,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_student_lesson (student_id, lesson_id),
    CONSTRAINT fk_progress_student
        FOREIGN KEY (student_id) REFERENCES users(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_progress_lesson
        FOREIGN KEY (lesson_id) REFERENCES lessons(id)
        ON DELETE CASCADE
);

CREATE TABLE quizzes (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    chapter_id INT UNSIGNED NULL,
    course_id INT UNSIGNED NOT NULL,
    title VARCHAR(180) NOT NULL,
    quiz_type ENUM('chapter','final') NOT NULL DEFAULT 'chapter',
    questions_per_attempt INT UNSIGNED NOT NULL DEFAULT 10,
    pass_percentage DECIMAL(5,2) NOT NULL DEFAULT 60.00,
    max_attempts INT UNSIGNED NULL DEFAULT 3,
    duration_minutes INT UNSIGNED NULL DEFAULT 15,
    is_published TINYINT(1) NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_quiz_course
        FOREIGN KEY (course_id) REFERENCES courses(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_quiz_chapter
        FOREIGN KEY (chapter_id) REFERENCES chapters(id)
        ON DELETE CASCADE
);

CREATE TABLE questions (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    course_id INT UNSIGNED NOT NULL,
    chapter_id INT UNSIGNED NULL,
    question_text TEXT NOT NULL,
    question_type ENUM('mcq_single','true_false','mcq_multiple','numeric')
        NOT NULL DEFAULT 'mcq_single',
    difficulty ENUM('easy','moderate','application')
        NOT NULL DEFAULT 'easy',
    numeric_answer DECIMAL(18,6) NULL,
    numeric_tolerance DECIMAL(18,6) NULL,
    explanation TEXT NULL,
    marks DECIMAL(6,2) NOT NULL DEFAULT 1.00,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_question_course
        FOREIGN KEY (course_id) REFERENCES courses(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_question_chapter
        FOREIGN KEY (chapter_id) REFERENCES chapters(id)
        ON DELETE CASCADE
);

CREATE TABLE question_options (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    question_id BIGINT UNSIGNED NOT NULL,
    option_text TEXT NOT NULL,
    is_correct TINYINT(1) NOT NULL DEFAULT 0,
    display_order INT UNSIGNED NOT NULL DEFAULT 1,
    CONSTRAINT fk_option_question
        FOREIGN KEY (question_id) REFERENCES questions(id)
        ON DELETE CASCADE
);

CREATE TABLE quiz_attempts (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    quiz_id INT UNSIGNED NOT NULL,
    student_id INT UNSIGNED NOT NULL,
    attempt_no INT UNSIGNED NOT NULL,
    started_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    submitted_at DATETIME NULL,
    score DECIMAL(8,2) NOT NULL DEFAULT 0,
    total_marks DECIMAL(8,2) NOT NULL DEFAULT 0,
    percentage DECIMAL(5,2) NOT NULL DEFAULT 0,
    passed TINYINT(1) NOT NULL DEFAULT 0,
    status ENUM('in_progress','submitted','expired')
        NOT NULL DEFAULT 'in_progress',
    CONSTRAINT fk_attempt_quiz
        FOREIGN KEY (quiz_id) REFERENCES quizzes(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_attempt_student
        FOREIGN KEY (student_id) REFERENCES users(id)
        ON DELETE CASCADE,
    UNIQUE KEY uq_quiz_student_attempt (quiz_id, student_id, attempt_no)
);

CREATE TABLE quiz_attempt_questions (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    attempt_id BIGINT UNSIGNED NOT NULL,
    question_id BIGINT UNSIGNED NOT NULL,
    question_order INT UNSIGNED NOT NULL,
    marks_available DECIMAL(6,2) NOT NULL DEFAULT 1.00,
    UNIQUE KEY uq_attempt_question (attempt_id, question_id),
    CONSTRAINT fk_attempt_question_attempt
        FOREIGN KEY (attempt_id) REFERENCES quiz_attempts(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_attempt_question_question
        FOREIGN KEY (question_id) REFERENCES questions(id)
        ON DELETE CASCADE
);

CREATE TABLE quiz_answers (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    attempt_id BIGINT UNSIGNED NOT NULL,
    question_id BIGINT UNSIGNED NOT NULL,
    answer_text TEXT NULL,
    is_correct TINYINT(1) NOT NULL DEFAULT 0,
    marks_awarded DECIMAL(6,2) NOT NULL DEFAULT 0,
    answered_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_answer_attempt_question (attempt_id, question_id),
    CONSTRAINT fk_answer_attempt
        FOREIGN KEY (attempt_id) REFERENCES quiz_attempts(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_answer_question
        FOREIGN KEY (question_id) REFERENCES questions(id)
        ON DELETE CASCADE
);

CREATE TABLE quiz_answer_options (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    quiz_answer_id BIGINT UNSIGNED NOT NULL,
    option_id BIGINT UNSIGNED NOT NULL,
    UNIQUE KEY uq_answer_option (quiz_answer_id, option_id),
    CONSTRAINT fk_qao_answer
        FOREIGN KEY (quiz_answer_id) REFERENCES quiz_answers(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_qao_option
        FOREIGN KEY (option_id) REFERENCES question_options(id)
        ON DELETE CASCADE
);

CREATE TABLE announcements (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    course_id INT UNSIGNED NOT NULL,
    title VARCHAR(180) NOT NULL,
    message TEXT NOT NULL,
    published_at DATETIME NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_announcement_course
        FOREIGN KEY (course_id) REFERENCES courses(id)
        ON DELETE CASCADE
);

INSERT INTO roles (role_code, role_name) VALUES
('ADMIN', 'Administrator'),
('STUDENT', 'Student');

INSERT INTO courses (course_code, course_name, description, is_active)
VALUES (
    'FODS101',
    'Foundations of Data Science with Python',
    'A self-learning foundation course covering Python, data handling, exploration, visualization and basic statistical analysis.',
    1
);

INSERT INTO chapters
(course_id, chapter_no, title, description, display_order, is_published)
VALUES
(1, 1, 'Introduction to Data Science', 'Data, information, data science and the basic data science workflow.', 1, 1),
(1, 2, 'Python Fundamentals for Data Science', 'Python syntax, variables, data types, containers, conditions, loops and functions.', 2, 1),
(1, 3, 'Working with NumPy', 'Arrays, indexing, vectorized operations and basic numerical computation.', 3, 1),
(1, 4, 'Introduction to Pandas', 'Series, DataFrames, indexing and fundamental tabular data operations.', 4, 1),
(1, 5, 'Importing and Understanding Data', 'Reading CSV and Excel data and understanding dataset structure.', 5, 1),
(1, 6, 'Data Selection, Filtering and Sorting', 'Selecting observations and variables and arranging data.', 6, 1),
(1, 7, 'Data Cleaning', 'Missing values, duplicates, inconsistent values and basic quality checks.', 7, 1),
(1, 8, 'Data Transformation and Feature Preparation', 'Creating, transforming and preparing variables for analysis.', 8, 1),
(1, 9, 'Exploratory Data Analysis', 'Summaries, distributions, relationships and exploratory reasoning.', 9, 1),
(1, 10, 'Data Visualization', 'Clear visual communication using common charts and plots.', 10, 1),
(1, 11, 'Foundations of Statistical Data Analysis', 'Descriptive statistics and introductory statistical reasoning.', 11, 1),
(1, 12, 'The Data Science Workflow', 'Bringing data acquisition, cleaning, exploration, analysis and communication together.', 12, 1);
