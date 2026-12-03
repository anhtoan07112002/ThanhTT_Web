/* =====================================================================
   SCRIPT TẠO CƠ SỞ DỮ LIỆU - HỆ THỐNG QUẢN LÝ THƯ VIỆN
   Bài tập lớn môn Lập trình Web (ASP.NET Core MVC + EF Core + SQL Server)
   - Sinh từ EF Core Migrations (dotnet ef migrations script --idempotent)
   - Gồm: 7 bảng, khóa chính/ngoại, chỉ mục UNIQUE, CHECK constraint
           và dữ liệu mẫu (thể loại, tác giả, NXB, 30 đầu sách, 5 tài khoản).
   - 6 phiếu mượn mẫu (PM-MAU-001..006) do ứng dụng tự tạo ở lần chạy đầu
     (DbInitializer) vì ngày mượn/hạn trả tính theo ngày hiện tại.
   Cách chạy: mở bằng SSMS / Azure Data Studio, hoặc
     sqlcmd -S localhost -U sa -P <mật khẩu> -C -i QuanLyThuVien_schema_data.sql
   ===================================================================== */
IF DB_ID(N'QuanLyThuVien') IS NULL
    CREATE DATABASE [QuanLyThuVien];
GO
USE [QuanLyThuVien];
GO

IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE TABLE [NguoiDung] (
        [NguoiDungId] int NOT NULL IDENTITY,
        [TenDangNhap] nvarchar(50) NOT NULL,
        [MatKhauHash] nvarchar(255) NOT NULL,
        [HoTen] nvarchar(100) NOT NULL,
        [Email] nvarchar(100) NOT NULL,
        [DienThoai] nvarchar(max) NULL,
        [DiaChi] nvarchar(255) NULL,
        [VaiTro] int NOT NULL,
        [KichHoat] bit NOT NULL,
        [NgayTao] datetime2 NOT NULL DEFAULT (GETDATE()),
        [SoLanDangNhapSai] int NOT NULL,
        [KhoaDen] datetime2 NULL,
        CONSTRAINT [PK_NguoiDung] PRIMARY KEY ([NguoiDungId])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE TABLE [NhaXuatBan] (
        [NhaXuatBanId] int NOT NULL IDENTITY,
        [TenNhaXuatBan] nvarchar(150) NOT NULL,
        [DiaChi] nvarchar(255) NULL,
        [DienThoai] nvarchar(max) NULL,
        [Email] nvarchar(100) NULL,
        CONSTRAINT [PK_NhaXuatBan] PRIMARY KEY ([NhaXuatBanId])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE TABLE [TacGia] (
        [TacGiaId] int NOT NULL IDENTITY,
        [TenTacGia] nvarchar(100) NOT NULL,
        [NamSinh] int NULL,
        [QuocTich] nvarchar(50) NULL,
        [TieuSu] nvarchar(1000) NULL,
        CONSTRAINT [PK_TacGia] PRIMARY KEY ([TacGiaId])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE TABLE [TheLoai] (
        [TheLoaiId] int NOT NULL IDENTITY,
        [TenTheLoai] nvarchar(100) NOT NULL,
        [MoTa] nvarchar(500) NULL,
        CONSTRAINT [PK_TheLoai] PRIMARY KEY ([TheLoaiId])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE TABLE [PhieuMuon] (
        [PhieuMuonId] int NOT NULL IDENTITY,
        [MaPhieu] nvarchar(20) NOT NULL,
        [DocGiaId] int NOT NULL,
        [ThuThuId] int NULL,
        [NgayDangKy] datetime2 NOT NULL DEFAULT (GETDATE()),
        [NgayMuon] datetime2 NULL,
        [HanTra] datetime2 NULL,
        [NgayTra] datetime2 NULL,
        [TrangThai] int NOT NULL,
        [TienPhat] decimal(18,0) NOT NULL,
        [GhiChu] nvarchar(500) NULL,
        CONSTRAINT [PK_PhieuMuon] PRIMARY KEY ([PhieuMuonId]),
        CONSTRAINT [CK_PhieuMuon_TienPhat] CHECK ([TienPhat] >= 0),
        CONSTRAINT [FK_PhieuMuon_NguoiDung_DocGiaId] FOREIGN KEY ([DocGiaId]) REFERENCES [NguoiDung] ([NguoiDungId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PhieuMuon_NguoiDung_ThuThuId] FOREIGN KEY ([ThuThuId]) REFERENCES [NguoiDung] ([NguoiDungId])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE TABLE [Sach] (
        [SachId] int NOT NULL IDENTITY,
        [MaSach] nvarchar(5) NOT NULL,
        [TenSach] nvarchar(200) NOT NULL,
        [TheLoaiId] int NOT NULL,
        [TacGiaId] int NOT NULL,
        [NhaXuatBanId] int NOT NULL,
        [NamXuatBan] int NOT NULL,
        [SoTrang] int NOT NULL,
        [GiaBia] decimal(18,0) NOT NULL,
        [SoLuong] int NOT NULL,
        [SoLuongCon] int NOT NULL,
        [AnhBia] nvarchar(255) NULL,
        [MoTa] nvarchar(2000) NULL,
        [NgayNhap] datetime2 NOT NULL,
        CONSTRAINT [PK_Sach] PRIMARY KEY ([SachId]),
        CONSTRAINT [CK_Sach_GiaBia] CHECK ([GiaBia] >= 0),
        CONSTRAINT [CK_Sach_SoLuong] CHECK ([SoLuong] >= 0 AND [SoLuongCon] >= 0 AND [SoLuongCon] <= [SoLuong]),
        CONSTRAINT [FK_Sach_NhaXuatBan_NhaXuatBanId] FOREIGN KEY ([NhaXuatBanId]) REFERENCES [NhaXuatBan] ([NhaXuatBanId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Sach_TacGia_TacGiaId] FOREIGN KEY ([TacGiaId]) REFERENCES [TacGia] ([TacGiaId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Sach_TheLoai_TheLoaiId] FOREIGN KEY ([TheLoaiId]) REFERENCES [TheLoai] ([TheLoaiId]) ON DELETE NO ACTION
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE TABLE [ChiTietPhieuMuon] (
        [PhieuMuonId] int NOT NULL,
        [SachId] int NOT NULL,
        [SoLuong] int NOT NULL,
        CONSTRAINT [PK_ChiTietPhieuMuon] PRIMARY KEY ([PhieuMuonId], [SachId]),
        CONSTRAINT [CK_ChiTietPhieuMuon_SoLuong] CHECK ([SoLuong] BETWEEN 1 AND 3),
        CONSTRAINT [FK_ChiTietPhieuMuon_PhieuMuon_PhieuMuonId] FOREIGN KEY ([PhieuMuonId]) REFERENCES [PhieuMuon] ([PhieuMuonId]) ON DELETE CASCADE,
        CONSTRAINT [FK_ChiTietPhieuMuon_Sach_SachId] FOREIGN KEY ([SachId]) REFERENCES [Sach] ([SachId]) ON DELETE NO ACTION
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'NguoiDungId', N'DiaChi', N'DienThoai', N'Email', N'HoTen', N'KhoaDen', N'KichHoat', N'MatKhauHash', N'NgayTao', N'SoLanDangNhapSai', N'TenDangNhap', N'VaiTro') AND [object_id] = OBJECT_ID(N'[NguoiDung]'))
        SET IDENTITY_INSERT [NguoiDung] ON;
    EXEC(N'INSERT INTO [NguoiDung] ([NguoiDungId], [DiaChi], [DienThoai], [Email], [HoTen], [KhoaDen], [KichHoat], [MatKhauHash], [NgayTao], [SoLanDangNhapSai], [TenDangNhap], [VaiTro])
    VALUES (1, NULL, NULL, N''admin@thuvien.local'', N''Quản trị hệ thống'', NULL, CAST(1 AS bit), N''AQAAAAIAAYagAAAAEO+Z87RkZ/keyEDSCm9rzGNxS10DPWXUnaizlgQ4Xl3AZUtuTMAuMccBXgaCz7AUhw=='', ''2025-09-01T08:00:00.0000000'', 0, N''admin'', 1),
    (2, NULL, N''0912345678'', N''thuthu@thuvien.local'', N''Nguyễn Thị Lan'', NULL, CAST(1 AS bit), N''AQAAAAIAAYagAAAAEJTODzdaR95QYeUdeasHzecavZZ/E66bUDzD6LiwGD3M0XYOFktIj+g4QkUOlwyxZg=='', ''2025-09-01T08:00:00.0000000'', 0, N''thuthu'', 2),
    (3, N''Cầu Giấy, Hà Nội'', N''0987654321'', N''an.tran@thuvien.local'', N''Trần Văn An'', NULL, CAST(1 AS bit), N''AQAAAAIAAYagAAAAEKISZIiUSUYEgMlR7GA+s4/6fXoHRYiKawjIRrd+7x4sD1NzCgHlW1Kh2kJKQE0fSA=='', ''2025-09-01T08:00:00.0000000'', 0, N''docgia1'', 3),
    (4, N''Đống Đa, Hà Nội'', N''0901234567'', N''binh.le@thuvien.local'', N''Lê Thị Bình'', NULL, CAST(1 AS bit), N''AQAAAAIAAYagAAAAEKISZIiUSUYEgMlR7GA+s4/6fXoHRYiKawjIRrd+7x4sD1NzCgHlW1Kh2kJKQE0fSA=='', ''2025-09-01T08:00:00.0000000'', 0, N''docgia2'', 3),
    (5, NULL, NULL, N''chau.pham@thuvien.local'', N''Phạm Minh Châu'', NULL, CAST(1 AS bit), N''AQAAAAIAAYagAAAAEKISZIiUSUYEgMlR7GA+s4/6fXoHRYiKawjIRrd+7x4sD1NzCgHlW1Kh2kJKQE0fSA=='', ''2025-09-01T08:00:00.0000000'', 0, N''docgia3'', 3)');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'NguoiDungId', N'DiaChi', N'DienThoai', N'Email', N'HoTen', N'KhoaDen', N'KichHoat', N'MatKhauHash', N'NgayTao', N'SoLanDangNhapSai', N'TenDangNhap', N'VaiTro') AND [object_id] = OBJECT_ID(N'[NguoiDung]'))
        SET IDENTITY_INSERT [NguoiDung] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'NhaXuatBanId', N'DiaChi', N'DienThoai', N'Email', N'TenNhaXuatBan') AND [object_id] = OBJECT_ID(N'[NhaXuatBan]'))
        SET IDENTITY_INSERT [NhaXuatBan] ON;
    EXEC(N'INSERT INTO [NhaXuatBan] ([NhaXuatBanId], [DiaChi], [DienThoai], [Email], [TenNhaXuatBan])
    VALUES (1, N''Hà Nội'', NULL, NULL, N''NXB Kim Đồng''),
    (2, N''TP. Hồ Chí Minh'', NULL, NULL, N''NXB Trẻ''),
    (3, N''Hà Nội'', NULL, NULL, N''NXB Văn học''),
    (4, N''Hà Nội'', NULL, NULL, N''NXB Giáo dục Việt Nam''),
    (5, N''TP. Hồ Chí Minh'', NULL, NULL, N''NXB Tổng hợp TP.HCM''),
    (6, N''Hà Nội'', NULL, NULL, N''NXB Thế giới'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'NhaXuatBanId', N'DiaChi', N'DienThoai', N'Email', N'TenNhaXuatBan') AND [object_id] = OBJECT_ID(N'[NhaXuatBan]'))
        SET IDENTITY_INSERT [NhaXuatBan] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'TacGiaId', N'NamSinh', N'QuocTich', N'TenTacGia', N'TieuSu') AND [object_id] = OBJECT_ID(N'[TacGia]'))
        SET IDENTITY_INSERT [TacGia] ON;
    EXEC(N'INSERT INTO [TacGia] ([TacGiaId], [NamSinh], [QuocTich], [TenTacGia], [TieuSu])
    VALUES (1, 1920, N''Việt Nam'', N''Tô Hoài'', NULL),
    (2, 1955, N''Việt Nam'', N''Nguyễn Nhật Ánh'', NULL),
    (3, 1915, N''Việt Nam'', N''Nam Cao'', NULL),
    (4, 1912, N''Việt Nam'', N''Vũ Trọng Phụng'', NULL),
    (5, 1766, N''Việt Nam'', N''Nguyễn Du'', NULL),
    (6, 1947, N''Brazil'', N''Paulo Coelho'', NULL),
    (7, 1888, N''Mỹ'', N''Dale Carnegie'', NULL),
    (8, 1965, N''Anh'', N''J.K. Rowling'', NULL),
    (9, 1900, N''Pháp'', N''Antoine de Saint-Exupéry'', NULL),
    (10, 1976, N''Israel'', N''Yuval Noah Harari'', NULL),
    (11, 1952, N''Mỹ'', N''Robert C. Martin'', NULL),
    (12, 1942, N''Anh'', N''Stephen Hawking'', NULL),
    (13, 1883, N''Việt Nam'', N''Trần Trọng Kim'', NULL),
    (14, 1958, N''Nhật Bản'', N''Higashino Keigo'', NULL),
    (15, 1949, N''Nhật Bản'', N''Haruki Murakami'', NULL),
    (16, 1947, N''Mỹ'', N''Robert Kiyosaki'', NULL),
    (17, 1925, N''Việt Nam'', N''Đoàn Giỏi'', NULL),
    (18, 1893, N''Việt Nam'', N''Ngô Tất Tố'', NULL),
    (19, NULL, N''Việt Nam'', N''Nhiều tác giả'', NULL)');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'TacGiaId', N'NamSinh', N'QuocTich', N'TenTacGia', N'TieuSu') AND [object_id] = OBJECT_ID(N'[TacGia]'))
        SET IDENTITY_INSERT [TacGia] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'TheLoaiId', N'MoTa', N'TenTheLoai') AND [object_id] = OBJECT_ID(N'[TheLoai]'))
        SET IDENTITY_INSERT [TheLoai] ON;
    EXEC(N'INSERT INTO [TheLoai] ([TheLoaiId], [MoTa], [TenTheLoai])
    VALUES (1, N''Tiểu thuyết, truyện ngắn, thơ của các tác giả Việt Nam'', N''Văn học Việt Nam''),
    (2, N''Tác phẩm văn học dịch'', N''Văn học nước ngoài''),
    (3, N''Sách dành cho thiếu nhi'', N''Thiếu nhi''),
    (4, N''Khoa học tự nhiên, công nghệ thông tin'', N''Khoa học - Công nghệ''),
    (5, N''Kinh doanh, tài chính, kỹ năng sống'', N''Kinh tế - Kỹ năng''),
    (6, N''Lịch sử, văn hóa, xã hội'', N''Lịch sử - Xã hội''),
    (7, N''Sách giáo khoa, giáo trình'', N''Giáo trình - Tham khảo'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'TheLoaiId', N'MoTa', N'TenTheLoai') AND [object_id] = OBJECT_ID(N'[TheLoai]'))
        SET IDENTITY_INSERT [TheLoai] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'SachId', N'AnhBia', N'GiaBia', N'MaSach', N'MoTa', N'NamXuatBan', N'NgayNhap', N'NhaXuatBanId', N'SoLuong', N'SoLuongCon', N'SoTrang', N'TacGiaId', N'TenSach', N'TheLoaiId') AND [object_id] = OBJECT_ID(N'[Sach]'))
        SET IDENTITY_INSERT [Sach] ON;
    EXEC(N'INSERT INTO [Sach] ([SachId], [AnhBia], [GiaBia], [MaSach], [MoTa], [NamXuatBan], [NgayNhap], [NhaXuatBanId], [SoLuong], [SoLuongCon], [SoTrang], [TacGiaId], [TenSach], [TheLoaiId])
    VALUES (1, NULL, 45000.0, N''S0001'', N''Cuộc phiêu lưu của chú Dế Mèn qua thế giới loài vật.'', 2020, ''2025-09-04T00:00:00.0000000'', 1, 5, 5, 144, 1, N''Dế Mèn phiêu lưu ký'', 3),
    (2, NULL, 110000.0, N''S0002'', N''Câu chuyện tình đơn phương của Ngạn dành cho Hà Lan.'', 2019, ''2025-09-07T00:00:00.0000000'', 2, 4, 4, 300, 2, N''Mắt biếc'', 1),
    (3, NULL, 80000.0, N''S0003'', N''Hồi ức tuổi thơ trong trẻo và hài hước.'', 2018, ''2025-09-10T00:00:00.0000000'', 2, 3, 3, 220, 2, N''Cho tôi xin một vé đi tuổi thơ'', 1),
    (4, NULL, 125000.0, N''S0004'', N''Tuổi thơ ở một làng quê nghèo miền Trung.'', 2018, ''2025-09-13T00:00:00.0000000'', 2, 4, 4, 378, 2, N''Tôi thấy hoa vàng trên cỏ xanh'', 1),
    (5, NULL, 60000.0, N''S0005'', N''Những câu chuyện học trò của nhóm bạn Quý ròm, Tiểu Long, nhỏ Hạnh.'', 2021, ''2025-09-16T00:00:00.0000000'', 1, 3, 3, 250, 2, N''Kính vạn hoa - Tập 1'', 3),
    (6, NULL, 50000.0, N''S0006'', N''Tập truyện ngắn hiện thực phê phán tiêu biểu.'', 2017, ''2025-09-19T00:00:00.0000000'', 3, 3, 3, 180, 3, N''Chí Phèo'', 1),
    (7, NULL, 40000.0, N''S0007'', N''Truyện ngắn về số phận người nông dân trước Cách mạng.'', 2019, ''2025-09-22T00:00:00.0000000'', 3, 2, 2, 120, 3, N''Lão Hạc'', 1),
    (8, NULL, 70000.0, N''S0008'', N''Tiểu thuyết trào phúng về xã hội thành thị thời Pháp thuộc.'', 2016, ''2025-09-25T00:00:00.0000000'', 3, 3, 3, 260, 4, N''Số đỏ'', 1),
    (9, NULL, 90000.0, N''S0009'', N''Kiệt tác thơ lục bát của văn học trung đại Việt Nam.'', 2015, ''2025-09-28T00:00:00.0000000'', 3, 2, 2, 400, 5, N''Truyện Kiều'', 1),
    (10, NULL, 79000.0, N''S0010'', N''Hành trình theo đuổi giấc mơ của chàng chăn cừu Santiago.'', 2020, ''2025-10-01T00:00:00.0000000'', 3, 5, 5, 228, 6, N''Nhà giả kim'', 2),
    (11, NULL, 86000.0, N''S0011'', N''Nghệ thuật giao tiếp và ứng xử.'', 2021, ''2025-10-04T00:00:00.0000000'', 5, 6, 6, 320, 7, N''Đắc nhân tâm'', 5),
    (12, NULL, 150000.0, N''S0012'', N''Tập đầu tiên trong bộ truyện Harry Potter.'', 2022, ''2025-10-07T00:00:00.0000000'', 2, 4, 4, 366, 8, N''Harry Potter và Hòn đá Phù thủy'', 2),
    (13, NULL, 160000.0, N''S0013'', N''Tập thứ hai trong bộ truyện Harry Potter.'', 2022, ''2025-10-10T00:00:00.0000000'', 2, 3, 3, 400, 8, N''Harry Potter và Phòng chứa Bí mật'', 2),
    (14, NULL, 50000.0, N''S0014'', N''Câu chuyện triết lý nhẹ nhàng dành cho mọi lứa tuổi.'', 2019, ''2025-10-13T00:00:00.0000000'', 1, 4, 4, 100, 9, N''Hoàng tử bé'', 3),
    (15, NULL, 250000.0, N''S0015'', N''Lịch sử loài người từ thời đồ đá đến hiện đại.'', 2021, ''2025-10-16T00:00:00.0000000'', 6, 3, 3, 560, 10, N''Sapiens: Lược sử loài người'', 6),
    (16, NULL, 210000.0, N''S0016'', N''Những vấn đề lớn của nhân loại hôm nay.'', 2020, ''2025-10-19T00:00:00.0000000'', 6, 2, 2, 440, 10, N''21 bài học cho thế kỷ 21'', 6),
    (17, NULL, 220000.0, N''S0017'', N''Các nguyên tắc viết mã nguồn dễ đọc, dễ bảo trì.'', 2019, ''2025-10-22T00:00:00.0000000'', 6, 3, 3, 460, 11, N''Clean Code - Mã sạch'', 4),
    (18, NULL, 115000.0, N''S0018'', N''Vũ trụ học từ Big Bang đến hố đen.'', 2020, ''2025-10-25T00:00:00.0000000'', 2, 3, 3, 300, 12, N''Lược sử thời gian'', 4),
    (19, NULL, 180000.0, N''S0019'', N''Bộ sử Việt Nam viết bằng chữ quốc ngữ.'', 2018, ''2025-10-28T00:00:00.0000000'', 3, 2, 2, 620, 13, N''Việt Nam sử lược'', 6),
    (20, NULL, 110000.0, N''S0020'', N''Tiểu thuyết trinh thám nổi tiếng của Nhật Bản.'', 2020, ''2025-10-31T00:00:00.0000000'', 3, 3, 3, 400, 14, N''Phía sau nghi can X'', 2),
    (21, NULL, 160000.0, N''S0021'', N''Tiểu thuyết về tuổi trẻ, tình yêu và mất mát.'', 2021, ''2025-11-03T00:00:00.0000000'', 3, 2, 2, 556, 15, N''Rừng Na Uy'', 2),
    (22, NULL, 175000.0, N''S0022'', N''Tiểu thuyết mang màu sắc siêu thực.'', 2020, ''2025-11-06T00:00:00.0000000'', 3, 2, 2, 600, 15, N''Kafka bên bờ biển'', 2),
    (23, NULL, 190000.0, N''S0023'', N''Tiểu thuyết trinh thám tâm lý.'', 2019, ''2025-11-09T00:00:00.0000000'', 3, 2, 2, 640, 14, N''Bạch dạ hành'', 2),
    (24, NULL, 95000.0, N''S0024'', N''Bài học về tư duy tài chính cá nhân.'', 2021, ''2025-11-12T00:00:00.0000000'', 2, 4, 4, 240, 16, N''Cha giàu cha nghèo'', 5),
    (25, NULL, 85000.0, N''S0025'', N''Cuộc phiêu lưu của bé An ở miền Tây Nam Bộ.'', 2019, ''2025-11-15T00:00:00.0000000'', 1, 3, 3, 300, 17, N''Đất rừng phương Nam'', 3),
    (26, NULL, 55000.0, N''S0026'', N''Tiểu thuyết về người nông dân dưới ách sưu thuế.'', 2018, ''2025-11-18T00:00:00.0000000'', 3, 3, 3, 200, 18, N''Tắt đèn'', 1),
    (27, NULL, 25000.0, N''S0027'', N''Sách giáo khoa Tin học lớp 10.'', 2022, ''2025-11-21T00:00:00.0000000'', 4, 10, 10, 160, 19, N''Tin học 10'', 7),
    (28, NULL, 26000.0, N''S0028'', N''Sách giáo khoa Tin học lớp 11.'', 2023, ''2025-11-24T00:00:00.0000000'', 4, 10, 10, 170, 19, N''Tin học 11'', 7),
    (29, NULL, 27000.0, N''S0029'', N''Sách giáo khoa Tin học lớp 12.'', 2024, ''2025-11-27T00:00:00.0000000'', 4, 10, 10, 170, 19, N''Tin học 12'', 7),
    (30, NULL, 20000.0, N''S0030'', N''Sách giáo khoa Tiếng Việt lớp 5.'', 2024, ''2025-11-30T00:00:00.0000000'', 4, 8, 8, 150, 19, N''Tiếng Việt 5 - Tập 1'', 7)');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'SachId', N'AnhBia', N'GiaBia', N'MaSach', N'MoTa', N'NamXuatBan', N'NgayNhap', N'NhaXuatBanId', N'SoLuong', N'SoLuongCon', N'SoTrang', N'TacGiaId', N'TenSach', N'TheLoaiId') AND [object_id] = OBJECT_ID(N'[Sach]'))
        SET IDENTITY_INSERT [Sach] OFF;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE INDEX [IX_ChiTietPhieuMuon_SachId] ON [ChiTietPhieuMuon] ([SachId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE UNIQUE INDEX [IX_NguoiDung_Email] ON [NguoiDung] ([Email]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE UNIQUE INDEX [IX_NguoiDung_TenDangNhap] ON [NguoiDung] ([TenDangNhap]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE INDEX [IX_PhieuMuon_DocGiaId] ON [PhieuMuon] ([DocGiaId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE UNIQUE INDEX [IX_PhieuMuon_MaPhieu] ON [PhieuMuon] ([MaPhieu]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE INDEX [IX_PhieuMuon_ThuThuId] ON [PhieuMuon] ([ThuThuId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Sach_MaSach] ON [Sach] ([MaSach]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE INDEX [IX_Sach_NhaXuatBanId] ON [Sach] ([NhaXuatBanId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE INDEX [IX_Sach_TacGiaId] ON [Sach] ([TacGiaId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE INDEX [IX_Sach_TheLoaiId] ON [Sach] ([TheLoaiId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    CREATE UNIQUE INDEX [IX_TheLoai_TenTheLoai] ON [TheLoai] ([TenTheLoai]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202212328_KhoiTao'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261202212328_KhoiTao', N'8.0.11');
END;
GO

COMMIT;
GO

