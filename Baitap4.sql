SELECT 
    hotel_id
    -- Có thể SELECT thêm COUNT(*) và AVG(total_price) nếu muốn hiển thị ra màn hình
FROM Bookings

-- BƯỚC 1: LỌC SỚM (Chặn cửa ngay từ đầu, chỉ lấy đơn thành công)
WHERE status = 'COMPLETED'

-- BƯỚC 2: GOM NHÓM (Gom các đơn thành công lại theo từng khách sạn)
GROUP BY hotel_id

-- BƯỚC 3: LỌC TRỄ BẰNG HÀM TỔNG HỢP (Xét duyệt tiêu chí vinh danh)
HAVING 
    COUNT(*) >= 50 
    AND AVG(total_price) > 3000000;