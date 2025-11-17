-- bai 1 --
create database QuanLyThuVien;
create table TacGia (
MaTacGia int primary key auto_increment,
TenTacGia varchar(100) not null,
QuocTich varchar(50)
);
create table DocGia ( 
MaDocGia int primary key auto_increment,
TenDocGia varchar(100) not null,
DiaChi varchar(255),
SoDienThoai varchar(15) unique
);
-- Bai 2 -- 
insert into TacGia(tentacgia,quoctich) 
values ('1','Nguyễn Nhật Ánh', 'Việt Nam'),
('2','J.K. Rowling', 'Anh'),
('3','Haruki Murakami', 'Nhật Bản'),
('4','Dale Carnegie', 'Mỹ');
insert into DocGia(tendocgia,diachi,sodienthoai)
values ('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');
-- Bai 3 -- 
select *
from TacGia
where quoctich = 'Việt Nam';
select * 
from DocGia
where diachi like '%Hà Nội';
select s.TenDocGia, s.SoDienThoai 
from DocGia s; 
-- Bai 4 -- 
update DocGia 
set diachi = ' 200 đường XYZ, Tp. Thủ Đức '
where MaDocGia = 2; 
delete from TacGia
where MaTacGia = 3;
-- Bai 5 -- 
create table sach (
masach int primary key auto_increment,
tensach varchar(200) not null,
namxuatban int,
matacgia int,
 foreign key(matacgia) references TacGia(MaTacGia)
 );
insert into sach(tensach,namxuatban,matacgia)
values ('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);
-- Bai 6 --
select * 
from sach 
where namxuatban >= 1990 and namxuatban <= 2000;
select *
from sach 
where tensach='Harry Potter và Hòn đá Phù Thủy'or'Harry Potter và Phòng chưa Bí mật';
select * 
from sach 
where MaTacGia = 1 and namxuatban > 2000;
-- Bài 7 -- 
select *
 from sach 
order by namxuatban DESC;
select s.TenDocGia
from DocGia s
order by TenDocGia ASC;
create table Phieumuon(
Maphieumuon int primary key auto_increment,
ngaymuon date,
ngaytra date null,
madocgia int,
foreign key (MaDocGia) references DocGia(MaDocGia),
foreign key (masach) references sach(masach)
);


