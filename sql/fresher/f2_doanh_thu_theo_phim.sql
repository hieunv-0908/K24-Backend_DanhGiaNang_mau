-- F2. Doanh thu theo phim (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
SELECT m.title, COALESCE(SUM(b.quantity), 0) AS so_ve, COALESCE(SUM(b.total_amount), 0) AS doanh_thu
FROM movies m
LEFT JOIN bookings b ON m.id = b.movie_id AND b.status = 'CONFIRMED'
GROUP BY m.id, m.title
ORDER BY doanh_thu DESC, m.title ASC;

-- •	Với mọi phim (kể cả phim chưa bán được vé nào), tính số vé đã bán và doanh thu, chỉ tính vé CONFIRMED.
-- •	Cột kết quả: title, so_ve (tổng quantity), doanh_thu (tổng total_amount). Phim chưa có vé CONFIRMED thì so_ve và doanh_thu bằng 0, không để NULL.
-- •	Sắp xếp: doanh_thu giảm dần; bằng nhau thì theo title tăng dần.
