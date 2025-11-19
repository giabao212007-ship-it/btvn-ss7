CREATE DATABASE session07;
USE session07;

-- Bai 1
CREATE TABLE San_pham(
 ID INT PRIMARY KEY,
 Ten_san_pham VARCHAR(255),
 Danh_muc VARCHAR(100),
 Gia_ban INT,
 So_luong_ton INT
);

INSERT INTO San_pham (ID, Ten_san_pham, Danh_muc, Gia_ban, So_luong_ton)
VALUES(1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),
(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),
(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),
(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),
(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),
(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100),
(7, 'Tai nghe Sony WH-1000XM5', 'Phụ kiện', 8500000, 40),
(8, 'Laptop HP Envy 15', 'Laptop', 24000000, 18);

SELECT *
FROM San_pham
WHERE Gia_ban BETWEEN 20000000 AND 30000000;

SELECT *
FROM San_pham
WHERE Ten_san_pham LIKE '%laptop%';

SELECT COUNT(*) AS So_luong_phu_kien
FROM San_pham
WHERE Danh_muc = 'Phu kien';

SELECT *
FROM San_pham
ORDER BY Gia_ban DESC
LIMIT 3;

-- bai 2
CREATE TABLE Sach(
 ID INT PRIMARY KEY,
 Tieu_de VARCHAR(255),
 Tac_gia VARCHAR(255),
 The_loai VARCHAR(100),
 Nam_xuat_ban INT,
 Trang_thai VARCHAR(50)
);

INSERT INTO Sach (ID, Tieu_de, Tac_gia, The_loai, Nam_xuat_ban, Trang_thai)
VALUES(1, 'Dế Mèn phiêu lưu ký', 'Tô Hoài', 'Văn học', 1941, 'Có sẵn'),
(2, 'Cho tôi xin một vé đi tuổi thơ', 'Nguyễn Nhật Ánh', 'Văn học', 2008, 'Đã mượn'),
(3, 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 1936, 'Có sẵn'),
(4, 'Nhà giả kim', 'Paulo Coelho', 'Tiểu thuyết', 1988, 'Có sẵn'),
(5, 'Mắt biếc', 'Nguyễn Nhật Ánh', 'Văn học', 1990, 'Đã mượn'),
(6, 'Trên đường băng', 'Tony Buổi Sáng', 'Kỹ năng sống', 2015, 'Có sẵn'),
(7, 'Đắc nhân tâm', 'Dale Carnegie', 'Kỹ năng sống', 1936, 'Có sẵn');
 
SELECT *
FROM Sach
WHERE Tac_gia LIKE 'Nguyễn Nhật Ánh';

SELECT *
FROM Sach
WHERE The_loai IN ('Văn học','Tiểu thuyết');

SELECT COUNT(*) AS So_luong_sach
FROM Sach
WHERE Trang_thai LIKE 'Đã mượn';

SELECT *
FROM Sach
ORDER BY Nam_xuat_ban DESC
LIMIT 2;

-- bai 3
CREATE TABLE Phim(
 ID INT PRIMARY KEY,
 Tieu_de VARCHAR(255),
 Dao_dien VARCHAR(255),
 Nam_phat_hanh INT,
 The_loai VARCHAR(100),
 Diem_danh_gia DECIMAL(3,1)
);

INSERT INTO Phim (ID, Tieu_de, Dao_dien, Nam_phat_hanh, The_loai, Diem_danh_gia)
VALUES (1, 'Inception', 'Christopher Nolan', 2010, 'Khoa học viễn tưởng', 8.8),
(2, 'The Dark Knight', 'Christopher Nolan', 2008, 'Hành động', 9.0),
(3, 'Parasite', 'Bong Joon Ho', 2019, 'Tâm lý', 8.5),
(4, 'Mắt Biếc', 'Victor Vũ', 2019, 'Lãng mạn', 7.8),
(5, 'Interstellar', 'Christopher Nolan', 2014, 'Khoa học viễn tưởng', 8.6),
(6, 'Avengers: Endgame', 'Anthony Russo', 2019, 'Hành động', 8.4),
(7, 'Joker', 'Todd Phillips', 2019, 'Tâm lý', 8.4);

SELECT *
FROM Phim
WHERE Dao_dien LIKE 'Christopher Nolan';

SELECT *
FROM Phim
WHERE Nam_phat_hanh BETWEEN 2010 AND 2019;

