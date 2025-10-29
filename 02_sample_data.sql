
INSERT INTO category (category_name, description) VALUES
('Fiction', 'Tác phẩm hư cấu, tiểu thuyết.'),
('Science', 'Khoa học tự nhiên và vật lý.'),
('Biography', 'Tiểu sử và tự truyện.'),
('History', 'Nghiên cứu về lịch sử.'),
('Technology', 'Khoa học ứng dụng và công nghệ.'),
('Fantasy', 'Thế giới tưởng tượng, phép thuật.'),
('Thriller', 'Truyện giật gân, ly kỳ.'),
('Poetry', 'Thơ ca và thi phẩm.'),
('Business', 'Kinh doanh và quản lý.'),
('Cooking', 'Sách dạy nấu ăn và ẩm thực.');

INSERT INTO author (full_name, bio) VALUES
('Nguyễn Nhật Ánh', 'Tác giả chuyên viết về tuổi học trò.'),
('Yuval Noah Harari', 'Nhà sử học nổi tiếng người Israel.'),
('Stephen King', 'Ông hoàng truyện kinh dị.'),
('Jane Austen', 'Nữ văn sĩ người Anh, thế kỷ 19.'),
('Haruki Murakami', 'Nhà văn Nhật Bản nổi tiếng với phong cách siêu thực.'),
('J.K. Rowling', 'Tác giả bộ truyện Harry Potter.'),
('Charles Dickens', 'Tiểu thuyết gia vĩ đại thời Victoria.'),
('Gordon Ramsay', 'Đầu bếp nổi tiếng người Anh.'),
('Malcolm Gladwell', 'Nhà báo và tác giả sách phi hư cấu.'),
('Adam Khoo', 'Chuyên gia về giáo dục và phát triển cá nhân.');

INSERT INTO book (book_name, publication_year, inventory_quantity, category_id) VALUES
('Mắt Biếc', 2010, 15, 1), 
('Sapiens: Lược Sử Loài Người', 2014, 25, 4),
('It', 1986, 5, 7), 
('Kiêu hãnh và định kiến', 1813, 20, 1),
('Rừng Na Uy', 1987, 12, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 35, 6),
('A Tale of Two Cities', 1859, 18, 1),
('The World Atlas of Coffee', 2014, 8, 10),
('Outliers: The Story of Success', 2008, 22, 9),
('I Am Gifted, So Are You', 2003, 17, 9);

INSERT INTO book_author (book_id, author_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);

INSERT INTO member (full_name, dob, address, phone_number, email, registration_date, status) VALUES
('Trần Văn An', '1995-05-10', '123 Đinh Tiên Hoàng, HN', '0901234567', 'an.tv@library.com', '2023-01-15', TRUE),
('Lê Thị Bình', '2000-11-20', '456 Lê Lợi, TP.HCM', '0909876543', 'binh.lt@library.com', '2023-03-01', TRUE),
('Phạm Quang Minh', '1988-03-03', '789 Nguyễn Văn Linh, ĐN', '0912345678', 'minh.pq@library.com', '2023-05-20', FALSE),
('Vũ Đức Thắng', '1975-01-01', '300 Võ Văn Kiệt, TP.HCM', '0976543210', 'thang.vd@library.com', '2023-10-05', TRUE),
('Đặng Thị Mai', '2002-04-12', '555 Trần Phú, Cần Thơ', '0919283746', 'mai.dt@library.com', '2024-01-20', TRUE),
('Hoàng Văn Tuấn', '1990-09-09', '888 Bà Triệu, Huế', '0945678901', 'tuan.hv@library.com', '2024-03-15', TRUE),
('Bùi Minh Hiếu', '1985-12-30', '999 Hàng Bài, HN', '0932109876', 'hieu.bm@library.com', '2024-05-01', FALSE),
('Lý Mỹ Phương', '2001-02-05', '777 Đống Đa, Hải Phòng', '0967890123', 'phuong.lm@library.com', '2024-06-25', TRUE),
('Cao Đình Duy', '1992-08-17', '666 Lý Thường Kiệt, HN', '0923456789', 'duy.cd@library.com', '2024-07-30', TRUE),
('Đinh Kiều Trinh', '1992-09-22', '33 Hoàng Mai, HN', '0923456679', 'trinh.dk@library.com', '2024-07-30', TRUE);

INSERT INTO borrowing (member_id, borrow_date, due_date, return_date) VALUES
(1, '2024-10-10', '2024-10-24', '2024-10-24'),
(2, '2024-10-05', '2024-10-19', NULL),
(4, '2024-10-20', '2024-11-03', NULL),
(5, '2024-09-01', '2024-09-15', '2024-09-20'),
(6, '2024-10-25', '2024-11-08', NULL),
(7, '2024-10-28', '2024-11-11', NULL),
(1, '2024-10-29', '2024-11-12', NULL),
(9, '2024-10-15', '2024-10-29', '2024-10-28'),
(10, '2024-09-20', '2024-10-04', '2024-10-04'),
(6, '2024-10-01', '2024-10-15', '2024-10-15');

INSERT INTO borrowing_detail (borrowing_id, book_id, fine_amount) VALUES
(1, 1, 0.00),
(2, 2, 0.00),
(2, 3, 0.00),
(3, 4, 0.00),
(4, 5, 10.00),
(5, 6, 0.00),
(6, 7, 0.00),
(7, 8, 0.00),
(7, 9, 0.00),
(8, 10, 0.00),
(9, 1, 0.00),
(10, 2, 0.00),
(10, 10, 0.00);
