-- F1. Lệnh CREATE TABLE reviews (xem đề). Chỉ tạo bảng reviews, không sửa bảng có sẵn.
create table reviews (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    customer_id BIGINT NOT NULL REFERENCES customers(id),
    movie_id BIGINT NOT NULL REFERENCES movies(id),
    rating INT NOT NULL,
    content VARCHAR(500),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_rating CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT chk_customer_review UNIQUE (customer_id, movie_id)
);



--     id	Khoá chính, kiểu BIGINT, tự tăng
--     customer_id	Bắt buộc, tham chiếu khách hàng có thật
--     movie_id	Bắt buộc, tham chiếu phim có thật
--     rating	Bắt buộc, số nguyên từ 1 đến 5
--     content	Không bắt buộc, tối đa 500 ký tự
--     created_at	Bắt buộc; khi chèn không truyền giá trị thì tự lấy thời điểm hiện tại
