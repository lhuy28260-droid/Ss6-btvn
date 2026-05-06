-- truy vấn giải quyết triệt để bài toán tìm "Phòng chết" cho Giám đốc sản phẩm
SELECT 
    r.room_id, 
    r.room_name
FROM Rooms r
-- BƯỚC 1: Ghép nối. Giữ lại TẤT CẢ các phòng (LEFT JOIN), 
-- dán thông tin booking vào nếu có.
LEFT JOIN Bookings b ON r.room_id = b.room_id

-- BƯỚC 2: Loại trừ (Anti-Join). 
-- Lọc ra những phòng mà bên phần booking không có dữ liệu (bị NULL)
WHERE b.room_id IS NULL;