SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;

-- Để lọc dữ liệu dựa trên kết quả sau khi đã gộp nhóm
-- chúng ta phải sử dụng một mệnh đề sinh ra đúng cho mục đích này: HAVING.
-- Mệnh đề HAVING hoạt động y hệt WHERE, nhưng nó được thiết kế để áp dụng cho các hàm gộp (SUM, COUNT,...) 
-- và nó chạy sau khi GROUP BY đã hoàn tất.