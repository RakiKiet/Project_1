use master;
go

-- Kiểm tra nếu database đã tồn tại thì xóa
if exists (
    select name from sys.databases 
    where name = '_1822040131_NguyenVuTuanKiet')
begin
    -- Ngắt tất cả các kết nối đang hoạt động để có quyền xóa 
    alter database _1822040131_NguyenVuTuanKiet set single_user with rollback immediate;
    drop database _1822040131_NguyenVuTuanKiet;
end
go

create database _1822040131_NguyenVuTuanKiet;
go
use _1822040131_NguyenVuTuanKiet;

create table diemSV (
    mssv varchar(10),
    ho_ten nvarchar(50),
    nhom int,
    vai_tro nvarchar(20),
    tk1 decimal(4, 2),
    tk2 decimal(4, 2),
    tk3 decimal(4, 2),
    giua_ky decimal(4, 2),
    cuoi_ky decimal(4, 2),
    constraint pk_mssv primary key (mssv)
);

create table qaNhom2 (
    mssv_q varchar(10),
    ho_ten_q nvarchar(50),
    nhom_q int,
    cau_hoi nvarchar(max),
    mssv_r varchar(10),
    ho_ten_r nvarchar(50),
    nhom_r int,
    constraint fk_mssv_q2 foreign key (mssv_q) references diemSV (mssv),
    constraint fk_mssv_r2 foreign key (mssv_r) references diemSV (mssv),
);

create table qaNhom3 (
    mssv_q varchar(10),
    ho_ten_q nvarchar(50),
    nhom_q int,
    cau_hoi nvarchar(max),
    mssv_r varchar(10),
    ho_ten_r nvarchar(50),
    nhom_r int,
    constraint fk_mssv_q3 foreign key (mssv_q) references diemSV (mssv),
    constraint fk_mssv_r3 foreign key (mssv_r) references diemSV (mssv)
);

create table qaNhom4 (
    mssv_q varchar(10),
    ho_ten_q nvarchar(50),
    nhom_q int,
    cau_hoi nvarchar(max),
    mssv_r varchar(10),
    ho_ten_r nvarchar(50),
    nhom_r int,
    constraint fk_mssv_q4 foreign key (mssv_q) references diemSV (mssv),
    constraint fk_mssv_r4 foreign key (mssv_r) references diemSV (mssv)
);

create table qaNhom5 (
    mssv_q varchar(10),
    ho_ten_q nvarchar(50),
    nhom_q int,
    cau_hoi nvarchar(max),
    mssv_r varchar(10),
    ho_ten_r nvarchar(50),
    nhom_r int,
    constraint fk_mssv_q5 foreign key (mssv_q) references diemSV (mssv),
    constraint fk_mssv_r5 foreign key (mssv_r) references diemSV (mssv)
);

