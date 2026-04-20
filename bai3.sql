CREATE DATABASE Driver_Management;
USE Driver_Management;

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL, 
    trust_score INT CHECK(trust_score > 0),
    distance_km FLOAT,
    last_active DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Drivers (driver_name, status, trust_score, distance_km)
VALUES 
('Nguyễn Văn A', 'BUSY', 85, 1.2),
('Trần Thị B', 'AVAILABLE', 90, 1.5),
('Lê Văn C', 'AVAILABLE', 80, 1.5), 
('Phạm Văn D', 'BUSY', 95, 0.5),      
('Hoàng Văn E', 'AVAILABLE', 75, 0.8), 
('Ngô Thị F', 'AVAILABLE', 88, 2.0);

SELECT driver_name, status, trust_score, distance_km
FROM Drivers 
WHERE status = 'AVAILABLE' 
AND trust_score >= 80
ORDER BY distance_km ASC , trust_score DESC;

-- Đầu vào : trust_score và distance_km 
-- Luồng logic : kiểm tra điểm tín nhiệm phải lớn hơn 80 và status là available , sắp xếp các tài xế có khoảng cách tới quán là gần nhất và ưu tiên người có điêm tín nhiệm cao hơn 