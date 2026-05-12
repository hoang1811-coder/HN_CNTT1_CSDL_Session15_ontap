DROP DATABASE IF EXISTS ArmyManagement;
CREATE DATABASE ArmyManagement;
USE ArmyManagement;

-- =========================================
-- 1. BẢNG UNITS (Đơn vị)
-- =========================================
CREATE TABLE UNITS (
    unit_id INT PRIMARY KEY AUTO_INCREMENT,
    unit_name VARCHAR(100) NOT NULL,
    location VARCHAR(200) NOT NULL,
    commander_name VARCHAR(100) NOT NULL
);

-- =========================================
-- 2. BẢNG SOLDIERS (Quân nhân)
-- =========================================
CREATE TABLE SOLDIERS (
    soldier_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    rank_level VARCHAR(50),
    phone_number VARCHAR(15) UNIQUE,
    unit_id INT,
    birth_date DATE,

    CONSTRAINT fk_soldier_unit
        FOREIGN KEY (unit_id)
        REFERENCES UNITS(unit_id),

    CONSTRAINT chk_birth_date
        CHECK (birth_date < CURRENT_DATE)
);

-- =========================================
-- 3. BẢNG MISSIONS (Nhiệm vụ)
-- =========================================
CREATE TABLE MISSIONS (
    mission_id INT PRIMARY KEY AUTO_INCREMENT,
    mission_name VARCHAR(150) NOT NULL,
    start_date DATE,
    budget DECIMAL(15,2),

    status ENUM('Planned', 'Ongoing', 'Completed'),

    CONSTRAINT chk_budget
        CHECK (budget > 0)
);

-- =========================================
-- 4. BẢNG ASSIGNMENTS (Phân công)
-- =========================================
CREATE TABLE ASSIGNMENTS (
    assignment_id INT PRIMARY KEY AUTO_INCREMENT,
    soldier_id INT,
    mission_id INT,
    role VARCHAR(100),
    assigned_date DATE DEFAULT (CURRENT_DATE),

    CONSTRAINT fk_assignment_soldier
        FOREIGN KEY (soldier_id)
        REFERENCES SOLDIERS(soldier_id),

    CONSTRAINT fk_assignment_mission
        FOREIGN KEY (mission_id)
        REFERENCES MISSIONS(mission_id)
);

-- =========================================
-- 5. BẢNG TRAINING_LOG (Nhật ký huấn luyện)
-- =========================================
CREATE TABLE TRAINING_LOG (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    soldier_id INT,
    activity_name VARCHAR(150),
    result_score DECIMAL(3,1) DEFAULT 5.0,
    log_date DATE,

    CONSTRAINT fk_training_soldier
        FOREIGN KEY (soldier_id)
        REFERENCES SOLDIERS(soldier_id),

    CONSTRAINT chk_result_score
        CHECK (result_score BETWEEN 0.0 AND 10.0)
);

-- =========================================
-- INSERT DỮ LIỆU BẢNG UNITS
-- =========================================
INSERT INTO UNITS (unit_id, unit_name, location, commander_name)
VALUES
(1, 'Sư đoàn Bộ binh 1', 'Hà Nội', 'Nguyễn Chí Thanh'),
(2, 'Lữ đoàn Đặc công 2', 'Nha Trang', 'Phạm Văn Trà'),
(3, 'Trung đoàn Pháo binh 3', 'Đà Nẵng', 'Trần Can'),
(4, 'Sư đoàn Không quân 4', 'Biên Hòa', 'Lê Trọng Tấn'),
(5, 'Bộ tư lệnh Vùng 5 Hải quân', 'Phú Quốc', 'Nguyễn Văn Hiến');

-- =========================================
-- INSERT DỮ LIỆU BẢNG SOLDIERS
-- =========================================
INSERT INTO SOLDIERS
(soldier_id, full_name, rank_level, phone_number, unit_id, birth_date)
VALUES
(101, 'Nguyễn Văn Quyết', 'Thượng úy', '090111222', 1, '1995-05-15'),
(102, 'Trần Minh Chiến', 'Trung úy', '090333444', 1, '1998-11-20'),
(103, 'Lê Hồng Anh', 'Thiếu tá', '091555666', 2, '1985-02-10'),
(104, 'Phạm Đức Thắng', 'Thượng úy', '098777888', 3, '2001-07-25'),
(105, 'Hoàng Phi Hổ', 'Binh nhất', '097999000', 5, '2003-12-30');

-- =========================================
-- INSERT DỮ LIỆU BẢNG MISSIONS
-- =========================================
INSERT INTO MISSIONS
(mission_id, mission_name, start_date, budget, status)
VALUES
(501, 'Chiến dịch Xanh', '2024-01-01', 600000000, 'Ongoing'),
(502, 'Cứu hộ bão lũ', '2024-05-10', 200000000, 'Completed'),
(503, 'Chiến dịch Biên giới', '2024-06-15', 1500000000, 'Planned'),
(504, 'Diễn tập thực địa', '2024-03-20', 450000000, 'Completed'),
(505, 'Tuần tra biển đảo', '2024-02-15', 800000000, 'Ongoing');

