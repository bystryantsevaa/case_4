CREATE DATABASE student_courses;
USE student_courses;

-- Таблица со студентами
CREATE TABLE students (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100),
  email VARCHAR(100)
);


-- Таблица с курсами
CREATE TABLE courses (
  course_id INT AUTO_INCREMENT PRIMARY KEY,
  course_name VARCHAR(100),
  start_date DATE,
  end_date DATE
);


-- Таблица с регистрациями
CREATE TABLE registrations (
  registration_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT,
  course_id INT,
  registration_date DATE,
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


-- Добавим данные в таблицы
INSERT INTO students (full_name, email) VALUES
('Иванов Иван', 'ivanov@example.com'),
('Петрова Мария', 'petrova@example.com');

INSERT INTO courses (course_name, start_date, end_date) VALUES
('Python для начинающих', '2025-09-01', '2025-12-01'),
('Базы данных SQL', '2025-09-15', '2025-11-30');
