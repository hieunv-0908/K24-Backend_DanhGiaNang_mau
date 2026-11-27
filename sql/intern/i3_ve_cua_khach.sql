-- I3. Vé đã xác nhận của khách an.nguyen@example.com (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
select b.id, title, start_time, quantity, total_amount from showtimes s join bookings b on s.id = b.id join movies m on s.movie_id = m.id join customers c on b.customer_id = c.id where c.email = 'an.nguyen@example.com' and b.status = 'CONFIRMED' order by s.start_time asc;
