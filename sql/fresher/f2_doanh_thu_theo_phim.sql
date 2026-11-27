-- F2. Doanh thu theo phim (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
select m.title, COALESCE(sum(b.quantity), 0) so_ve, COALESCE(sum(b.total_amount), 0) doanh_thu from MOVIES m LEFT JOIN BOOKINGS b ON m.id = b.ID AND b.STATUS = 'CONFIRMED' GROUP BY m.id, m.title;

-- •	Với mọi phim (kể cả phim chưa bán được vé nào), tính số vé đã bán và doanh thu, chỉ tính vé CONFIRMED.
-- •	Cột kết quả: title, so_ve (tổng quantity), doanh_thu (tổng total_amount). Phim chưa có vé CONFIRMED thì so_ve và doanh_thu bằng 0, không để NULL.
-- •	Sắp xếp: doanh_thu giảm dần; bằng nhau thì theo title tăng dần.