create table qaNhom6 (
    mssv_q varchar(10),
    ho_ten_q nvarchar(50),
    nhom_q int,
    cau_hoi nvarchar(max),
    mssv_r varchar(10),
    ho_ten_r nvarchar(50),
    nhom_r int,
    constraint fk_mssv_q6 foreign key (mssv_q) references diemSV (mssv),
    constraint fk_mssv_r6 foreign key (mssv_r) references diemSV (mssv)
);
insert into diemSV values 
-- Nhóm 3
('1822040131', N'Nguyễn Vũ Tuấn Kiệt', 3, N'Trưởng nhóm', 7, 3, 8, 8, 10),
('162000785', N'Phan Ngọc Vương', 3, N'Thành viên', 8, 3, 8, 8, 10),
('1721030574', N'Bùi Vũ Nhật Quang', 3, N'Thành viên', 3, 3, 4, 7, 5),
('1721030936', N'Phạm Trần Trung Hiếu', 3, N'Thành viên', 3, 3, 4, 6, 5),
('1822041128', N'Nguyễn Hoài Nam', 3, N'Thành viên', 3, 3, 6, 6, 5),
('1822041106', N'Trần Nguyên Khoa', 3, N'Thành viên', 3, 3, 5, 6, 5),
('1822040352', N'Ngô Thành Tâm', 3, N'Thành viên', 5, 3, 5, 6, 5),
-- Nhóm 6
('1822031013', N'Biện Thế Anh', 6, N'Trưởng nhóm', 5, 3, 6, 5, 8),
('1822041017', N'Hồ Thái Thọ', 6, N'Thành viên', 5, 3, 7, 5, 5),
('1822041161', N'Vũ Trung Đức', 6, N'Thành viên', 3, 3, 7, 5, 5),
('1822040979', N'Phan Chiêu Luân', 6, N'Thành viên', 5, 3, 5, 5, 5),
('1822041391', N'Nguyễn Hoàng Đạt', 6, N'Thành viên', 0, 3, 0, 5, 5),
('1822031029', N'Cao Minh Thuận', 6, N'Thành viên', 5, 3, 6, 5, 5),
('1822041213', N'Vũ Minh Thuận', 6, N'Thành viên', 5, 3, 7, 5, 5),
('1822041564', N'Nguyễn Gia Huy', 6, N'Thành viên', 4, 3, 5, 5, 5),
-- Nhóm 5
('1822040583', N'Lê Minh Tú', 5, N'Trưởng nhóm', 6, 1.5, 7, 7, 3),
('1822040621', N'Đặng Bá Hoàng Quân', 5, N'Thành viên', 3, 1.5, 5, 7, 5),
('1822030487', N'Ngô Trọng Nhân Nghĩa', 5, N'Thành viên', 5, 5, 5, 4, 5),
('1822040134', N'Phan Minh Trường', 5, N'Thành viên', 4, 1.5, 5, 6, 5),
('1822040199', N'Lê Thị Kim Hà', 5, N'Thành viên', 4, 1.5, 5, 6, 5),
('1822030064', N'Nguyễn Trọng Tín', 5, N'Thành viên', 5, 1.5, 5, 6, 5),
-- Nhóm 4
('1822041903', N'Trần Minh Tâm', 4, N'Trưởng nhóm', 5, 1.5, 4, 5, 5),
('1822040139', N'Dương Hoàng Sang', 4, N'Thành viên', 0, 1.5, 0, 5, 5),
('1822040073', N'Vũ Đào Tiến Phát', 4, N'Thành viên', 3, 1.5, 5, 5, 5),
('1822040092', N'Nguyễn Gia Huy', 4, N'Thành viên', 3, 1.5, 5, 5, 5),
('1721030849', N'Dương Thị Hương Giang', 4, N'Thành viên', 5, 1.5, 5, 7.5, 5),
('1822040641', N'Phạm Thị Minh Ánh', 4, N'Thành viên', 5, 1.5, 6, 5, 5),
('1822020129', N'Lê Phước Hậu', 4, N'Thành viên', 5, 1.5, 6, 5, 5),
('1822040075', N'Lý Minh', 4, N'Thành viên', 3, 1.5, 5, 5, 5),
-- Nhóm 2
('1822030802', N'Trương Hữu Khánh', 2, N'Trưởng nhóm', 2, 1.5, 0, 5, 5),
('1822040670', N'Nguyễn Ngọc Thiện', 2, N'Thành viên', 3, 1.5, 0, 5, 5),
('1822040853', N'Hoàng Ngọc Thắng', 2, N'Thành viên', 3, 1.5, 0, 5, 5),
('1822041602', N'Nguyễn Hồng Phúc', 2, N'Thành viên', 3, 1.5, 0, 5, 5),
('1822040664', N'Hoàng Lâm', 2, N'Thành viên', 3, 1.5, 0, 5, 5),
('1822041823', N'Phạm Đức Tùng', 2, N'Thành viên', 3, 1.5, 6, 5, 5),
('162001158', N'Trần Quang Tiến', 2, N'Thành viên', 1, 1.5, 4, 5, 5);

