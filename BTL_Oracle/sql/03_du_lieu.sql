-- =====================================================================
-- 03. NHẬP DỮ LIỆU MẪU (mỗi bảng tối thiểu 5 bản ghi) - chạy bằng user THUVIEN
-- =====================================================================
SET ECHO ON
SET DEFINE OFF
ALTER SESSION SET NLS_DATE_FORMAT = 'DD/MM/YYYY';

-- THE_LOAI (7)
INSERT INTO THE_LOAI (MA_THE_LOAI, TEN_THE_LOAI, MO_TA) VALUES (1, 'Văn học Việt Nam', 'Tiểu thuyết, truyện ngắn của tác giả Việt Nam');
INSERT INTO THE_LOAI (MA_THE_LOAI, TEN_THE_LOAI, MO_TA) VALUES (2, 'Văn học nước ngoài', 'Tác phẩm dịch từ văn học thế giới');
INSERT INTO THE_LOAI (MA_THE_LOAI, TEN_THE_LOAI, MO_TA) VALUES (3, 'Khoa học - Công nghệ', 'Sách khoa học phổ thông, công nghệ thông tin');
INSERT INTO THE_LOAI (MA_THE_LOAI, TEN_THE_LOAI, MO_TA) VALUES (4, 'Kinh tế - Kỹ năng', 'Kinh doanh, tài chính, phát triển bản thân');
INSERT INTO THE_LOAI (MA_THE_LOAI, TEN_THE_LOAI, MO_TA) VALUES (5, 'Thiếu nhi', 'Truyện tranh, truyện cho thiếu nhi');
INSERT INTO THE_LOAI (MA_THE_LOAI, TEN_THE_LOAI, MO_TA) VALUES (6, 'Lịch sử - Xã hội', 'Lịch sử, văn hóa, xã hội');
INSERT INTO THE_LOAI (MA_THE_LOAI, TEN_THE_LOAI, MO_TA) VALUES (7, 'Giáo trình - Tham khảo', 'Giáo trình, sách giáo khoa');

-- TAC_GIA (12)
INSERT INTO TAC_GIA VALUES (1,  'Nguyễn Nhật Ánh', 1955, 'Việt Nam', 'Nhà văn chuyên viết cho tuổi mới lớn');
INSERT INTO TAC_GIA VALUES (2,  'Tô Hoài', 1920, 'Việt Nam', 'Tác giả Dế Mèn phiêu lưu ký');
INSERT INTO TAC_GIA VALUES (3,  'Ngô Tất Tố', 1894, 'Việt Nam', 'Nhà văn hiện thực phê phán');
INSERT INTO TAC_GIA VALUES (4,  'Haruki Murakami', 1949, 'Nhật Bản', 'Nhà văn Nhật Bản đương đại');
INSERT INTO TAC_GIA VALUES (5,  'Paulo Coelho', 1947, 'Brazil', 'Tác giả Nhà giả kim');
INSERT INTO TAC_GIA VALUES (6,  'J.K. Rowling', 1965, 'Anh', 'Tác giả bộ truyện Harry Potter');
INSERT INTO TAC_GIA VALUES (7,  'Dale Carnegie', 1888, 'Mỹ', 'Tác giả sách kỹ năng giao tiếp');
INSERT INTO TAC_GIA VALUES (8,  'Robert C. Martin', 1952, 'Mỹ', 'Kỹ sư phần mềm, tác giả Clean Code');
INSERT INTO TAC_GIA VALUES (9,  'Stephen Hawking', 1942, 'Anh', 'Nhà vật lý lý thuyết');
INSERT INTO TAC_GIA VALUES (10, 'Yuval Noah Harari', 1976, 'Israel', 'Nhà sử học, tác giả Sapiens');
INSERT INTO TAC_GIA VALUES (11, 'Antoine de Saint-Exupéry', 1900, 'Pháp', 'Tác giả Hoàng tử bé');
INSERT INTO TAC_GIA VALUES (12, 'Nhiều tác giả', NULL, 'Việt Nam', 'Sách do tập thể tác giả biên soạn');

