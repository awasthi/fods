# Foundations of Data Science LMS — Version 1

A lightweight PHP/MySQL LMS starter for a self-learning course.

## Included in Version 1

- PHP 8 MVC starter
- MySQL schema
- Student and Admin roles
- Secure password hashing/verification
- Login/logout
- Student dashboard
- Admin dashboard
- Course and 12 chapter seed data
- Lesson progress data model
- Quiz/question/attempt schema ready for Version 2

## Requirements

- PHP 8.1+
- MySQL 8+ or compatible MariaDB
- Apache with `mod_rewrite`
- PDO MySQL extension

## Setup

1. Copy the project into your web server directory.
2. Edit `config/database.php`.
3. Import `database/schema.sql`.
4. Run:

   ```bash
   php database/create_demo_users.php
   ```

5. Edit `BASE_URL` in `config/config.php`.

Example if served as:

`http://localhost/fods_lms_v1/public`

then leave the default value.

6. Open:

`http://localhost/fods_lms_v1/public/login`

## Demo Accounts

Admin:

- Email: `admin@example.com`
- Password: `Admin@123`

Student:

- Email: `student@example.com`
- Password: `Student@123`

Change the passwords after testing.

## Next Version

Version 2 should implement:

- Course/chapter page
- Lesson page
- lesson completion
- resume learning
- chapter locking/unlocking
- 10-question randomized quiz
- automatic grading
- quiz result explanations
- attempt history