-- Nhóm 2
insert into qaNhom2 
values  
('1822040583', N'Lê Minh Tú', 5, 
N'Vì sao Graph Database lại phù hợp với mạng xã hội?', 
'1822040664', N'Hoàng Lâm', 2),
('1822040131', N'Nguyễn Vũ Tuấn Kiệt', 3, 
N'Vì sao cần mã hóa mật khẩu trong cơ sở dữ liệu?', 
'1822030802', N'Trương Hữu Khánh', 2),
('1721030849', N'Dương Thị Hương Giang', 4, 
N'Sự khác nhau giữa RDBMS và NoSQL', 
'1822041602', N'Nguyễn Hồng Phúc', 2),
('1822040621', N'Đặng Bá Hoàng Quân', 5, 
N'Khi số lượng người dùng lên đến hàng triệu, bạn sẽ áp dụng chiến lược Sharding dựa trên tiêu chí nào? Vì sao?', 
'162001158', N'Trần Quang Tiến', 2),
('1822040073', N'Vũ Đào Tiến Phát', 4, 
N'Tại sao cần hash mật khẩu thay vì lưu trực tiếp trong database?', 
'1822040670', N'Nguyễn Ngọc Thiện', 2),
('1822030064', N'Nguyễn Trọng Tín', 5, 
N'Khi nào nên dùng sharding thay vì replication?', 
'1822030802', N'Trương Hữu Khánh', 2),
('1822040352', N'Ngô Thành Tâm', 3, 
N'Mạng xã hội có cần CSDL phân tán không? Vì sao?', 
'1822040853', N'Hoàng Ngọc Thắng', 2),
('1822040134', N'Phan Minh Trường', 5, 
N'Tại sao bảng Like không gộp vào bảng Post?', 
'1822041823', N'Phạm Đức Tùng', 2);
-- Nhóm 3
insert into qaNhom3 
values  
('1822040583', N'Lê Minh Tú', 5, 
N'Cột ''họ tên'' hay cột ''họ'' và cột ''tên'' thì cái nào tối ưu hơn?', 
'1822040131', N'Nguyễn Vũ Tuấn Kiệt', 3),
('1822031013', N'Biện Thế Anh', 6, 
N'Chưa làm rõ CSDL phân tán query chậm vì đâu? Giải pháp để design toàn vẹn?', 
'1822041106', N'Trần Nguyên Khoa', 3),
('1822040621', N'Đặng Bá Hoàng Quân', 5, 
N'CSDL phân tán khác gì với tập trung', 
'1721030936', N'Phạm Trần Trung Hiếu', 3),
('1822031029', N'Cao Minh Thuận', 6, 
N'Mục tiêu của hệ CSDL phân tán?', 
'1822041128', N'Nguyễn Hoài Nam', 3),
('1822041391', N'Nguyễn Hoàng Đạt', 6, 
N'Những yếu tố ảnh hưởng đến performance?', 
'1822040352', N'Ngô Thành Tâm', 3),
('1822040979', N'Phan Chiêu Luân', 6, 
N'Ưu nhược của CSDL phân tán?', 
'1721030574', N'Bùi Vũ Nhật Quang', 3);
-- Nhóm 4
insert into qaNhom4 
values  
('1822040853', N'Hoàng Ngọc Thắng', 2, 
N'Trong phân mảnh ngang nếu 2 mảnh có chứa cùng 1 hàng dữ liệu giống nhau thì làm gì?', 
'1822041903', N'Trần Minh Tâm', 4),
('1822040131', N'Nguyễn Vũ Tuấn Kiệt', 3, 
N'Tại sao tái thiết lại cần nguyên tắc?', 
'1822041903', N'Trần Minh Tâm', 4),
('1822040664', N'Hoàng Lâm', 2, 
N'Solution check tính đầy đủ của defrag', 
'1822020129', N'Lê Phước Hậu', 4),
('1822040583', N'Lê Minh Tú', 5, 
N'Mục đích chính phân mảnh dọc và chức năng', 
'1721030849', N'Dương Thị Hương Giang', 4),
('1822040670', N'Nguyễn Ngọc Thiện', 2, 
N'Khi nào ưu tiên dọc, ngang?', 
'1721030849', N'Dương Thị Hương Giang', 4),
('1822041128', N'Nguyễn Hoài Nam', 3, 
N'Khi dữ liệu thay đổi thường xuyên thì hạn chế loại phân mảnh nào?', 
'1822040641', N'Phạm Thị Minh Ánh', 4),
('1822040621', N'Đặng Bá Hoàng Quân', 5, 
N'Khó khăn khi phân mảnh', 
'1822040641', N'Phạm Thị Minh Ánh', 4),
('1822040199', N'Lê Thị Kim Hà', 5, 
N'Làm thế nào để tối ưu query khi phân mảnh?', 
'1822040075', N'Lý Minh', 4),
('162000785', N'Phan Ngọc Vương', 3, 
N'Cách xác định dữ liệu ko bị mất khi phân mảnh', 
'1822040092', N'Nguyễn Gia Huy', 4),
('1822031029', N'Cao Minh Thuận', 6, 
N'Sau khi phân mảnh, bảng gốc thay đổi data thì xử lý như thế nào?', 
'1822040092', N'Nguyễn Gia Huy', 4),
('1822030064', N'Nguyễn Trọng Tín', 5, 
N'Vì sao bigdata gây quá tải cho hệ thống tập trung?', 
'1822040139', N'Dương Hoàng Sang', 4),
('1822030802', N'Trương Hữu Khánh', 2, 
N'Khi phần mảnh cần đảm bảo những tiêu chí nào để hệ thống hoạt động hiệu quả?', 
'1822040139', N'Dương Hoàng Sang', 4),
('1822040979', N'Phan Chiêu Luân', 6, 
N'Hệ thống lớn thường dùng giải pháp phân mảnh nào?', 
'1822040073', N'Vũ Đào Tiến Phát', 4),
('1822040134', N'Phan Minh Trường', 5, 
N'Kỹ thuật nối mảnh', 
'1822040073', N'Vũ Đào Tiến Phát', 4);
-- Nhóm 5
insert into qaNhom5 
values  
('1721030849', N'Dương Thị Hương Giang', 4, 
N'Ý nghĩa của sự trong suốt', 
'1822040134', N'Phan Minh Trường', 5),
('1822040641', N'Phạm Thị Minh Ánh', 4, 
N'So sánh tối ưu hóa query trong phân tán và tập trung', 
'1822040583', N'Lê Minh Tú', 5),
('1822040352', N'Ngô Thành Tâm', 3, 
N'Lỗi không fix lâu dài có ảnh hưởng không?', 
'1822040134', N'Phan Minh Trường', 5),
('1822041823', N'Phạm Đức Tùng', 2, 
N'Nên chọn C,A,P? Vì sao?', 
'1822040199', N'Lê Thị Kim Hà', 5),
('1822040073', N'Vũ Đào Tiến Phát', 4, 
N'Hiện tượng mất tính nhất quán cục bộ xảy ra khi nào?', 
'1822040621', N'Đặng Bá Hoàng Quân', 5),
('1822030802', N'Trương Hữu Khánh', 2, 
N'Có những loại phân tán nào?', 
'1822040583', N'Lê Minh Tú', 5),
('1822040092', N'Nguyễn Gia Huy', 4, 
N'Tại sao không đạt 3 CAP?', 
'1822040199', N'Lê Thị Kim Hà', 5),
('1822031029', N'Cao Minh Thuận', 6, 
N'Middleware có bị nghẽn không?', 
'1822030064', N'Nguyễn Trọng Tín', 5),
('1822041128', N'Nguyễn Hoài Nam', 3, 
N'Vì sao 2PC đảm bảo tính an toàn nhưng làm giảm performance?', 
'1822030064', N'Nguyễn Trọng Tín', 5),
('1822040670', N'Nguyễn Ngọc Thiện', 2, 
N'Tại sao csdl phân tán liên quan đến kỹ thuật nhân bản?', 
'1822040621', N'Đặng Bá Hoàng Quân', 5),
('1822040139', N'Dương Hoàng Sang', 4, 
N'Khi nào nên dùng tính nhất quán cuối cùng?', 
'1822030064', N'Nguyễn Trọng Tín', 5);
-- Nhóm 6
insert into qaNhom6 
values  
('1822041106', N'Trần Nguyên Khoa', 3, 
N'Encode có làm slowdown system ko?', 
'1822031013', N'Biện Thế Anh', 6),
('1822041128', N'Nguyễn Hoài Nam', 3, 
N'Làm sao để detect data bị thay đổi thành rollback?', 
'1822041017', N'Hồ Thái Thọ', 6),
('1822040352', N'Ngô Thành Tâm', 3, 
N'Điểm yếu nào csdl phân tán dễ bị tấn công và cách khắc phục là gì?', 
'1822031029', N'Cao Minh Thuận', 6),
('1721030936', N'Phạm Trần Trung Hiếu', 3, 
N'Sự khác nhau giữa author và authent', 
'1822041564', N'Nguyễn Gia Huy', 6),
('1822040583', N'Lê Minh Tú', 5, 
N'Injection và Defend', 
'1822041391', N'Nguyễn Hoàng Đạt', 6),
('1822030064', N'Nguyễn Trọng Tín', 5, 
N'Làm sao bảo mật data backup?', 
'1822041161', N'Vũ Trung Đức', 6),
('1721030574', N'Bùi Vũ Nhật Quang', 3, 
N'2FA có phân mảnh không? Cái nào ảnh hưởng lớn nhất?', 
'1822040979', N'Phan Chiêu Luân', 6),
('162000785', N'Phan Ngọc Vương', 3, 
N'Khái niệm TSL/SSL + Performance. Tại sao?', 
'1822041213', N'Vũ Minh Thuận', 6),
('1822040131', N'Nguyễn Vũ Tuấn Kiệt', 3, 
N'Encrypt rồi có bị data không lộ những gì?', 
'1822031029', N'Cao Minh Thuận', 6),
('1822040621', N'Đặng Bá Hoàng Quân', 5, 
N'NODE có ảnh hưởng khi bị tấn công?', 
'1822041161', N'Vũ Trung Đức', 6);