-- NHA_XUAT_BAN (6)
INSERT INTO NHA_XUAT_BAN VALUES (1, 'NXB Trẻ', '161B Lý Chính Thắng, Q.3, TP.HCM', '02839316289', 'hopthubandoc@nxbtre.com.vn');
INSERT INTO NHA_XUAT_BAN VALUES (2, 'NXB Kim Đồng', '55 Quang Trung, Hai Bà Trưng, Hà Nội', '02439434730', 'info@nxbkimdong.com.vn');
INSERT INTO NHA_XUAT_BAN VALUES (3, 'NXB Văn học', '18 Nguyễn Trường Tộ, Ba Đình, Hà Nội', '02437161518', 'nxbvanhoc@gmail.com');
INSERT INTO NHA_XUAT_BAN VALUES (4, 'NXB Hội Nhà văn', '65 Nguyễn Du, Hai Bà Trưng, Hà Nội', '02438222135', 'nxbhoinhavan@gmail.com');
INSERT INTO NHA_XUAT_BAN VALUES (5, 'NXB Giáo dục Việt Nam', '81 Trần Hưng Đạo, Hoàn Kiếm, Hà Nội', '02438220801', 'nxbgd@moet.edu.vn');
INSERT INTO NHA_XUAT_BAN VALUES (6, 'NXB Tổng hợp TP.HCM', '62 Nguyễn Thị Minh Khai, Q.1, TP.HCM', '02838225340', 'tonghop@nxbhcm.com.vn');

