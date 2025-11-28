Trần Quang Minh Đề 4
-- Câu 1
-- Tạo CSDL mới tên LibraryDB và sử dụng nó (10 điểm) 
Create database  LibraryDB;
use  LibraryDB;

-- 1. Bảng Readers
 Create database LibraryDB;
 use LibraryDB;
  
  Create table Readers(
reader_id INT auto_increment primary key,
reader_name VARCHAR(100) not null ,
phone_number VARCHAR(15),
email VARCHAR(100) unique,
address VARCHAR(255)
  );
  
  Create table Books(
book_id INT auto_increment primary key,
book_title VARCHAR(100) not null,
author VARCHAR(100) ,
category VARCHAR(50) ,
price DECIMAL(10, 2) 
  );
  
  Create table BorrowRecords(
borrow_id INT  auto_increment primary key,
reader_id INT,
foreign key  (Reader_id) references Readers (Reader_id),
book_id INT,
foreign key (Book_id) references Books (Book_id),
borrow_date DATE,
return_date DATE
  );
-- Câu 2 THÊM DỮ LIỆU (10 điểm)
-- Bảng Readers
INSERT INTO Readers (reader_name, phone_number, email, address) VALUES
('Nguyen Van An', '0901111111', 'an.nguyen@email.com', 'Ha Noi'),
('Tran Thi Binh', '0902222222', 'binh.tran@email.com', 'Hai Phong'),
('Le Van Cuong', '0903333333', 'cuong.le@email.com', 'Da Nang'),
('Pham Thi Dung', '0904444444', 'dung.pham@email.com', 'Ha Noi'),
('Hoang Van Em', '0905555555', 'em.hoang@email.com', 'Can Tho'),
('Do Thi Hoa', '0906666666', 'hoa.do@email.com', 'TP HCM'),
('Vu Van Giang', '0907777777', 'giang.vu@email.com', 'Ha Noi'),
('Bui Thi Hang', '0908888888', 'hang.bui@email.com', 'Nghe An'),
('Ngo Van Hung', '0909999999', 'hung.ngo@email.com', 'Thanh Hoa'),
('Trinh Thi Khoi', '0910000000', 'khoi.trinh@email.com', 'TP HCM');

-- Bảng Books
INSERT INTO Books (book_title, author, category, price) VALUES
('Nha Gia Kim', 'Paulo Coelho', 'Van Hoc', 150000),
('Dac Nhan Tam', 'Dale Carnegie', 'Ky Nang', 120000),
('Tuoi Tre Dang Gia Bao Nhieu', 'Rosie Nguyen', 'Ky Nang', 100000),
('Harry Potter', 'J.K. Rowling', 'Van Hoc', 250000),
('Cha Giau Cha Ngheo', 'Robert Kiyosaki', 'Kinh Te', 180000),
('Code Dao Ky Su', 'Pham Huy Hoang', 'Cong Nghe', 130000),
('Toi Thay Hoa Vang Tren Co Xanh', 'Nguyen Nhat Anh', 'Van Hoc', 110000),
('Clean Code', 'Robert C. Martin', 'Cong Nghe', 300000),
('Giai Thich Ngu Phap', 'Mai Lan Huong', 'Giao Duc', 90000),
('Mat Biec', 'Nguyen Nhat Anh', 'Van Hoc', 100000);

-- Bảng BorrowRecords
INSERT INTO BorrowRecords (reader_id, book_id, borrow_date, return_date) VALUES
(1, 1, '2024-01-05', '2024-01-12'),
(2, 2, '2024-01-10', '2024-01-17'),
(3, 3, '2024-02-01', '2024-02-08'),
(4, 4, '2024-02-15', '2024-02-22'),
(5, 5, '2024-03-01', '2024-03-08'),
(6, 6, '2024-03-10', '2024-03-17'),
(7, 7, '2024-04-01', '2024-04-08'),
(8, 8, '2024-04-15', '2024-04-22'),
(9, 9, '2024-05-01', '2024-05-08'),
(10, 10, '2023-12-01', '2023-12-08');

