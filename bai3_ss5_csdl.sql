-- Bài 3
-- Phân tích: nếu Admin nhập nhầm min_trust_score là số âm thì hiện ra cảnh báo lỗi và yêu cầu nhập lại từ 80 đến 100
-- Triển khai:

CREATE TABLE Drivers (
	driver_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR (50) NOT NULL,
    status VARCHAR (20) NOT NULL CHECK (status in ('AVAILABLE', 'NOT AVAILABLE')),
    trust_score INT NOT NULL CHECK (trust_score >= 80),
    distance_km DECIMAL (4, 2) NOT NULL CHECK (distance_km > 0)
);

SELECT * FROM Drivers
WHERE status = 'AVAILABLE' AND trust_score >= min_trust_score
ORDER BY distance_km ASC, trust_score DESC;