-- SACH (20)
INSERT INTO SACH VALUES ('S0001', 'Tôi thấy hoa vàng trên cỏ xanh', 1, 1, 1, 2018, 378, 125000, 5, 5, DATE '2026-01-05', 'Câu chuyện tuổi thơ ở làng quê Việt Nam');
INSERT INTO SACH VALUES ('S0002', 'Mắt biếc', 1, 1, 1, 2019, 300, 110000, 4, 4, DATE '2026-01-05', 'Mối tình đơn phương của Ngạn dành cho Hà Lan');
INSERT INTO SACH VALUES ('S0003', 'Dế Mèn phiêu lưu ký', 5, 2, 2, 2020, 150, 60000, 6, 6, DATE '2026-01-10', 'Cuộc phiêu lưu của chú Dế Mèn');
INSERT INTO SACH VALUES ('S0004', 'Tắt đèn', 1, 3, 3, 2017, 220, 70000, 3, 3, DATE '2026-01-10', 'Cuộc sống người nông dân trước Cách mạng');
INSERT INTO SACH VALUES ('S0005', 'Rừng Na Uy', 2, 4, 4, 2021, 550, 155000, 3, 3, DATE '2026-02-01', 'Tiểu thuyết nổi tiếng của Murakami');
INSERT INTO SACH VALUES ('S0006', 'Kafka bên bờ biển', 2, 4, 4, 2020, 600, 165000, 2, 2, DATE '2026-02-01', 'Hành trình kỳ lạ của cậu bé 15 tuổi');
INSERT INTO SACH VALUES ('S0007', 'Nhà giả kim', 2, 5, 3, 2020, 228, 79000, 5, 5, DATE '2026-02-15', 'Hành trình theo đuổi ước mơ của Santiago');
INSERT INTO SACH VALUES ('S0008', 'Harry Potter và Hòn đá Phù thủy', 2, 6, 1, 2022, 366, 150000, 4, 4, DATE '2026-03-01', 'Tập đầu tiên trong bộ truyện Harry Potter');
INSERT INTO SACH VALUES ('S0009', 'Harry Potter và Phòng chứa Bí mật', 2, 6, 1, 2022, 400, 160000, 3, 3, DATE '2026-03-01', 'Tập thứ hai trong bộ truyện Harry Potter');
INSERT INTO SACH VALUES ('S0010', 'Đắc nhân tâm', 4, 7, 6, 2021, 320, 86000, 6, 6, DATE '2026-03-10', 'Nghệ thuật thu phục lòng người');
INSERT INTO SACH VALUES ('S0011', 'Clean Code - Mã sạch', 3, 8, 6, 2019, 460, 210000, 3, 3, DATE '2026-03-20', 'Cẩm nang viết mã nguồn dễ đọc, dễ bảo trì');
INSERT INTO SACH VALUES ('S0012', 'Lược sử thời gian', 3, 9, 1, 2020, 280, 120000, 4, 4, DATE '2026-04-01', 'Từ Vụ Nổ Lớn đến các lỗ đen');
INSERT INTO SACH VALUES ('S0013', 'Sapiens: Lược sử loài người', 6, 10, 3, 2021, 560, 199000, 3, 3, DATE '2026-04-10', 'Lịch sử loài người từ thời đồ đá');
INSERT INTO SACH VALUES ('S0014', 'Hoàng tử bé', 5, 11, 2, 2019, 100, 50000, 4, 4, DATE '2026-04-20', 'Câu chuyện triết lý nhẹ nhàng');
INSERT INTO SACH VALUES ('S0015', 'Cho tôi xin một vé đi tuổi thơ', 1, 1, 1, 2018, 220, 80000, 5, 5, DATE '2026-05-01', 'Hồi ức tuổi thơ trong trẻo');
INSERT INTO SACH VALUES ('S0016', 'Tin học 10', 7, 12, 5, 2022, 180, 25000, 10, 10, DATE '2026-06-01', 'Sách giáo khoa Tin học lớp 10');
INSERT INTO SACH VALUES ('S0017', 'Tin học 11', 7, 12, 5, 2023, 190, 26000, 10, 10, DATE '2026-06-01', 'Sách giáo khoa Tin học lớp 11');
INSERT INTO SACH VALUES ('S0018', 'Tin học 12', 7, 12, 5, 2024, 200, 27000, 10, 10, DATE '2026-06-01', 'Sách giáo khoa Tin học lớp 12');
INSERT INTO SACH VALUES ('S0019', 'Kính vạn hoa - Tập 1', 5, 1, 2, 2021, 250, 45000, 5, 5, DATE '2026-07-01', 'Bộ truyện thiếu nhi nổi tiếng');
INSERT INTO SACH VALUES ('S0020', 'Việt Nam sử lược', 6, 12, 4, 2020, 650, 180000, 2, 2, DATE '2026-07-15', 'Lịch sử Việt Nam từ thời Hồng Bàng');

