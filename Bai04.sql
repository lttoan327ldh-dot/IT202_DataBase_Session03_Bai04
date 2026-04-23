USE session3;

DROP TABLE IF EXISTS ORDERS;

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), 
    IsDeleted TINYINT(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), 
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),          
('Lê Văn C', '2024-01-05', 850000, 'Completed');

UPDATE ORDERS 
SET IsDeleted = 1 
WHERE Status = 'Canceled';

SELECT * FROM ORDERS WHERE IsDeleted = 0;
SELECT * FROM ORDERS WHERE IsDeleted = 1;


/* 

1. Đánh giá Ưu/Nhược điểm của từng phương pháp:
- Giải pháp 1 (Hard Delete - Sử dụng lệnh DELETE): 
  + Ưu điểm: Xóa vĩnh viễn dữ liệu rác, giúp giải phóng trực tiếp dung lượng ổ cứng và tăng tốc độ truy vấn do số lượng bản ghi giảm đi.
  + Nhược điểm: Phá vỡ tính toàn vẹn của dữ liệu lịch sử. Phòng Kế toán sẽ không còn thông tin để đối soát, vi phạm quy tắc lưu trữ tài chính.

- Giải pháp 2 (Soft Delete - Sử dụng lệnh UPDATE kết hợp cờ IsDeleted): 
  + Ưu điểm: Bảo toàn trọn vẹn 100% dữ liệu lịch sử. Ứng dụng bán hàng vẫn lọc được các đơn hợp lệ (IsDeleted = 0), trong khi phòng Kế toán vẫn có thể truy xuất lại các đơn đã hủy khi cần kiểm toán (IsDeleted = 1).
  + Nhược điểm: Không giải quyết được vấn đề dung lượng ổ cứng do dữ liệu vẫn tồn tại vật lý trên hệ thống.

2. Quyết định và Lập luận (Đề xuất Giải pháp 2):
- Lựa chọn: Áp dụng phương pháp Soft Delete.
- Lý do: Trong thiết kế cơ sở dữ liệu doanh nghiệp, tính toàn vẹn và an toàn của dữ liệu tài chính luôn được đặt lên hàng đầu. Việc xóa vĩnh viễn dữ liệu (Hard Delete) mang lại rủi ro quá lớn. Đối với vấn đề dung lượng và hiệu suất truy vấn, hệ thống có thể áp dụng các biện pháp kỹ thuật khác an toàn hơn như đánh chỉ mục (Index), nâng cấp phần cứng lưu trữ, hoặc định kỳ chuyển dữ liệu cũ sang các bảng lưu trữ phụ (Archive Table).
*/