SELECT AVG(Diem_danh_gia) AS Diem_danh_gia_trung_binh
FROM Phim
GROUP BY Diem_danh_gia;

SELECT *
FROM Phim
ORDER BY Diem_danh_gia DESC
LIMIT 3;

-- bai 4
CREATE TABLE Mon_an(
 ID INT PRIMARY KEY,
 Ten_mon VARCHAR(255),
 Danh_muc VARCHAR(100),
 Gia_tien INT,
 Trang_thai_phuc_vu VARCHAR(50)
);

INSERT INTO Mon_an (ID, Ten_mon, Danh_muc, Gia_tien, Trang_thai_phuc_vu)
VALUES (1, 'Phở Bò Tái', 'Món chính', 50000, 'Đang phục vụ'),
(2, 'Cơm Gà Xối Mỡ', 'Món chính', 45000, 'Đang phục vụ'),
(3, 'Gỏi Cuốn Tôm Thịt', 'Khai vị', 30000, 'Đang phục vụ'),
(4, 'Bún Bò Huế', 'Món chính', 55000, 'Tạm ngưng'),
(5, 'Nước Cam Ép', 'Đồ uống', 25000, 'Đang phục vụ'),
(6, 'Chè Hạt Sen', 'Tráng miệng', 20000, 'Đang phục vụ'),
(7, 'Cà Phê Sữa Đá', 'Đồ uống', 22000, 'Đang phục vụ'),
(8, 'Bò Lúc Lắc', 'Món chính', 70000, 'Đang phục vụ');

SELECT *
FROM Mon_an
WHERE Danh_muc IN ('Món chính','Khai vị');

SELECT *
FROM mon_an
WHERE gia_tien = (
    SELECT MIN(gia_tien)
    FROM mon_an
    WHERE trang_thai_phuc_vu = 'Đang phục vụ'
);

SELECT *
FROM mon_an
WHERE ten_mon LIKE '%Bò%';

SELECT *
FROM mon_an
ORDER BY gia_tien ASC
LIMIT 3;
--- bai 5----
create table  don_hang(
id_don_hang INT PRIMARY KEY,

id_khach_hang INT,

danh_muc VARCHAR(100),

tong_tien INT,

ngay_dat DATE,

trang_thai VARCHAR(50) -- 'Hoan thanh', 'Da huy'
);
insert into don_hang
value (1, 101, 'Dien tu', 15000000, '2023-01-15', 'Hoan thanh'),

(2, 102, 'Thoi trang', 2500000, '2023-01-20', 'Hoan thanh'),

(3, 101, 'Dien tu', 8000000, '2023-02-10', 'Hoan thanh'),

(4, 103, 'Gia dung', 5000000, '2023-02-12', 'Da huy'),

(5, 102, 'Thoi trang', 3000000, '2023-03-05', 'Hoan thanh'),

(6, 101, 'Gia dung', 4500000, '2023-03-08', 'Hoan thanh'),

(7, 104, 'Dien tu', 22000000, '2023-04-18', 'Hoan thanh'),

(8, 103, 'Thoi trang', 1800000, '2023-04-22', 'Hoan thanh'),

(9, 102, 'Dien tu', 12000000, '2022-12-10', 'Hoan thanh');
-- 
select a.id_khach_hang,sum(a.tong_tien) as tong_chi_tieu
from don_hang a
group by id_khach_hang
order by tong_chi_tieu desc;
SELECT danh_muc,COUNT(id_don_hang) AS so_luong_don
FROM don_hang
GROUP BY danh_muc;
SELECT id_khach_hang
FROM don_hang
GROUP BY id_khach_hang
HAVING COUNT(id_don_hang) > 1;
SELECT danh_muc,sum(tong_tien) AS tong_doanh_thu
FROM don_hang
WHERE trang_thai = 'Hoan thanh'  
GROUP BY danh_muc                   
HAVING SUM(tong_tien) > 10000000;

-- bai 6 --
 create table nhat_ky_nguoi_dung(
 id_nhat_ky INT PRIMARY KEY,

id_nguoi_dung INT,

id_bai_viet INT,

chuyen_muc VARCHAR(100),

thoi_gian_doc_giay INT,

ngay_ghi_nhat_ky DATE
);
insert into nhat_ky_nguoi_dung
value(1, 1, 101, 'Lap trinh', 300, '2023-10-01'),

(2, 2, 102, 'Thiet ke', 180, '2023-10-01'),

(3, 1, 103, 'Lap trinh', 450, '2023-10-02'),

