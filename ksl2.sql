CREATE DATABASE ksl2;
USE ksl2;

-- Bảng Ngành đào tạo
CREATE TABLE Majors (
    major_id VARCHAR(5) PRIMARY KEY,
    major_name VARCHAR(150) UNIQUE NOT NULL,
    department VARCHAR(100) NOT NULL,
    duration_years INT NOT NULL,
    tuition_fee DECIMAL(15,2) NOT NULL CHECK (tuition_fee > 0),
    status VARCHAR(20) NOT NULL DEFAULT 'Active'
);

-- Bảng thí sinh
CREATE TABLE Candidates (
    candidate_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    hometown VARCHAR(100) NOT NULL,
    birth_year INT
);

-- Bảng hồ sơ đăng ký
CREATE TABLE Applications (
    app_id INT PRIMARY KEY AUTO_INCREMENT,
    candidate_id VARCHAR(5) NOT NULL,
    major_id VARCHAR(5) NOT NULL,
    apply_date DATE NOT NULL,
    priority_score DECIMAL(4,2),
    CONSTRAINT fk_app_candidate FOREIGN KEY (candidate_id) REFERENCES Candidates(candidate_id),
    CONSTRAINT fk_app_major FOREIGN KEY (major_id) REFERENCES Majors(major_id)
);

-- Bảng kết quả xét tuyển
CREATE TABLE Admissions (
    admission_id INT PRIMARY KEY AUTO_INCREMENT,
    app_id INT NOT NULL,
    total_score DECIMAL(4,2) NOT NULL,
    result VARCHAR(50) NOT NULL,
    CONSTRAINT fk_adm_app FOREIGN KEY (app_id) REFERENCES Applications(app_id)
);

-- Phần 2:
INSERT INTO Majors (major_id, major_name, department, duration_years, tuition_fee, status) VALUES 
('M01', 'Công nghệ thông tin', 'CNTT', 4, 30000000.00, 'Active'),
('M02', 'Quản trị kinh doanh', 'Kinh tế', 4, 25000000.00, 'Active'),
('M03', 'Ngôn ngữ Anh', 'Ngoại ngữ', 4, 22000000.00, 'Full'),
('M04', 'Kỹ thuật ô tô', 'Cơ khí', 5, 28000000.00, 'Active'),
('M05', 'Trí tuệ nhân tạo', 'CNTT', 4, 45000000.00, 'Active');

INSERT INTO Candidates (candidate_id, full_name, email, phone, hometown, birth_year) VALUES 
('C01', 'Nguyễn Phan Anh', 'anh.np@gmail.com', '0912345678', 'Hà Nội', 2006),
('C02', 'Trần Thị Mai', 'mai.tt@gmail.com', '0987654321', 'Đà Nẵng', 2006),
('C03', 'Nguyễn Minh Khôi', 'khoi.nm@gmail.com', '0944556677', 'Hải Phòng', 2005),
('C04', 'Lê Bảo Châu', 'chau.lb@gmail.com', '0966112233', 'TP HCM', 2006),
('C05', 'Ngô Quang Đăng', 'dang.nq@gmail.com', '0977889900', 'Cần Thơ', 2006);

INSERT INTO Applications (app_id, candidate_id, major_id, apply_date, priority_score) VALUES 
(1, 'C01', 'M01', '2025-11-10', 0.50),
(2, 'C03', 'M05', '2025-11-12', 0.00),
(3, 'C05', 'M01', '2025-11-15', 1.00),
(4, 'C02', 'M02', '2025-12-01', 0.00),
(5, 'C01', 'M05', '2025-12-05', 0.50),
(6, 'C04', 'M03', '2025-12-10', 0.00);

INSERT INTO Admissions (admission_id, app_id, total_score, result) VALUES 
(1, 1, 27.50, 'Admitted'),
(2, 2, 24.00, 'Pending'),
(3, 3, 29.00, 'Admitted');

-- Cập nhật và xóa

-- 1. Cập nhật quê quán thí sinh C02
UPDATE Candidates SET hometown = 'Quảng Nam' WHERE candidate_id = 'C02';

-- 2. Giảm học phí 10% cho khoa Ngoại ngữ
UPDATE Majors SET tuition_fee = tuition_fee * 0.9 WHERE department = 'Ngoại ngữ';

-- 3. Xóa kết quả xét tuyển bị Rejected
DELETE FROM Admissions WHERE result = 'Rejected';

-- 4. Cập nhật status thành 'Full' cho ngành có học phí trên 40tr
UPDATE Majors SET status = 'Full' WHERE tuition_fee > 40000000;

-- 5. Cập nhật priority_score = 0 cho hồ sơ tháng 11/2025 bị trống
UPDATE Applications 
SET priority_score = 0 
WHERE apply_date BETWEEN '2025-11-01' AND '2025-11-30' AND priority_score IS NULL;

-- Phần 3: cơ bản
-- 1. Ngành học học phí từ 20tr - 30tr
SELECT * FROM Majors WHERE tuition_fee BETWEEN 20000000 AND 30000000;

-- 2. Thí sinh họ 'Nguyễn'
SELECT full_name, email FROM Candidates WHERE full_name LIKE 'Nguyễn %';

-- 3. Sắp xếp học phí giảm dần
SELECT major_name, department, tuition_fee FROM Majors ORDER BY tuition_fee DESC;

-- 4. 3 thí sinh lớn tuổi nhất
SELECT * FROM Candidates ORDER BY birth_year ASC LIMIT 3;

-- 5. Hồ sơ nộp trong tháng 11/2025
SELECT * FROM Applications WHERE apply_date LIKE '2025-11%';

-- 6. Ngành bắt đầu bằng 'Công nghệ' hoặc kết thúc bằng 'Anh'
SELECT * FROM Majors WHERE major_name LIKE 'Công nghệ%' OR major_name LIKE '%Anh';

-- 7. Điểm ưu tiên từ 0.25 đến 0.75
SELECT * FROM Applications WHERE priority_score BETWEEN 0.25 AND 0.75;

-- 8. Thí sinh theo quê quán A-Z
SELECT * FROM Candidates ORDER BY hometown ASC;

-- Nâng cao
-- 2. Thống kê số ngành mỗi khoa
SELECT department, COUNT(*) AS total_majors
FROM Majors
GROUP BY department;

-- 4. Ngành chưa có thí sinh đăng ký
SELECT * FROM Majors 
WHERE major_id NOT IN (SELECT DISTINCT major_id FROM Applications);

-- 7. Ngành có học phí cao nhất
SELECT * FROM Majors ORDER BY tuition_fee DESC LIMIT 1;