-- PHẦN 2: CẬP NHẬT & XÓA DỮ LIỆU (15 điểm)
-- Cập nhật giá sách "Nha Gia Kim"
UPDATE Books SET price = 170000 WHERE book_title = 'Nha Gia Kim';

-- Cập nhật ngày trả của borrow_id = 1
UPDATE BorrowRecords SET return_date = '2024-01-20' WHERE borrow_id = 1;

-- Xóa các phiếu mượn trong năm 2023
DELETE FROM BorrowRecords WHERE YEAR(borrow_date) = 2023;

-- Xóa sách "Mat Biec"
DELETE FROM Books WHERE book_title = 'Mat Biec';


-- PHẦN 3: TRUY VẤN DỮ LIỆU (20 điểm)
-- Câu 5: Truy vấn cơ bản
-- 1 Lấy ra danh sách bạn đọc sống tại địa chỉ (address) là "Ha Noi".
SELECT * FROM Readers
 WHERE address = 'Ha Noi';

-- 2 Lấy ra danh sách các cuốn sách thuộc thể loại (category) là "Van Hoc".
SELECT * FROM Books 
WHERE category = 'Van Hoc';

-- 3 Lấy ra danh sách các cuốn sách có giá (price) từ 100,000 đến 200,000.
SELECT * FROM Books
 WHERE price BETWEEN 100000 AND 200000;

-- 4 Tìm kiếm các cuốn sách có tên chứa chữ "Code".
SELECT * FROM Books 
WHERE book_title LIKE '%Code%';

-- 5 Lấy ra thông tin của 3 bạn đọc đăng ký sớm nhất
SELECT * FROM Readers ORDER BY reader_id ASC LIMIT 3;

-- Câu 6: Truy vấn nhiều bảng (20 điểm)
-- 1 Danh sách: Tên bạn đọc (reader_name), Tên sách (book_title), Ngày mượn (borrow_date)
SELECT r.reader_name, b.book_title, br.borrow_date
FROM BorrowRecords br
JOIN Readers r ON br.reader_id = r.reader_id
JOIN Books b ON br.book_id = b.book_id;

-- 2 Tên sách và tác giả mà bạn đọc "Nguyen Van An" đã mượn
SELECT b.book_title, b.author
FROM BorrowRecords br
JOIN Readers r ON br.reader_id = r.reader_id
JOIN Books b ON br.book_id = b.book_id
WHERE r.reader_name = 'Nguyen Van An';

-- 3 Hiển thị tên bạn đọc và tên sách của những phiếu mượn có ngày mượn sau ngày '2024-03-01'
SELECT r.reader_name, b.book_title
FROM BorrowRecords br
JOIN Readers r ON br.reader_id = r.reader_id
JOIN Books b ON br.book_id = b.book_id
WHERE br.borrow_date > '2024-03-01';

-- 4 Hiển thị danh sách các cuốn sách thuộc thể loại "Cong Nghe" và tên bạn đọc đang mượn chúng
SELECT r.reader_name, b.book_title
FROM BorrowRecords br
JOIN Readers r ON br.reader_id = r.reader_id
JOIN Books b ON br.book_id = b.book_id
WHERE b.category = 'Cong Nghe';


-- Câu 7: Truy vấn gom nhóm(15 điểm)
-- 1 Thống kê số lượng bạn đọc theo từng Tỉnh/Thành phố (address)
SELECT address, COUNT(*) AS num_readers
FROM Readers
GROUP BY address;

-- 2 Thống kê số lượng sách có trong mỗi thể loại (category).

SELECT category, COUNT(*) AS num_books
FROM Books
GROUP BY category;

-- 3 Tìm những thể loại sách (category) có số lượng sách lớn hơn hoặc bằng 2.


SELECT category, COUNT(*) AS num_books
FROM Books 
GROUP BY category
HAVING COUNT(*) >= 2;

-- Câu 8: Truy vấn lồng(10 điểm)
-- 1 Tìm thông tin những cuốn sách (book_title, price) có giá cao nhất trong thư viện.
SELECT book_title, price
FROM Books
WHERE price = (SELECT MAX(price) FROM Books);