(4, 3, 104, 'Bao mat', 600, '2023-10-03'),

(5, 2, 101, 'Lap trinh', 240, '2023-10-03'),

(6, 1, 104, 'Bao mat', 500, '2023-10-04'),

(7, 4, 102, 'Thiet ke', 120, '2023-10-04'),

(8, 3, 101, 'Lap trinh', 320, '2023-10-05'),

(9, 2, 105, 'Thiet ke', 200, '2023-10-05');
select id_nguoi_dung, sum(thoi_gian_doc_giay) as tong_thoi_gian_doc
from nhat_ky_nguoi_dung 
group by id_nguoi_dung
order by tong_thoi_gian_doc desc;

select chuyen_muc,count(chuyen_muc) as so_luot_doc
from nhat_ky_nguoi_dung
group by chuyen_muc ;

select id_bai_viet 
from nhat_ky_nguoi_dung 
group by id_bai_viet
having id_bai_viet > 1;

select id_nguoi_dung, avg(thoi_gian_doc_giay)as thoi_gian_trung_binh
from nhat_ky_nguoi_dung
group by id_nguoi_dung
having  thoi_gian_trung_binh > 350;
-- bai7 ---
create table giao_dich(
id_giao_dich INT PRIMARY KEY,

id_khach_hang INT,

id_san_pham INT,

ten_san_pham VARCHAR(255),

danh_muc VARCHAR(100),

so_luong INT,

don_gia INT,

ngay_giao_dich DATE,

khu_vuc VARCHAR(100) 
);
insert into giao_dich
value (1, 101, 1, 'Laptop A', 'Dien tu', 1, 20000000, '2023-01-15', 'Ha Noi'),

(2, 102, 2, 'Dien thoai B', 'Dien tu', 2, 15000000, '2023-02-20', 'TP.HCM'),

(3, 101, 3, 'Ao so mi C', 'Thoi trang', 5, 500000, '2023-03-10', 'Ha Noi'),

(4, 103, 1, 'Laptop A', 'Dien tu', 1, 20000000, '2023-03-12', 'Da Nang'),

(5, 102, 4, 'Quan jean D', 'Thoi trang', 3, 700000, '2023-04-05', 'TP.HCM'),

(6, 101, 2, 'Dien thoai B', 'Dien tu', 1, 15000000, '2023-05-08', 'Ha Noi'),

(7, 104, 5, 'Noi com dien E', 'Gia dung', 2, 2000000, '2023-05-18', 'TP.HCM'),

(8, 103, 3, 'Ao so mi C', 'Thoi trang', 10, 500000, '2023-06-22', 'Da Nang'),

(9, 102, 1, 'Laptop A', 'Dien tu', 1, 21000000, '2023-07-10', 'TP.HCM'),

(10, 105, 6, 'May xay sinh to F', 'Gia dung', 1, 1500000, '2022-12-01', 'Ha Noi'),