-- Tạo VIEW tổng hợp 5 bảng qaActivity
go
create view v_qaAll as
select * from qaNhom2
union all -- Dùng union all để không mất dữ liệu trùng
select * from qaNhom3
union all
select * from qaNhom4
union all
select * from qaNhom5
union all
select * from qaNhom6;
go
-- Tạo bảng để tính điểm cộng TK1
select mssv, ho_ten, nhom 
into tk1Plus from diemSV;
go
alter table tk1Plus 
add 
    nhom_2 decimal(4, 2), 
    nhom_3 decimal(4, 2), 
    nhom_4 decimal(4, 2), 
    nhom_5 decimal(4, 2), 
    nhom_6 decimal(4, 2), 
    diem_cong_tk1 decimal(4, 2), 
    tk1_final decimal(4, 2);

-- Tạo bảng để tính điểm cộng TK2
select mssv, ho_ten 
into tk2Plus from diemSV;
go
alter table tk2Plus 
add 
    diem_tra_loi decimal(4, 2), 
    diem_cong_tk2 decimal(4, 2), 
    tk2_final decimal(4, 2);

-- Tạo bảng để tính điểm tổng kết / trung bình môn
select d.mssv, d.ho_ten 
into tbMon 
from diemSV d
go
alter table tbMon 
add [AVG] decimal (4, 2), ket_qua nvarchar(3);
go
create or alter procedure sp_CapNhatDiemTuDong (
    -- @mssv_updated varchar(10) = null
    @mssv1 varchar(10) = null, 
    @mssv2 varchar(10) = null
)
as
begin
    -- Ngăn chặn các thông báo n rows affected từ các lệnh update nội bộ
    set nocount on;

    -- 1. Reset các cột điểm về 0 trong bảng tk1Plus
    update tk1Plus 
    set nhom_2 = 0, nhom_3 = 0, nhom_4 = 0, nhom_5 = 0, nhom_6 = 0, 
        diem_cong_tk1 = 0, tk1_final = 0;

    -- 2. Tính điểm đặt câu hỏi (mssv_q) cho từng nhóm
    update t1 
    set 
        t1.nhom_2 = sub.p2, 
        t1.nhom_3 = sub.p3, 
        t1.nhom_4 = sub.p4, 
        t1.nhom_5 = sub.p5, 
        t1.nhom_6 = sub.p6 
    from tk1Plus t1
    join (
        -- Chạy truy vấn này trước để biết kết quả
        select mssv_q, ho_ten_q, 
            sum(case when nhom_r = 2 then 0.25 else 0 end) as p2, 
            sum(case when nhom_r = 3 then 0.5 else 0 end) as p3, 
            sum(case when nhom_r = 4 then 0.25 else 0 end) as p4, 
            sum(case when nhom_r = 5 then 0.25 else 0 end) as p5, 
            sum(case when nhom_r = 6 then 0.25 else 0 end) as p6 
        from v_qaAll 
        group by mssv_q, ho_ten_q
    ) sub on t1.mssv = sub.mssv_q;

    -- 3. Tính điểm thưởng cho cả nhóm khi trả lời câu hỏi
    with bangTraLoi as (
        -- Chạy truy vấn này trước để biết kết quả
        select 
            nhom_r, 
            count(*) * (case when nhom_r = 3 then 0.5 else 0.25 end) as [Tổng điểm nhóm]
        from v_qaAll 
        group by nhom_r
    )
    update t1 
    set 
        t1.nhom_2 = case 
            when t.nhom_r = 2 
            then t.[Tổng điểm nhóm] else t1.nhom_2 end, 
        t1.nhom_3 = case 
            when t.nhom_r = 3 
            then t.[Tổng điểm nhóm] else t1.nhom_3 end, 
        t1.nhom_4 = case 
            when t.nhom_r = 4 
            then t.[Tổng điểm nhóm] else t1.nhom_4 end, 
        t1.nhom_5 = case 
            when t.nhom_r = 5 
            then t.[Tổng điểm nhóm] else t1.nhom_5 end, 
        t1.nhom_6 = case 
            when t.nhom_r = 6 
            then t.[Tổng điểm nhóm] else t1.nhom_6 end
    from tk1Plus t1 
    join bangTraLoi t on t1.nhom = t.nhom_r;

    -- 4. Tính cột diem_cong_tk1 (Tổng các cột nhom_x)
    update tk1Plus
    set diem_cong_tk1 = 
        nhom_2 + nhom_3 + nhom_4 + nhom_5 + nhom_6;

    -- 5. Tính tk1_final (tk1 + diem_cong_tk1, max 10)
    update t1 
    set tk1_final = 
        case 
            when (isnull(tk1, 0) + diem_cong_tk1) > 10 then 10 -- Những ai ko nộp bài tk1/tk2 thì sẽ không cộng điểm
            else (isnull(tk1, 0) + diem_cong_tk1)
        end 
    from tk1Plus t1 
    inner join diemSV d on t1.mssv = d.mssv;
    
    -- 6. Reset các cột điểm về 0 trong bảng tk2Plus
    update tk2Plus 
    set diem_tra_loi = 0, diem_cong_tk2 = 0, tk2_final = 0;

    -- 7. Tính điểm cá nhân trả lời câu hỏi (diem_tra_loi)
    update t2
    set t2.diem_tra_loi = sub.tong_diem
    from tk2Plus t2
    join (
        select mssv_r, 
        sum(case 
            when nhom_r = 3 
            then 0.5 else 0.25 end) as tong_diem
        from v_qaAll group by mssv_r
    ) sub ON t2.mssv = sub.mssv_r;

    -- 8. Tính cột diem_cong_tk2 (diem_cong_tk1 + diem_tra_loi)
    update t2 
    set t2.diem_cong_tk2 = 
        t1.diem_cong_tk1 + t2.diem_tra_loi 
    from tk2Plus t2 
    inner join tk1Plus t1 on t2.mssv = t1.mssv;

    -- 9. Tính tk2_final (tk2 + diem_cong_tk2, max 10)
    update t2 
    set tk2_final = 
        case 
            when (isnull(tk2, 0) + diem_cong_tk2) > 10 then 10
            else (isnull(tk2, 0) + diem_cong_tk2)
        end 
    from tk2Plus t2 
    inner join diemSV d on t2.mssv = d.mssv;
    
    ---- 10. Xóa bảng diemSV_final cũ nếu đã tồn tại để cập nhật mới
    --if OBJECT_ID('diemSV_final', 'U') is not null
    --    drop table diemSV_final;

    ---- 11. Gộp dữ liệu vào bảng diemSV_final
    --select d.*, 
    --    t1.diem_cong_tk1, t1.tk1_final, 
    --    t2.diem_cong_tk2, t2.tk2_final 
    --into diemSV_final 
    --from diemSV d 
    --left join tk1Plus t1 on d.mssv = t1.mssv 
    --left join tk2Plus t2 on d.mssv = t2.mssv;
    --alter table diemSV_final 
    --add [AVG] decimal(4, 2), ket_qua nvarchar(3);

    -- 10. Reset các cột điểm về 0
    update tbMon 
    set [AVG] = 0;

    -- 11. Tính cột AVG của 3 cột thường kỳ, giữa kỳ và cuối kỳ
    update tbm 
    set [AVG] = 
    case 
        when (((t1.tk1_final + t2.tk2_final + d.tk3) / 3.0) * 0.3 + 
            d.giua_ky * 0.2 + d.cuoi_ky * 0.5) > 10 
        then 10 
        else ((t1.tk1_final + t2.tk2_final + d.tk3) / 3.0) * 0.3 + 
            d.giua_ky * 0.2 + d.cuoi_ky * 0.5
    end, 

    ket_qua = 
    case 
        when (((t1.tk1_final + t2.tk2_final + d.tk3) / 3.0) * 0.3 + 
            d.giua_ky * 0.2 + d.cuoi_ky * 0.5) >= 4 
        then N'Đạt' 
        else N'Rớt' 
    end 
    from tbMon tbm 
    inner join diemSV d on tbm.mssv = d.mssv 
    inner join tk1Plus t1 on tbm.mssv = t1.mssv 
    inner join tk2Plus t2 on tbm.mssv = t2.mssv;
    
    --if OBJECT_ID('v_diemSV_final', 'V') is not null 
    --    drop view v_diemSV_final;

    ---- 12. Tạo bảng VIEW diemSV_final
    --create view dbo.v_diemSV_final with schemabinding as 
    --select d.mssv, d.ho_ten, d.nhom, d.vai_tro, 
    --    d.tk1, d.tk2, d.tk3, d.giua_ky, d.cuoi_ky, 
    --    t1.diem_cong_tk1, t1.tk1_final, 
    --    t2.diem_cong_tk2, t2.tk2_final, 
    --    tbm.[AVG], tbm.ket_qua 
    --from dbo.diemSV d 
    --inner join dbo.tk1Plus t1 on d.mssv = t1.mssv 
    --inner join dbo.tk2Plus t2 on d.mssv = t2.mssv 
    --inner join dbo.tbMon tbm on d.mssv = tbm.mssv;
    
    ---- 13. Tạo INDEX VIEW v_diemSV_final
    --create unique clustered index idx_mssv on v_diemSV_final(mssv);

    --print N'--- THÔNG BÁO ---';
    --print N'Dữ liệu đã được cập nhật vào diemSV_final.';

    -- Lấy số lượng sinh viên trong lớp để hiển thị

    --declare @n int;
    --select @n = count(*) from diemSV;
    --print N'--- THÔNG BÁO ---';
    --print N'Dữ liệu đã được cập nhật vào diemSV_final.';
    --print '(' + cast(@n as nvarchar(10)) + ' row affected)';

    --print N'--- THÔNG BÁO ---';
    --if @mssv_updated is not null 
    --begin
    --    declare @hoten nvarchar(50);
    --    select @hoten = ho_ten from diemSV where mssv = @mssv_updated;
    --    print N'Điểm của ' + isnull(@hoten, @mssv_updated) + N' đã được cập nhật lại vào diemSV_final.';
    --end
    --else 
    --begin
    --    print N'Dữ liệu đã được cập nhật vào diemSV_final.';
    --end

    print N'--- THÔNG BÁO ---';
    if @mssv1 is not null and @mssv2 is not null
    begin
        declare @ten1 nvarchar(50), @ten2 nvarchar(50);
        select @ten1 = ho_ten from diemSV where mssv = @mssv1;
        select @ten2 = ho_ten from diemSV where mssv = @mssv2;
        print N'Điểm của ' + isnull(@ten1, @mssv1) + N' và ' + isnull(@ten2, @mssv2) + N' đã được cập nhật lại vào diemSV_final.';
    end
    else if @mssv1 is not null
    begin
        declare @tenDon nvarchar(50);
        select @tenDon = ho_ten from diemSV where mssv = @mssv1;
        print N'Điểm của ' + isnull(@tenDon, @mssv1) + N' đã được cập nhật lại vào diemSV_final.';
    end
    else
    begin
        print N'Dữ liệu đã được cập nhật vào diemSV_final.';
    end