-- NGUOI_DUNG (8) - mật khẩu lưu dạng băm SHA-256 (STANDARD_HASH), không lưu bản rõ
INSERT INTO NGUOI_DUNG (MA_ND, TEN_DANG_NHAP, MAT_KHAU_HASH, HO_TEN, EMAIL, DIEN_THOAI, DIA_CHI, VAI_TRO)
VALUES (1, 'admin',   RAWTOHEX(STANDARD_HASH('Admin@123', 'SHA256')),  'Quản trị hệ thống', 'admin@thuvien.vn', '0901000001', 'Hà Nội', 'ADMIN');
INSERT INTO NGUOI_DUNG (MA_ND, TEN_DANG_NHAP, MAT_KHAU_HASH, HO_TEN, EMAIL, DIEN_THOAI, DIA_CHI, VAI_TRO)
VALUES (2, 'thuthu1', RAWTOHEX(STANDARD_HASH('ThuThu@123', 'SHA256')), 'Nguyễn Thị Lan', 'lan.nt@thuvien.vn', '0901000002', 'Hà Nội', 'THUTHU');
INSERT INTO NGUOI_DUNG (MA_ND, TEN_DANG_NHAP, MAT_KHAU_HASH, HO_TEN, EMAIL, DIEN_THOAI, DIA_CHI, VAI_TRO)
VALUES (3, 'thuthu2', RAWTOHEX(STANDARD_HASH('ThuThu@123', 'SHA256')), 'Hoàng Văn Nam', 'nam.hv@thuvien.vn', '0901000003', 'Hà Nội', 'THUTHU');
INSERT INTO NGUOI_DUNG (MA_ND, TEN_DANG_NHAP, MAT_KHAU_HASH, HO_TEN, EMAIL, DIEN_THOAI, DIA_CHI, VAI_TRO)
VALUES (4, 'docgia1', RAWTOHEX(STANDARD_HASH('DocGia@123', 'SHA256')), 'Trần Văn An', 'an.tv@gmail.com', '0912000001', 'Cầu Giấy, Hà Nội', 'DOCGIA');
INSERT INTO NGUOI_DUNG (MA_ND, TEN_DANG_NHAP, MAT_KHAU_HASH, HO_TEN, EMAIL, DIEN_THOAI, DIA_CHI, VAI_TRO)
VALUES (5, 'docgia2', RAWTOHEX(STANDARD_HASH('DocGia@123', 'SHA256')), 'Lê Thị Bình', 'binh.lt@gmail.com', '0912000002', 'Đống Đa, Hà Nội', 'DOCGIA');
INSERT INTO NGUOI_DUNG (MA_ND, TEN_DANG_NHAP, MAT_KHAU_HASH, HO_TEN, EMAIL, DIEN_THOAI, DIA_CHI, VAI_TRO)
VALUES (6, 'docgia3', RAWTOHEX(STANDARD_HASH('DocGia@123', 'SHA256')), 'Phạm Minh Châu', 'chau.pm@gmail.com', '0912000003', 'Thanh Xuân, Hà Nội', 'DOCGIA');
INSERT INTO NGUOI_DUNG (MA_ND, TEN_DANG_NHAP, MAT_KHAU_HASH, HO_TEN, EMAIL, DIEN_THOAI, DIA_CHI, VAI_TRO)
VALUES (7, 'docgia4', RAWTOHEX(STANDARD_HASH('DocGia@123', 'SHA256')), 'Vũ Đức Dũng', 'dung.vd@gmail.com', '0912000004', 'Hà Đông, Hà Nội', 'DOCGIA');
INSERT INTO NGUOI_DUNG (MA_ND, TEN_DANG_NHAP, MAT_KHAU_HASH, HO_TEN, EMAIL, DIEN_THOAI, DIA_CHI, VAI_TRO, KICH_HOAT)
VALUES (8, 'docgia5', RAWTOHEX(STANDARD_HASH('DocGia@123', 'SHA256')), 'Đỗ Thu Hà', 'ha.dt@gmail.com', '0912000005', 'Long Biên, Hà Nội', 'DOCGIA', 0);