(11, 101, 4, 'Quan jean D', 'Thoi trang', 2, 700000, '2023-08-15', 'Ha Noi');
select id_khach_hang,sum(don_gia * so_luong) as tong_chi_tieu_2023
from giao_dich
where ngay_giao_dich like '2023%'
group by id_khach_hang
having tong_chi_tieu_2023 > 30000000;
select h.khu_vuc, sum(so_luong) as tong_so_luong, sum(so_luong*h.don_gia) as tong_doanh_thu
    from giao_dich h
   where ten_san_pham = 'Laptop A'
   group by h.khu_vuc
    having SUM(h.so_luong) >= 1;

    select h.danh_muc, avg(h.so_luong * h.don_gia) as gia_tri_trung_binh
    from giao_dich h 
    where h.khu_vuc like '%TP.HCM%'
    group by h.danh_muc
    having avg(h.so_luong * h.don_gia)>5000000;

    select h.id_khach_hang
    from giao_dich h
    where h.ngay_giao_dich like '2023%'
    group by h.id_khach_hang
    having COUNT(DISTINCT h.danh_muc)>=2;
    ---- bai8 ---
    create table ghi_danh (
id_ghi_danh  INT PRIMARY KEY, 
id_hoc_vien  INT ,
id_khoa_hoc  INT ,
ten_khoa_hoc  VARCHAR ( 255 ),
ten_giang_vien  VARCHAR ( 255 ),
gia_tien  INT ,
ngay_ghi_danh  DATE ,
trang_thai_hoan_thanh  VARCHAR ( 50 )  
);
insert into ghi_danh
values
( 1 ,  101 ,  1 ,  'SQL cho người mới bát đầu' ,  'Nguyen Van A' ,  500000 ,  '2023-01-20' ,  'Da hoàn thành' ),
( 2 ,  102 ,  1 ,  'SQL cho người mới bát đầu' ,  'Nguyễn Văn A' ,  500000 ,  '2023-02-15' ,  'Chưa hoàn thành' ),
( 3 ,  103 ,  2 ,  'Python co ban' ,  'Trần Thị B' ,  700000 ,  '2023-02-25' ,  'Da hoan thanh' ),
( 4 ,  101 ,  2 ,  'Python co ban' ,  'Trần Thị B' ,  700000 ,  '2023-03-05' ,  'Da hoan thanh' ),
( 5 ,  104 ,  3 ,  'Thiết kế Web chuyên nghiệp' ,  'Lê Văn C' ,  1200000 ,  '2023-03-10' ,  'Chưa hoàn thanh' ),
( 6 ,  102 ,  3 ,  'Thiết kế Web chuyên nghiệp' ,  'Lê Văn C' ,  1200000 ,  '2023-04-12' ,  'Chưa hoàn thành' ),
( 7 ,  105 ,  1 ,  'SQL cho người mới bát đầu' ,  'Nguyễn Văn A' ,  600000 ,  '2023-05-15' ,  'Da hoan thanh' ),
( 8 ,  103 ,  3 ,  'Thiết kế Web chuyên nghiệp' ,  'Lê Văn C' ,  1200000 ,  '2023-05-20' ,  'Đa hoan thanh' ),
( 9 ,  101 ,  4 ,  'Machine Learning ung dung' ,  'Nguyễn Văn A' ,  1500000 ,  '2023-06-01' ,  'Chhua hoan thanh' ),
( 10 ,  106 ,  2 ,  'Python co ban' ,  'Trần Thị B' ,  700000 ,  '2022-11-30' ,  'Đa hoan thanh' ),
( 11 ,  102 ,  2 ,  'Python co ban' ,  'Trần Thị B' ,  700000 ,  '2023-07-01' ,  'Chưa hoàn thanh' );

-- Đánh giá hiệu suất giảng viên trong Quý 1 năm 2023

SELECT ten_giang_vien, SUM(gia_tien) AS tong_doanh_thu_q1
FROM ghi_danh
WHERE ngay_ghi_danh BETWEEN '2023-01-01' AND '2023-03-31'
GROUP BY ten_giang_vien
HAVING SUM(gia_tien) > 1000000
ORDER BY tong_doanh_thu_q1 DESC;

-- Tìm các khóa học phổ biến nhưng có tỷ lệ hoàn thành thấp

SELECT ten_khoa_hoc, COUNT(*) AS so_luong_ghi_danh, (SUM(CASE WHEN trang_thai_hoan_thanh = 'Da hoan thanh' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS ty_le_hoan_thanh
FROM ghi_danh
GROUP BY ten_khoa_hoc
HAVING COUNT(*) >= 2 AND (SUM(CASE WHEN trang_thai_hoan_thanh = 'Da hoan thanh' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) < 50
ORDER BY ty_le_hoan_thanh ASC;


-- Xác định học viên tích cực nhất: Liệt kê những học viên đã ghi danh vào ít nhất 2 khóa học khác nhau và có tổng chi tiêu lớn hơn 1,000,000


SELECT id_hoc_vien, COUNT(DISTINCT id_khoa_hoc) AS so_khoa_hoc_da_dang_ky, SUM(gia_tien) AS tong_chi_tieu
FROM ghi_danh
GROUP BY id_hoc_vien
HAVING COUNT(DISTINCT id_khoa_hoc) >= 2 AND SUM(gia_tien) > 1000000
ORDER BY tong_chi_tieu DESC;

-- Phân tích doanh thu theo tháng trong năm 2023: Tính tổng doanh thu cho mỗi tháng trong năm 2023. Chỉ hiển thị những tháng có doanh thu lớn hơn 1,000,000.


SELECT EXTRACT(MONTH FROM ngay_ghi_danh) AS thang_ghi_danh,SUM(gia_tien) AS tong_doanh_thu
FROM ghi_danh
WHERE EXTRACT(YEAR FROM ngay_ghi_danh) = 2023
GROUP BY thang_ghi_danh
HAVING SUM(gia_tien) > 1000000
ORDER BY thang_ghi_danh ASC;


