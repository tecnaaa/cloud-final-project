# Script khởi tạo MariaDB (Đã cập nhật thêm CSDL studentdb cho Mở rộng 3)
cat > relational-database-server\init\001_init.sql <<'SQL'
CREATE DATABASE IF NOT EXISTS minicloud;
USE minicloud;
CREATE TABLE IF NOT EXISTS notes(
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO notes(title) VALUES ('Hello from MariaDB!');

-- Yêu cầu mở rộng: studentdb
CREATE DATABASE IF NOT EXISTS studentdb;
USE studentdb;
CREATE TABLE IF NOT EXISTS students(
  id INT PRIMARY KEY AUTO_INCREMENT,
  student_id VARCHAR(10) UNIQUE NOT NULL,
  fullname VARCHAR(100) NOT NULL,
  dob DATE,
  major VARCHAR(50)
);
INSERT INTO students(student_id, fullname, dob, major) VALUES 
('SV001', 'Ho Ten SV 001', '2004-01-15', 'CS'),
('SV002', 'Ho Ten SV 002', '2003-05-20', 'IT'),
('SV003', 'Ho Ten SV 003', '2005-11-10', 'SE');
SQL