end;
go
exec sp_CapNhatDiemTuDong;
-- Tạo bảng VIEW diemSV_final
go
create view dbo.v_diemSV_final with schemabinding as 
select d.mssv, d.ho_ten, d.nhom, d.vai_tro, 
    d.tk1, d.tk2, d.tk3, d.giua_ky, d.cuoi_ky, 
    t1.diem_cong_tk1, t1.tk1_final, 
    t2.diem_cong_tk2, t2.tk2_final, 
    tbm.[AVG], tbm.ket_qua 
from dbo.diemSV d 
inner join dbo.tk1Plus t1 on d.mssv = t1.mssv 
inner join dbo.tk2Plus t2 on d.mssv = t2.mssv 
inner join dbo.tbMon tbm on d.mssv = tbm.mssv;
go
    
-- Tạo INDEX VIEW v_diemSV_final
create unique clustered index idx_mssv on v_diemSV_final(mssv);

-- Trigger cho diemSV
go
create or alter trigger trg_UpdateDiemSV on diemSV
after update
as
begin
    --if @@nestlevel > 1 return; -- Ngăn chặn đệ quy vô hạn
    --declare @mssv varchar(10);
    --select @mssv = mssv from inserted; -- Lấy MSSV của dòng vừa cập nhật
    --exec sp_CapNhatDiemTuDong @mssv;
    set nocount on;
    if @@nestlevel > 1 return;
    declare @mssv varchar(10);
    declare @tk1 decimal(4,2), @tk2 decimal(4,2), @tk3 decimal(4,2), 
        @gk decimal(4,2), @ck decimal(4,2);
    -- Lấy dữ liệu mới nhất từ bảng inserted
    select @mssv = mssv, @tk1 = tk1, @tk2 = tk2, @tk3 = tk3, 
           @gk = giua_ky, @ck = cuoi_ky 
    from inserted;
    -- Kiểm tra lỗi điểm > 10
    declare @tenCotLoi nvarchar(20) = '';
    if @tk1 > 10 set @tenCotLoi = 'tk1';
    else if @tk2 > 10 set @tenCotLoi = 'tk2';
    else if @tk3 > 10 set @tenCotLoi = 'tk3';
    else if @gk > 10 set @tenCotLoi = 'giua_ky';
    else if @ck > 10 set @tenCotLoi = 'cuoi_ky';
    -- Nếu phát hiện điểm không hợp lệ
    if @tenCotLoi <> '' 
    begin
        print N'---THÔNG BÁO---';
        print N'Điểm ' + @tenCotLoi + N' đạt trên 10. Vui lòng cập nhật lại.';
        -- Hủy bỏ lệnh update để bảo vệ dữ liệu
        rollback transaction;
        return;
    end
    -- Nếu điểm hợp lệ, tiến hành cập nhật hệ thống điểm tự động
    exec sp_CapNhatDiemTuDong @mssv;