-- =========================================
-- INSERT DỮ LIỆU BẢNG ASSIGNMENTS
-- =========================================
INSERT INTO ASSIGNMENTS
(assignment_id, soldier_id, mission_id, role, assigned_date)
VALUES
(1, 101, 501, 'Chỉ huy mũi nhọn', '2024-01-01'),
(2, 102, 501, 'Trinh sát', '2024-01-01'),
(3, 103, 502, 'Đội trưởng cứu hộ', '2024-05-10'),
(4, 104, 504, 'Pháo thủ', '2024-03-20'),
(5, 105, 505, 'Tuần tra viên', '2024-02-15');

-- =========================================
-- INSERT DỮ LIỆU BẢNG TRAINING_LOG
-- =========================================
INSERT INTO TRAINING_LOG
(log_id, soldier_id, activity_name, result_score, log_date)
VALUES
(1, 101, 'Bắn súng AK47', 9.5, '2024-01-10'),
(2, 102, 'Chạy vũ trang 10km', 4.5, '2023-12-15'),
(3, 103, 'Chiến thuật đặc công', 8.0, '2024-02-20'),
(4, 104, 'Kỹ thuật pháo binh', 2.5, '2023-11-05'),
(5, 105, 'Bơi sinh tồn', 7.0, '2024-03-01');

-- =========================================
-- CÂU 1
-- Tăng budget thêm 15% cho nhiệm vụ
-- có trạng thái Ongoing và budget < 500 triệu
-- =========================================
UPDATE MISSIONS
SET budget = budget * 1.15
WHERE status = 'Ongoing'
  AND budget < 500000000;

-- =========================================
-- CÂU 2
-- Xóa training_log có điểm < 3.0
-- và trước năm 2024
-- =========================================
DELETE FROM TRAINING_LOG
WHERE result_score < 3.0
  AND YEAR(log_date) < 2024;

-- =========================================
-- CÂU 3
-- Liệt kê quân nhân có cấp bậc Thượng úy
-- hoặc thuộc đơn vị ID = 1
-- =========================================
SELECT full_name, rank_level, unit_id
FROM SOLDIERS
WHERE rank_level = 'Thượng úy'
   OR unit_id = 1;

-- =========================================
-- CÂU 4
-- Tìm nhiệm vụ có budget từ 100 triệu đến 1 tỷ
-- và tên bắt đầu bằng "Chiến dịch"
-- =========================================
SELECT *
FROM MISSIONS
WHERE budget BETWEEN 100000000 AND 1000000000
  AND mission_name LIKE 'Chiến dịch%';

-- CÂU 5

SELECT *
FROM SOLDIERS
ORDER BY birth_date ASC
LIMIT 3 OFFSET 3;

-- CÂU 6
SELECT s.full_name,
       u.unit_name,
       m.mission_name,
       a.role
FROM ASSIGNMENTS AS a
JOIN SOLDIERS AS s
    ON a.soldier_id = s.soldier_id
JOIN UNITS AS u
    ON s.unit_id = u.unit_id
JOIN MISSIONS AS m
    ON a.mission_id = m.mission_id;
    
-- câu 7
SELECT
    u.unit_name,
    SUM(m.budget) AS total_budget
FROM ASSIGNMENTS a
JOIN SOLDIERS s
    ON a.soldier_id = s.soldier_id
JOIN UNITS u
    ON s.unit_id = u.unit_id
JOIN MISSIONS m
    ON a.mission_id = m.mission_id
WHERE m.status = 'Completed'
GROUP BY u.unit_name
HAVING SUM(m.budget) > 1000000000;

-- câu 8
SELECT
    s.soldier_id,
    s.full_name,
    AVG(t.result_score) AS avg_score
FROM SOLDIERS s
JOIN TRAINING_LOG t
    ON s.soldier_id = t.soldier_id
GROUP BY s.soldier_id, s.full_name
ORDER BY avg_score DESC
LIMIT 1;

-- câu 9
CREATE INDEX idx_fullname
ON SOLDIERS(full_name);

CREATE INDEX idx_ranklevel
ON SOLDIERS(rank_level);

-- câu 10
CREATE VIEW vw_UnitSummary AS
SELECT
    u.unit_name,
    COUNT(DISTINCT s.soldier_id) AS total_soldiers,
    COUNT(DISTINCT a.mission_id) AS total_missions
FROM UNITS u
LEFT JOIN SOLDIERS s
    ON u.unit_id = s.unit_id
LEFT JOIN ASSIGNMENTS a
    ON s.soldier_id = a.soldier_id
GROUP BY u.unit_name;

-- câu 11
DELIMITER //

CREATE TRIGGER trg_mission_completed
AFTER UPDATE ON MISSIONS
FOR EACH ROW
BEGIN

    IF NEW.status = 'Completed'
       AND OLD.status <> 'Completed' THEN

        INSERT INTO TRAINING_LOG (
            log_id,
            soldier_id,
            activity_name,
            result_score,
            log_date
        )

        SELECT
            FLOOR(RAND()*100000),
            a.soldier_id,
            'Mission Accomplished',
            10.0,
            CURDATE()
        FROM ASSIGNMENTS a
        WHERE a.mission_id = NEW.mission_id;

    END IF;

END //

DELIMITER ;

-- câu 12
DELIMITER //

CREATE TRIGGER trg_default_rank
BEFORE INSERT ON SOLDIERS
FOR EACH ROW
BEGIN

    IF NEW.rank_level IS NULL
       OR NEW.rank_level = '' THEN

        SET NEW.rank_level = 'Binh nhì';

    END IF;

END //

DELIMITER ;
    
    
    