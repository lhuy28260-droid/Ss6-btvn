-- Vì yêu cầu hiện tại cho phép "hy sinh" tên phòng, mục tiêu duy nhất của chúng ta là lấy được hotel_id 
-- và giá thấp nhất để hiển thị nhãn "Giá chỉ từ: ...".
-- Chúng ta chỉ cần loại bỏ cột gây mập mờ (room_name) ra khỏi câu lệnh SELECT.
SELECT 
    hotel_id, 
    MIN(price_per_night) AS starting_price
FROM Rooms
GROUP BY hotel_id;
-- Bất kỳ cột nào xuất hiện sau chữ SELECT, nếu KHÔNG nằm trong hàm tính toán gộp (SUM, MIN, MAX, COUNT...)
--  thì BẮT BUỘC phải có mặt trong mệnh đề GROUP BY.