end;

-- 1. Trigger cho nhóm 2
go
create or alter trigger trg_UpdateNhom2 on qaNhom2 
after insert, update, delete
as
begin
    if @@nestlevel > 1 return;
    
    declare @q varchar(10), @r varchar(10);

    -- Nếu là Insert hoặc Update, lấy dữ liệu từ bảng inserted
    if exists (select * from inserted)
    begin
        select @q = mssv_q, @r = mssv_r from inserted;
    end
    -- Nếu là Delete, lấy dữ liệu từ bảng deleted
    else
    begin
        select @q = mssv_q, @r = mssv_r from deleted;
    end
    
    exec sp_CapNhatDiemTuDong @q, @r;
end;

-- 2. Trigger cho nhóm 3
go
create or alter trigger trg_UpdateNhom3 on qaNhom3 
after insert, update, delete
as
begin
    if @@nestlevel > 1 return;
    
    declare @q varchar(10), @r varchar(10);

    -- Nếu là Insert hoặc Update, lấy dữ liệu từ bảng inserted
    if exists (select * from inserted)
    begin
        select @q = mssv_q, @r = mssv_r from inserted;
    end
    -- Nếu là Delete, lấy dữ liệu từ bảng deleted
    else
    begin
        select @q = mssv_q, @r = mssv_r from deleted;
    end
    
    exec sp_CapNhatDiemTuDong @q, @r;
