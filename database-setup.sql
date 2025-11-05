-- ================================================
-- Student Management System - Database Setup
-- ================================================

-- Create database
CREATE DATABASE IF NOT EXISTS rubal
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Use the database
USE rubal;

-- ================================================
-- Note: Hibernate will automatically create the 
-- students table based on the Student entity
-- ================================================

-- However, if you want to create it manually:
-- CREATE TABLE IF NOT EXISTS students (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     name VARCHAR(100) NOT NULL,
--     email VARCHAR(100) NOT NULL UNIQUE,
--     course VARCHAR(50),
--     phone VARCHAR(15),
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
--     INDEX idx_email (email),
--     INDEX idx_name (name)
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ================================================
-- Insert Sample Data (Optional)
-- ================================================
INSERT INTO students (name, email, course, phone) VALUES
('Rahul Kumar', 'rahul.kumar@example.com', 'B.Tech Computer Science', '9876543210'),
('Priya Sharma', 'priya.sharma@example.com', 'BCA', '9876543211'),
('Amit Singh', 'amit.singh@example.com', 'MCA', '9876543212'),
('Sneha Gupta', 'sneha.gupta@example.com', 'B.Tech IT', '9876543213'),
('Vikram Patel', 'vikram.patel@example.com', 'MBA', '9876543214'),
('Anjali Verma', 'anjali.verma@example.com', 'B.Tech ECE', '9876543215'),
('Rohit Mehta', 'rohit.mehta@example.com', 'M.Tech', '9876543216'),
('Neha Reddy', 'neha.reddy@example.com', 'BBA', '9876543217'),
('Karan Malhotra', 'karan.malhotra@example.com', 'B.Tech Mechanical', '9876543218'),
('Pooja Desai', 'pooja.desai@example.com', 'M.Sc', '9876543219');

-- ================================================
-- Verify Setup
-- ================================================
SHOW TABLES;
SELECT COUNT(*) AS total_students FROM students;
SELECT * FROM students LIMIT 5;

-- ================================================
-- Additional Useful Queries
-- ================================================

-- View all students
-- SELECT * FROM students ORDER BY id DESC;

-- Search students by name
-- SELECT * FROM students WHERE name LIKE '%kumar%';

-- Search students by course
-- SELECT * FROM students WHERE course LIKE '%Tech%';

-- Count students by course
-- SELECT course, COUNT(*) as count 
-- FROM students 
-- GROUP BY course 
-- ORDER BY count DESC;

-- Delete all records (use with caution!)
-- DELETE FROM students;

-- Drop table (use with caution!)
-- DROP TABLE IF EXISTS students;

-- Drop database (use with caution!)
-- DROP DATABASE IF EXISTS rubal;