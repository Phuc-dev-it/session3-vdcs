USE demo_db;

-- 1. Tạo bằng khách hàng với hàng chục cột (mô phỏng bằng lớn)
CREATE TABLE CUSTOMERS (
	CustomerID INT PRIMARY KEY AUTO_INCREMENT,
	FullName VARCHAR(100),
	Email VARCHAR(100),
	City VARCHAR(50),
	LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
	Status VARCHAR(20), -- Trạng thai tài khoan (Active, Locked ... )
	Gender VARCHAR(10),
	DateOfBirth DATE,
	Points INT,
	Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Dữ liệu mầu với cac "Bay dữ liệu"
-- Lưu ý: Trong MySQL khong can tien to N' trước cac chuoi tieng Việt
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
	('Nguyên Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (hơn 6 tháng )
	('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'), -- Mới mua (Loại)
	('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'), -- Lỗi: Không có Email
	('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked' ), -- Lỗi: tài khoản bị khóa
	('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active'); -- Lỗi: sai thành phố
    
/*
Phân tích bài toán:
	Input (nguồn dữ liệu):
		Bảng CUSTOMERS (hàng triệu bản ghi)
	Output (kết quả cần trả):
		Chỉ 2 cột: FullName, Email
	Điều kiện nghiệp vụ cần lọc:
		City = 'Hà Nội'
		LastPurchaseDate trước hoặc bằng 2025-10-01
		(vì “không mua > 6 tháng tính từ 01/04/2026” ⇒ mốc lùi 6 tháng là 01/10/2025)
		Email IS NOT NULL (tránh crash hệ thống gửi mail)
		Status = 'Active' (loại tài khoản bị khóa)
*/
/*
Vì sao SELECT * là sai lầm?
	Bảng có hàng chục cột nhưng chỉ cần 2 cột
	SELECT * sẽ:
	Tải dữ liệu thừa (DOB, Address, Points…)
	Tốn I/O + RAM + network
	Làm chậm query trên bảng lớn
	=> Đây chính là “nghẽn cổ chai” (bottleneck)
*/
/*
Thiết kế lọc WHERE:
	City = 'Hà Nội'
	AND LastPurchaseDate <= '2025-10-01'
	AND Email IS NOT NULL
	AND Status = 'Active'
*/
-- Triển khai code
SELECT FullName, Email
FROM CUSTOMERS
WHERE City = 'Hà Nội'
  AND LastPurchaseDate <= '2025-10-01'
  AND Email IS NOT NULL
  AND Status = 'Active';