end;

-- 3. Trigger cho nhóm 4
go
create or alter trigger trg_UpdateNhom4 on qaNhom4 
after insert, update, delete
as
begin
    if @@nestlevel > 1 return;
    
    declare @q varchar(10), @r varchar(10);

    -- Nếu là Insert hoặc Update, lấy dữ liệu từ bảng inserted
    if exists (select * from inserted)
    begin
        select @q = mssv_q, @r = mssv_r from inserted;
    end
    -- Nếu là Delete, lấy dữ liệu từ bảng deleted
    else
    begin
        select @q = mssv_q, @r = mssv_r from deleted;
    end
    
    exec sp_CapNhatDiemTuDong @q, @r;
end;

-- 4. Trigger cho nhóm 5
go
create or alter trigger trg_UpdateNhom5 on qaNhom5 
after insert, update, delete
as
begin
    if @@nestlevel > 1 return;
    
    declare @q varchar(10), @r varchar(10);

    -- Nếu là Insert hoặc Update, lấy dữ liệu từ bảng inserted
    if exists (select * from inserted)
    begin
        select @q = mssv_q, @r = mssv_r from inserted;
    end
    -- Nếu là Delete, lấy dữ liệu từ bảng deleted
    else
    begin
        select @q = mssv_q, @r = mssv_r from deleted;
    end
    
    exec sp_CapNhatDiemTuDong @q, @r;
