-- I2. Suất chiếu ngày 05/12/2026 còn từ 20 ghế (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
select title , r.name , start_time, available_seats from showtimes s join movies m on s.movie_id = m.id join rooms r on s.room_id = r.id
where start_time >= '2026-12-05 00:00:00' and start_time < '2026-12-06 00:00:00' and available_seats >= 20
order by start_time asc, r.name asc;
