CREATE DATABASE Maybay;
USE Maybay;
-- 1. Thiết kế cơ sở dữ liệu theo ERD về quản lý đặt vé máy bay trên.
Create table Flight(
	flight_id char(10) primary key,
    airline_name varchar(100),
    departure_airport varchar(100),
    arrival_airport varchar(100),
    departure_time datetime ,
    arrival_time datetime,
    ticket_price decimal(10,2)
);
create table Passenger(
	passenger_id char(10) primary key,
    passenger_full_name varchar(150),
    passenger_email varchar(255),
    passenger_phone varchar(15),
    passenger_bod date
);
create table Booking(
	booking_id int primary key,
    passenger_id char(10),
    foreign key (passenger_id) references passenger(passenger_id),
    flight_id char(10),
    foreign key (flight_id) references Flight(flight_id),
    booking_date date,
    booking_status enum ('confirmed','cancelled','pending')
);
create table Payment(
	payment_id int primary key,
    booking_id int,
    foreign key (booking_id) references booking(booking_id),
    payment_method enum ('credit card','bank transfer','cash'),
    payment_amount decimal(10,2),
    payment_date date,
    payment_status enum ('success','failed','pending')
);
-- 2. Thêm cột passenger_gender có kiểu dữ liệu là enum với các giá trị 'Nam', 'Nữ','Khác' trong bảng Passenger.
alter table Passenger
add column passenger_gender enum('Nam', 'Nữ', 'Khác');
-- 3. Thêm cột ticket_quantity trong bảng Booking có kiểu dữ liệu là integer, có rằng buộc NOT NULL và giá trị mặc định là 1. Cột này thể hiện số lượng vé mà hànhkhách đã đặt
alter table Booking
add column ticket_quantity int not null default(1);
-- 4. Thêm rằng buộc cho cột payment_amount trong bảng Payment phải có giá trị lớnhơn 0 và có kiểu dữ liệu là DECIMAL(10, 2)
alter table Payment
modify column payment_amount decimal(10, 2);
alter table Payment
add constraint payment_amount CHECK (payment_amount > 0);
-- PHẦN 3: Thao tác với dữ liệu các bảng
-- chèn dữ liệu vào bảng Passenger
INSERT INTO Passenger (passenger_id, passenger_full_name, passenger_email, passenger_phone, passenger_bod, passenger_gender) VALUES
('P0001', 'Nguyen Anh Tuan', 'tuan.nguyen@example.com', '0901234567', '1995-05-15', 'Nam'),
('P0002', 'Tran Thi Mai', 'mai.tran@example.com', '0912345678', '1996-06-16', 'Nu'),
('P0003', 'Le Minh Tuan', 'tuan.le@example.com', '0923456789', '1997-07-17', 'Nam'),
('P0004', 'Pham Hong Son', 'son.pham@example.com', '0934567890', '1998-08-18', 'Nam'),
('P0005', 'Nguyen Thi Lan', 'lan.nguyen@example.com', '0945678901', '1999-09-19', 'Nu'),
('P0006', 'Vu Thi Bao', 'bao.vu@example.com', '0956789012', '2000-10-20', 'Nu'),
('P0007', 'Doan Minh Hoang', 'hoang.doan@example.com', '0967890123', '2001-11-21', 'Nam'),
('P0008', 'Nguyen Thi Thanh', 'thanh.nguyen@example.com', '0978901234', '2002-12-22', 'Nu'),
('P0009', 'Trinh Bao Vy', 'vy.trinh@example.com', '0989012345', '2003-01-23', 'Nu'),
('P0010', 'Bui Hoang Nam', 'nam.bui@example.com', '0990123456', '2004-02-24', 'Nam');
-- chèn dữ liệu vào bảng flight
INSERT INTO Flight (flight_id, airline_name, departure_airport, arrival_airport, departure_time, arrival_time, ticket_price) 
VALUES('F001', 'VietJet Air', 'Tan Son Nhat', 'Nha Trang', '2025-03-01 08:00:00', '2025-03-01 10:00:00', '150.5'),
('F002', 'Vietnam Airlines', 'Noi Bai', 'Hanoi', '2025-03-01 09:00:00', '2025-03-01 11:30:00', '200.0'),
('F003', 'Bamboo Airways', 'Da Nang', 'Phu Quoc', '2025-03-01 10:00:00', '2025-03-01 12:00:00', '120.8'),
('F004', 'Vietravel Airlines', 'Can Tho', 'Ho Chi Minh', '2025-03-01 11:00:00', '2025-03-01 12:30:00', '180.0');
-- chèn dữ liệu vào booking
INSERT INTO Booking(booking_id,passenger_id,flight_id,booking_date,booking_status,ticket_quantity)
values('1', 'P0001', 'F001', '2025-02-20', 'Confirmed', '1'),
('2', 'P0002', 'F002', '2025-02-21', 'Cancelled', '2'),
('3', 'P0003', 'F003', '2025-02-22', 'Pending', '1'),
('4', 'P0004', 'F004', '2025-02-23', 'Confirmed', '3'),
('5', 'P0005', 'F001', '2025-02-24', 'Pending', '1'),
('6', 'P0006', 'F002', '2025-02-25', 'Confirmed', '2'),
('7', 'P0007', 'F003', '2025-02-26', 'Cancelled', '1'),
('8', 'P0008', 'F004', '2025-02-27', 'Pending', '4'),
('9', 'P0009', 'F001', '2025-02-28', 'Confirmed', '1'),
('10', 'P0010', 'F002', '2025-02-28', 'Pending', '1'),
('11', 'P0001', 'F003', '2025-03-01', 'Confirmed', '3'),
('12', 'P0002', 'F004', '2025-03-02', 'Cancelled', '1'),
('13', 'P0003', 'F001', '2025-03-03', 'Pending', '2'),
('14', 'P0004', 'F002', '2025-03-04', 'Confirmed', '1'),
('15', 'P0005', 'F003', '2025-03-05', 'Cancelled', '2'),
('16', 'P0006', 'F004', '2025-03-06', 'Pending', '1'),
('17', 'P0007', 'F001', '2025-03-07', 'Confirmed', '3'),
('18', 'P0008', 'F002', '2025-03-08', 'Cancelled', '2'),
('19', 'P0009', 'F003', '2025-03-09', 'Pending', '1'),
('20', 'P0010', 'F004', '2025-03-10', 'Confirmed', '1');
-- chèn dữ liệu vào bảng Payment
INSERT INTO Payment (payment_id, booking_id, payment_method, payment_amount, payment_date, payment_status) 
VALUES('1', '1', 'Credit Card', '150.5', '2025-02-20', 'Success'),
('2', '2', 'Bank Transfer', '200.0', '2025-02-21', 'Failed'),
('3', '3', 'Cash', '120.8', '2025-02-22', 'Pending'),
('4', '4', 'Credit Card', '180.0', '2025-02-23', 'Success'),
('5', '5', 'Bank Transfer', '150.5', '2025-02-24', 'Pending'),
('6', '6', 'Cash', '200.0', '2025-02-25', 'Success'),
('7', '7', 'Credit Card', '120.8', '2025-02-26', 'Failed'),
('8', '8', 'Bank Transfer', '180.0', '2025-02-27', 'Pending'),
('9', '9', 'Cash', '150.5', '2025-02-28', 'Success'),
('10', '10', 'Credit Card', '200.0', '2025-03-01', 'Pending');
-- 2. Viết câu UPDATATE cho phép cập nhật trạng thái thanh toán trong bảng Payment:
-- Cập nhật trạng thái thanh toán thành "Success" nếu số tiền thanh toán(payment_amount) > 0 và phương thức thanh toán là "Credit Card".
SET SQL_SAFE_UPDATES = 0;
UPDATE Payment
SET payment_status = 'Success'
WHERE payment_amount > 0 AND payment_method = 'Credit Card';
--  Cập nhật thành "Pending" nếu phương thức = "Bank Transfer" AND amount < 100
Update Payment
SET payment_status = 'Pending'
WHERE payment_method = 'Bank Transfer' AND payment_amount < 100 AND payment_date < CURRENT_DATE;
-- Xóa các bản ghi Payment nếu status = "Pending" AND phương thức = "Cash"
DELETE FROM Payment
WHERE payment_status = 'Pending' AND payment_method = 'Cash';
-- 4 Truy vấn dữ liệu
-- Lấy thông tin 5 hành khách gồm mã, tên, email, ngày sinh, giới tính – sắp xếp theo tên tăng dần
SELECT passenger_id,passenger_full_name,passenger_email,passenger_bod,passenger_gender
FROM Passenger
ORDER BY passenger_full_name ASC
LIMIT 5;
-- Lấy thông tin các chuyến bay: mã, tên hãng, sân bay khởi hành, sân bay đến, sắp xếp theo giá vé giảm dần
SELECT flight_id,airline_name,departure_airport,arrival_airport,ticket_price
FROM Flight
ORDER BY ticket_price DESC;
-- Lấy thông tin hành khách gồm mã hành khách, tên hành khách, chuyến bay đã đặt và trạng thái vé = "Cancelled"
SELECT p.passenger_id,p.passenger_full_name,f.flight_id,b.booking_status
FROM Booking b
JOIN Passenger p ON b.passenger_id = p.passenger_id
JOIN Flight f ON b.flight_id = f.flight_id
WHERE b.booking_status = 'Cancelled';
-- Lấy danh sách chuyến bay gồm mã vé, mã hành khách, chuyến bay đã đặt, số lượng vé – cho các vé có trạng thái "Confirmed", sắp xếp theo số lượng vé giảm dần
SELECT b.booking_id,b.passenger_id,b.flight_id,b.ticket_quantity
FROM Booking b
WHERE b.booking_status = 'Confirmed'
ORDER BY b.ticket_quantity DESC;