end;

-- 5. Trigger cho nhóm 6
go
create or alter trigger trg_UpdateNhom6 on qaNhom6 
after insert, update, delete
as
begin
    if @@nestlevel > 1 return;
    
    declare @q varchar(10), @r varchar(10);

    -- Nếu là Insert hoặc Update, lấy dữ liệu từ bảng inserted
    if exists (select * from inserted)
    begin
        select @q = mssv_q, @r = mssv_r from inserted;
    end
    -- Nếu là Delete, lấy dữ liệu từ bảng deleted
    else
    begin
        select @q = mssv_q, @r = mssv_r from deleted;
    end
    
    exec sp_CapNhatDiemTuDong @q, @r;
end;

-- 6. Trigger cho tk1Plus
go
create or alter trigger trg_UpdateTK1Plus on tk1Plus 
after insert, update, delete
as
begin
    if @@nestlevel > 1 return;
    exec sp_CapNhatDiemTuDong;
end;

-- 7. Trigger cho tk2Plus
go
create or alter trigger trg_UpdateTK2Plus on tk2Plus 
after insert, update, delete
as
begin
    if @@nestlevel > 1 return;
    exec sp_CapNhatDiemTuDong;
end;

-- 8. Trigger cho tbMon
go
create or alter trigger trg_UpdateTBMon on tbMon 
after insert, update, delete
as
begin
    if @@nestlevel > 1 return;
    exec sp_CapNhatDiemTuDong;
end;

-- PROCEDURE truy vấn theo MSSV
go
create or alter procedure sp_layDiemTBSinhVien (@mssv varchar(10))
as
begin
    
    select ho_ten, [AVG] 
    from v_diemSV_final 
    where mssv = @mssv;
end;
go

exec sp_layDiemTBSinhVien '1822040131';
--select * from v_diemSV_final order by nhom, vai_tro desc;

-- Thử edit dữ liệu để kiểm tra 
-- có tự động cập nhật dữ liệu hay không

--update diemSV set cuoi_ky = 4 where mssv = '1822040131';

--insert into qaNhom3 values 
--('1822040664', N'Hoàng Lâm', 2, 
--N'Câu hỏi test', '1822040131', N'Nguyễn Vũ Tuấn Kiệt', 3);

--delete from qaNhom3 where mssv_q = '1822040664';

select * from v_diemSV_final /*where mssv = '1822040664' */
order by nhom, vai_tro desc;