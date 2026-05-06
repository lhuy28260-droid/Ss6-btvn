-- sử dụng kiến thức HAVING (lọc sau khi gộp) và CASE WHEN.
-- Giả định bảng chứa dữ liệu tên là Bookings.
SELECT user_id
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10 
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;
    