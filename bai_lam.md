# Bài làm CinemaBox – Database + Backend

Họ tên:
Mã sinh viên:
Lớp:

## Pha 1 (không dùng AI)

Tự đánh dấu phần đã xong trước mốc 1 (chỉ để GV tham khảo, không thay cho kết quả chấm):

- [x] I1  - [x] I2  - [x] I3  - [x] Endpoint GET /api/showtimes/{id}
- [x] F1  - [x] F2  - [x] F3  - [x] API khách hàng (tạo, xem, danh sách, validate, lỗi)

Ghi chú (nếu có):

## Pha 2 (được dùng AI)

### Cách bạn chống bán vượt số ghế khi nhiều người đặt cùng lúc

Sử dụng PESSIMISTIC_WRITE lock trên showtime khi đặt vé. Lock này đảm bảo chỉ có một transaction có thể đọc và sửa available_seats của một suất chiếu tại một thời điểm, ngăn chặn race condition. Đã kiểm chứng bằng test BookingConcurrencyTest với nhiều luồng đặt vé cùng lúc.

### Cách bạn hoàn tác khi thanh toán lỗi

Sử dụng @Transactional của Spring. Khi PaymentFailedException được ném ra, transaction tự động rollback, không lưu booking và không trừ available_seats. Transaction đảm bảo tính atomic: hoặc toàn bộ thành công, hoặc hoàn tác toàn bộ.

### Test bạn đã viết (tên lớp, tên test, mỗi test kiểm tra điều gì)

**BookingTest.java:**
- datVeHopLe_traVe201_vaDuLieuDung: Kiểm tra đặt vé hợp lệ trả về đúng dữ liệu
- khachKhongTonTai_nemResourceNotFoundException: Kiểm tra khách không tồn tại trả 404
- suatChieuKhongTonTai_nemResourceNotFoundException: Kiểm tra suất chiếu không tồn tại trả 404
- thanhToanBiTuChoi_duLieuHoanTac: Kiểm tra thanh toán bị từ chối không lưu dữ liệu
- khachHangGold_giam10Giam: Kiểm tra khách GOLD được giảm 10%

**BookingConcurrencyTest.java:**
- nhieuLuongDatVeCungMotSuat_khongBanVuotSoGhe: Kiểm tra nhiều luồng đặt vé cùng lúc không bán vượt số ghế
- thanhToanLoiHoanTacDuLieu: Kiểm tra thanh toán lỗi hoàn tác dữ liệu

### Nhật ký dùng AI

| # | Bạn hỏi AI điều gì | AI gợi ý gì | Bạn giữ / sửa / bỏ, vì sao |
|---|---|---|---|
| 1 | Cách xử lý đồng thời khi đặt vé để không bán vượt số ghế | Sử dụng PESSIMISTIC_WRITE lock trên showtime | Giữ - Đây là cách chuẩn để tránh race condition trong database |
| 2 | Cách hoàn tác khi thanh toán lỗi | Sử dụng @Transactional, exception tự rollback | Giữ - Transaction của Spring đảm bảo atomicity |
| 3 | Cách validate phone number trong Bean Validation | Sử dụng @Pattern với regex | Giữ - Đúng chuẩn Bean Validation |

