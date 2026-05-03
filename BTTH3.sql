-- 1. Phòng chiếu số 1 bị hỏng điều hòa, chuyển sang bảo trì
UPDATE rooms 
SET status = 'maintenance' 
WHERE id = 1;

-- 2. Chuyển tất cả lịch chiếu từ phòng 1 sang phòng 2
-- Việc này giúp đảm bảo khách đã mua vé ở phòng 1 vẫn có chỗ xem tại phòng 2
UPDATE showtimes 
SET room_id = 2 
WHERE room_id = 1;

-- 3. Khách hàng 0987654321 hủy toàn bộ vé
-- Lưu ý: Nếu trong dữ liệu mẫu trước đó chưa có số này, 
-- Đạt có thể thay bằng số có sẵn trong máy để kiểm tra kết quả nhé.
DELETE FROM bookings 
WHERE phone = '0987654321';

-- 4. Ngừng chiếu bộ phim có mã ID là 3
-- Nhờ chúng ta đã thiết lập ON DELETE CASCADE ở bước tạo bảng, 
-- khi xóa phim, các lịch chiếu (showtimes) và vé (bookings) liên quan 
-- đến phim này sẽ tự động được dọn dẹp sạch sẽ mà không gây lỗi khóa ngoại.
DELETE FROM movies 
WHERE id = 3;