-- PHIEU_MUON (8) - ngày tính theo SYSDATE để luôn có phiếu đang mượn / quá hạn khi demo
INSERT INTO PHIEU_MUON VALUES (1, 'PM-0001', 4, 2, TRUNC(SYSDATE)-40, TRUNC(SYSDATE)-39, TRUNC(SYSDATE)-25, TRUNC(SYSDATE)-28, 'DATRA', 0, NULL);
INSERT INTO PHIEU_MUON VALUES (2, 'PM-0002', 5, 2, TRUNC(SYSDATE)-35, TRUNC(SYSDATE)-34, TRUNC(SYSDATE)-20, TRUNC(SYSDATE)-16, 'DATRA', 40000, 'Trả trễ 4 ngày');
INSERT INTO PHIEU_MUON VALUES (3, 'PM-0003', 4, 3, TRUNC(SYSDATE)-5,  TRUNC(SYSDATE)-4,  TRUNC(SYSDATE)+10, NULL, 'DANGMUON', 0, NULL);
INSERT INTO PHIEU_MUON VALUES (4, 'PM-0004', 6, 2, TRUNC(SYSDATE)-20, TRUNC(SYSDATE)-19, TRUNC(SYSDATE)-5,  NULL, 'DANGMUON', 0, 'Quá hạn chưa trả');
INSERT INTO PHIEU_MUON VALUES (5, 'PM-0005', 5, NULL, TRUNC(SYSDATE)-1, NULL, NULL, NULL, 'CHODUYET', 0, 'Mượn đọc cuối tuần');
INSERT INTO PHIEU_MUON VALUES (6, 'PM-0006', 6, 3, TRUNC(SYSDATE)-10, NULL, NULL, NULL, 'TUCHOI', 0, 'Đang có phiếu quá hạn');
INSERT INTO PHIEU_MUON VALUES (7, 'PM-0007', 7, 2, TRUNC(SYSDATE)-12, TRUNC(SYSDATE)-11, TRUNC(SYSDATE)+3, NULL, 'DANGMUON', 0, NULL);
INSERT INTO PHIEU_MUON VALUES (8, 'PM-0008', 7, NULL, TRUNC(SYSDATE)-2, NULL, NULL, NULL, 'DAHUY', 0, 'Độc giả tự hủy');

-- CHI_TIET_PHIEU_MUON (14)
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (1, 'S0002', 1);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (1, 'S0007', 1);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (2, 'S0001', 1);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (2, 'S0010', 1);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (3, 'S0008', 1);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (3, 'S0011', 1);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (4, 'S0005', 1);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (4, 'S0013', 2);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (5, 'S0014', 1);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (5, 'S0019', 1);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (6, 'S0006', 1);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (7, 'S0012', 1);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (7, 'S0016', 3);
INSERT INTO CHI_TIET_PHIEU_MUON VALUES (8, 'S0009', 1);

-- Trừ tồn kho cho các phiếu đang mượn (3, 4, 7)
UPDATE SACH s SET SO_LUONG_CON = SO_LUONG - NVL((
    SELECT SUM(c.SO_LUONG) FROM CHI_TIET_PHIEU_MUON c JOIN PHIEU_MUON p ON p.MA_PHIEU = c.MA_PHIEU
    WHERE p.TRANG_THAI = 'DANGMUON' AND c.MA_SACH = s.MA_SACH), 0);

COMMIT;

-- Cho cột IDENTITY tiếp tục đếm sau giá trị lớn nhất đã nhập tay
ALTER TABLE THE_LOAI     MODIFY MA_THE_LOAI GENERATED BY DEFAULT ON NULL AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE TAC_GIA      MODIFY MA_TAC_GIA  GENERATED BY DEFAULT ON NULL AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE NHA_XUAT_BAN MODIFY MA_NXB      GENERATED BY DEFAULT ON NULL AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE NGUOI_DUNG   MODIFY MA_ND       GENERATED BY DEFAULT ON NULL AS IDENTITY (START WITH LIMIT VALUE);
ALTER TABLE PHIEU_MUON   MODIFY MA_PHIEU    GENERATED BY DEFAULT ON NULL AS IDENTITY (START WITH LIMIT VALUE);

-- Đếm số bản ghi mỗi bảng
SELECT 'THE_LOAI' AS BANG, COUNT(*) AS SO_BAN_GHI FROM THE_LOAI UNION ALL
SELECT 'TAC_GIA', COUNT(*) FROM TAC_GIA UNION ALL
SELECT 'NHA_XUAT_BAN', COUNT(*) FROM NHA_XUAT_BAN UNION ALL
SELECT 'SACH', COUNT(*) FROM SACH UNION ALL
SELECT 'NGUOI_DUNG', COUNT(*) FROM NGUOI_DUNG UNION ALL
SELECT 'PHIEU_MUON', COUNT(*) FROM PHIEU_MUON UNION ALL
SELECT 'CHI_TIET_PHIEU_MUON', COUNT(*) FROM CHI_TIET_PHIEU_MUON;
