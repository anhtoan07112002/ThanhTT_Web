using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

#pragma warning disable CA1814 // Prefer jagged arrays over multidimensional

namespace QuanLyThuVien.Models.Data.Migrations
{
    /// <inheritdoc />
    public partial class KhoiTao : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "NguoiDung",
                columns: table => new
                {
                    NguoiDungId = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    TenDangNhap = table.Column<string>(type: "nvarchar(50)", maxLength: 50, nullable: false),
                    MatKhauHash = table.Column<string>(type: "nvarchar(255)", maxLength: 255, nullable: false),
                    HoTen = table.Column<string>(type: "nvarchar(100)", maxLength: 100, nullable: false),
                    Email = table.Column<string>(type: "nvarchar(100)", maxLength: 100, nullable: false),
                    DienThoai = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    DiaChi = table.Column<string>(type: "nvarchar(255)", maxLength: 255, nullable: true),
                    VaiTro = table.Column<int>(type: "int", nullable: false),
                    KichHoat = table.Column<bool>(type: "bit", nullable: false),
                    NgayTao = table.Column<DateTime>(type: "datetime2", nullable: false, defaultValueSql: "GETDATE()"),
                    SoLanDangNhapSai = table.Column<int>(type: "int", nullable: false),
                    KhoaDen = table.Column<DateTime>(type: "datetime2", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_NguoiDung", x => x.NguoiDungId);
                });

            migrationBuilder.CreateTable(
                name: "NhaXuatBan",
                columns: table => new
                {
                    NhaXuatBanId = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    TenNhaXuatBan = table.Column<string>(type: "nvarchar(150)", maxLength: 150, nullable: false),
                    DiaChi = table.Column<string>(type: "nvarchar(255)", maxLength: 255, nullable: true),
                    DienThoai = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    Email = table.Column<string>(type: "nvarchar(100)", maxLength: 100, nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_NhaXuatBan", x => x.NhaXuatBanId);
                });

            migrationBuilder.CreateTable(
                name: "TacGia",
                columns: table => new
                {
                    TacGiaId = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    TenTacGia = table.Column<string>(type: "nvarchar(100)", maxLength: 100, nullable: false),
                    NamSinh = table.Column<int>(type: "int", nullable: true),
                    QuocTich = table.Column<string>(type: "nvarchar(50)", maxLength: 50, nullable: true),
                    TieuSu = table.Column<string>(type: "nvarchar(1000)", maxLength: 1000, nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_TacGia", x => x.TacGiaId);
                });

            migrationBuilder.CreateTable(
                name: "TheLoai",
                columns: table => new
                {
                    TheLoaiId = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    TenTheLoai = table.Column<string>(type: "nvarchar(100)", maxLength: 100, nullable: false),
                    MoTa = table.Column<string>(type: "nvarchar(500)", maxLength: 500, nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_TheLoai", x => x.TheLoaiId);
                });

            migrationBuilder.CreateTable(
                name: "PhieuMuon",
                columns: table => new
                {
                    PhieuMuonId = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    MaPhieu = table.Column<string>(type: "nvarchar(20)", maxLength: 20, nullable: false),
                    DocGiaId = table.Column<int>(type: "int", nullable: false),
                    ThuThuId = table.Column<int>(type: "int", nullable: true),
                    NgayDangKy = table.Column<DateTime>(type: "datetime2", nullable: false, defaultValueSql: "GETDATE()"),
                    NgayMuon = table.Column<DateTime>(type: "datetime2", nullable: true),
                    HanTra = table.Column<DateTime>(type: "datetime2", nullable: true),
                    NgayTra = table.Column<DateTime>(type: "datetime2", nullable: true),
                    TrangThai = table.Column<int>(type: "int", nullable: false),
                    TienPhat = table.Column<decimal>(type: "decimal(18,0)", nullable: false),
                    GhiChu = table.Column<string>(type: "nvarchar(500)", maxLength: 500, nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_PhieuMuon", x => x.PhieuMuonId);
                    table.CheckConstraint("CK_PhieuMuon_TienPhat", "[TienPhat] >= 0");
                    table.ForeignKey(
                        name: "FK_PhieuMuon_NguoiDung_DocGiaId",
                        column: x => x.DocGiaId,
                        principalTable: "NguoiDung",
                        principalColumn: "NguoiDungId",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_PhieuMuon_NguoiDung_ThuThuId",
                        column: x => x.ThuThuId,
                        principalTable: "NguoiDung",
                        principalColumn: "NguoiDungId");
                });

            migrationBuilder.CreateTable(
                name: "Sach",
                columns: table => new
                {
                    SachId = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    MaSach = table.Column<string>(type: "nvarchar(5)", maxLength: 5, nullable: false),
                    TenSach = table.Column<string>(type: "nvarchar(200)", maxLength: 200, nullable: false),
                    TheLoaiId = table.Column<int>(type: "int", nullable: false),
                    TacGiaId = table.Column<int>(type: "int", nullable: false),
                    NhaXuatBanId = table.Column<int>(type: "int", nullable: false),
                    NamXuatBan = table.Column<int>(type: "int", nullable: false),
                    SoTrang = table.Column<int>(type: "int", nullable: false),
                    GiaBia = table.Column<decimal>(type: "decimal(18,0)", nullable: false),
                    SoLuong = table.Column<int>(type: "int", nullable: false),
                    SoLuongCon = table.Column<int>(type: "int", nullable: false),
                    AnhBia = table.Column<string>(type: "nvarchar(255)", maxLength: 255, nullable: true),
                    MoTa = table.Column<string>(type: "nvarchar(2000)", maxLength: 2000, nullable: true),
                    NgayNhap = table.Column<DateTime>(type: "datetime2", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Sach", x => x.SachId);
                    table.CheckConstraint("CK_Sach_GiaBia", "[GiaBia] >= 0");
                    table.CheckConstraint("CK_Sach_SoLuong", "[SoLuong] >= 0 AND [SoLuongCon] >= 0 AND [SoLuongCon] <= [SoLuong]");
                    table.ForeignKey(
                        name: "FK_Sach_NhaXuatBan_NhaXuatBanId",
                        column: x => x.NhaXuatBanId,
                        principalTable: "NhaXuatBan",
                        principalColumn: "NhaXuatBanId",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_Sach_TacGia_TacGiaId",
                        column: x => x.TacGiaId,
                        principalTable: "TacGia",
                        principalColumn: "TacGiaId",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_Sach_TheLoai_TheLoaiId",
                        column: x => x.TheLoaiId,
                        principalTable: "TheLoai",
                        principalColumn: "TheLoaiId",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ChiTietPhieuMuon",
                columns: table => new
                {
                    PhieuMuonId = table.Column<int>(type: "int", nullable: false),
                    SachId = table.Column<int>(type: "int", nullable: false),
                    SoLuong = table.Column<int>(type: "int", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ChiTietPhieuMuon", x => new { x.PhieuMuonId, x.SachId });
                    table.CheckConstraint("CK_ChiTietPhieuMuon_SoLuong", "[SoLuong] BETWEEN 1 AND 3");
                    table.ForeignKey(
                        name: "FK_ChiTietPhieuMuon_PhieuMuon_PhieuMuonId",
                        column: x => x.PhieuMuonId,
                        principalTable: "PhieuMuon",
                        principalColumn: "PhieuMuonId",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_ChiTietPhieuMuon_Sach_SachId",
                        column: x => x.SachId,
                        principalTable: "Sach",
                        principalColumn: "SachId",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.InsertData(
                table: "NguoiDung",
                columns: new[] { "NguoiDungId", "DiaChi", "DienThoai", "Email", "HoTen", "KhoaDen", "KichHoat", "MatKhauHash", "NgayTao", "SoLanDangNhapSai", "TenDangNhap", "VaiTro" },
                values: new object[,]
                {
                    { 1, null, null, "admin@thuvien.local", "Quản trị hệ thống", null, true, "AQAAAAIAAYagAAAAEO+Z87RkZ/keyEDSCm9rzGNxS10DPWXUnaizlgQ4Xl3AZUtuTMAuMccBXgaCz7AUhw==", new DateTime(2025, 9, 1, 8, 0, 0, 0, DateTimeKind.Unspecified), 0, "admin", 1 },
                    { 2, null, "0912345678", "thuthu@thuvien.local", "Nguyễn Thị Lan", null, true, "AQAAAAIAAYagAAAAEJTODzdaR95QYeUdeasHzecavZZ/E66bUDzD6LiwGD3M0XYOFktIj+g4QkUOlwyxZg==", new DateTime(2025, 9, 1, 8, 0, 0, 0, DateTimeKind.Unspecified), 0, "thuthu", 2 },
                    { 3, "Cầu Giấy, Hà Nội", "0987654321", "an.tran@thuvien.local", "Trần Văn An", null, true, "AQAAAAIAAYagAAAAEKISZIiUSUYEgMlR7GA+s4/6fXoHRYiKawjIRrd+7x4sD1NzCgHlW1Kh2kJKQE0fSA==", new DateTime(2025, 9, 1, 8, 0, 0, 0, DateTimeKind.Unspecified), 0, "docgia1", 3 },
                    { 4, "Đống Đa, Hà Nội", "0901234567", "binh.le@thuvien.local", "Lê Thị Bình", null, true, "AQAAAAIAAYagAAAAEKISZIiUSUYEgMlR7GA+s4/6fXoHRYiKawjIRrd+7x4sD1NzCgHlW1Kh2kJKQE0fSA==", new DateTime(2025, 9, 1, 8, 0, 0, 0, DateTimeKind.Unspecified), 0, "docgia2", 3 },
                    { 5, null, null, "chau.pham@thuvien.local", "Phạm Minh Châu", null, true, "AQAAAAIAAYagAAAAEKISZIiUSUYEgMlR7GA+s4/6fXoHRYiKawjIRrd+7x4sD1NzCgHlW1Kh2kJKQE0fSA==", new DateTime(2025, 9, 1, 8, 0, 0, 0, DateTimeKind.Unspecified), 0, "docgia3", 3 }
                });

            migrationBuilder.InsertData(
                table: "NhaXuatBan",
                columns: new[] { "NhaXuatBanId", "DiaChi", "DienThoai", "Email", "TenNhaXuatBan" },
                values: new object[,]
                {
                    { 1, "Hà Nội", null, null, "NXB Kim Đồng" },
                    { 2, "TP. Hồ Chí Minh", null, null, "NXB Trẻ" },
                    { 3, "Hà Nội", null, null, "NXB Văn học" },
                    { 4, "Hà Nội", null, null, "NXB Giáo dục Việt Nam" },
                    { 5, "TP. Hồ Chí Minh", null, null, "NXB Tổng hợp TP.HCM" },
                    { 6, "Hà Nội", null, null, "NXB Thế giới" }
                });

            migrationBuilder.InsertData(
                table: "TacGia",
                columns: new[] { "TacGiaId", "NamSinh", "QuocTich", "TenTacGia", "TieuSu" },
                values: new object[,]
                {
                    { 1, 1920, "Việt Nam", "Tô Hoài", null },
                    { 2, 1955, "Việt Nam", "Nguyễn Nhật Ánh", null },
                    { 3, 1915, "Việt Nam", "Nam Cao", null },
                    { 4, 1912, "Việt Nam", "Vũ Trọng Phụng", null },
                    { 5, 1766, "Việt Nam", "Nguyễn Du", null },
                    { 6, 1947, "Brazil", "Paulo Coelho", null },
                    { 7, 1888, "Mỹ", "Dale Carnegie", null },
                    { 8, 1965, "Anh", "J.K. Rowling", null },
                    { 9, 1900, "Pháp", "Antoine de Saint-Exupéry", null },
                    { 10, 1976, "Israel", "Yuval Noah Harari", null },
                    { 11, 1952, "Mỹ", "Robert C. Martin", null },
                    { 12, 1942, "Anh", "Stephen Hawking", null },
                    { 13, 1883, "Việt Nam", "Trần Trọng Kim", null },
                    { 14, 1958, "Nhật Bản", "Higashino Keigo", null },
                    { 15, 1949, "Nhật Bản", "Haruki Murakami", null },
                    { 16, 1947, "Mỹ", "Robert Kiyosaki", null },
                    { 17, 1925, "Việt Nam", "Đoàn Giỏi", null },
                    { 18, 1893, "Việt Nam", "Ngô Tất Tố", null },
                    { 19, null, "Việt Nam", "Nhiều tác giả", null }
                });

            migrationBuilder.InsertData(
                table: "TheLoai",
                columns: new[] { "TheLoaiId", "MoTa", "TenTheLoai" },
                values: new object[,]
                {
                    { 1, "Tiểu thuyết, truyện ngắn, thơ của các tác giả Việt Nam", "Văn học Việt Nam" },
                    { 2, "Tác phẩm văn học dịch", "Văn học nước ngoài" },
                    { 3, "Sách dành cho thiếu nhi", "Thiếu nhi" },
                    { 4, "Khoa học tự nhiên, công nghệ thông tin", "Khoa học - Công nghệ" },
                    { 5, "Kinh doanh, tài chính, kỹ năng sống", "Kinh tế - Kỹ năng" },
                    { 6, "Lịch sử, văn hóa, xã hội", "Lịch sử - Xã hội" },
                    { 7, "Sách giáo khoa, giáo trình", "Giáo trình - Tham khảo" }
                });

            migrationBuilder.InsertData(
                table: "Sach",
                columns: new[] { "SachId", "AnhBia", "GiaBia", "MaSach", "MoTa", "NamXuatBan", "NgayNhap", "NhaXuatBanId", "SoLuong", "SoLuongCon", "SoTrang", "TacGiaId", "TenSach", "TheLoaiId" },
                values: new object[,]
                {
                    { 1, null, 45000m, "S0001", "Cuộc phiêu lưu của chú Dế Mèn qua thế giới loài vật.", 2020, new DateTime(2025, 9, 4, 0, 0, 0, 0, DateTimeKind.Unspecified), 1, 5, 5, 144, 1, "Dế Mèn phiêu lưu ký", 3 },
                    { 2, null, 110000m, "S0002", "Câu chuyện tình đơn phương của Ngạn dành cho Hà Lan.", 2019, new DateTime(2025, 9, 7, 0, 0, 0, 0, DateTimeKind.Unspecified), 2, 4, 4, 300, 2, "Mắt biếc", 1 },
                    { 3, null, 80000m, "S0003", "Hồi ức tuổi thơ trong trẻo và hài hước.", 2018, new DateTime(2025, 9, 10, 0, 0, 0, 0, DateTimeKind.Unspecified), 2, 3, 3, 220, 2, "Cho tôi xin một vé đi tuổi thơ", 1 },
                    { 4, null, 125000m, "S0004", "Tuổi thơ ở một làng quê nghèo miền Trung.", 2018, new DateTime(2025, 9, 13, 0, 0, 0, 0, DateTimeKind.Unspecified), 2, 4, 4, 378, 2, "Tôi thấy hoa vàng trên cỏ xanh", 1 },
                    { 5, null, 60000m, "S0005", "Những câu chuyện học trò của nhóm bạn Quý ròm, Tiểu Long, nhỏ Hạnh.", 2021, new DateTime(2025, 9, 16, 0, 0, 0, 0, DateTimeKind.Unspecified), 1, 3, 3, 250, 2, "Kính vạn hoa - Tập 1", 3 },
                    { 6, null, 50000m, "S0006", "Tập truyện ngắn hiện thực phê phán tiêu biểu.", 2017, new DateTime(2025, 9, 19, 0, 0, 0, 0, DateTimeKind.Unspecified), 3, 3, 3, 180, 3, "Chí Phèo", 1 },
                    { 7, null, 40000m, "S0007", "Truyện ngắn về số phận người nông dân trước Cách mạng.", 2019, new DateTime(2025, 9, 22, 0, 0, 0, 0, DateTimeKind.Unspecified), 3, 2, 2, 120, 3, "Lão Hạc", 1 },
                    { 8, null, 70000m, "S0008", "Tiểu thuyết trào phúng về xã hội thành thị thời Pháp thuộc.", 2016, new DateTime(2025, 9, 25, 0, 0, 0, 0, DateTimeKind.Unspecified), 3, 3, 3, 260, 4, "Số đỏ", 1 },
                    { 9, null, 90000m, "S0009", "Kiệt tác thơ lục bát của văn học trung đại Việt Nam.", 2015, new DateTime(2025, 9, 28, 0, 0, 0, 0, DateTimeKind.Unspecified), 3, 2, 2, 400, 5, "Truyện Kiều", 1 },
                    { 10, null, 79000m, "S0010", "Hành trình theo đuổi giấc mơ của chàng chăn cừu Santiago.", 2020, new DateTime(2025, 10, 1, 0, 0, 0, 0, DateTimeKind.Unspecified), 3, 5, 5, 228, 6, "Nhà giả kim", 2 },
                    { 11, null, 86000m, "S0011", "Nghệ thuật giao tiếp và ứng xử.", 2021, new DateTime(2025, 10, 4, 0, 0, 0, 0, DateTimeKind.Unspecified), 5, 6, 6, 320, 7, "Đắc nhân tâm", 5 },
                    { 12, null, 150000m, "S0012", "Tập đầu tiên trong bộ truyện Harry Potter.", 2022, new DateTime(2025, 10, 7, 0, 0, 0, 0, DateTimeKind.Unspecified), 2, 4, 4, 366, 8, "Harry Potter và Hòn đá Phù thủy", 2 },
                    { 13, null, 160000m, "S0013", "Tập thứ hai trong bộ truyện Harry Potter.", 2022, new DateTime(2025, 10, 10, 0, 0, 0, 0, DateTimeKind.Unspecified), 2, 3, 3, 400, 8, "Harry Potter và Phòng chứa Bí mật", 2 },
                    { 14, null, 50000m, "S0014", "Câu chuyện triết lý nhẹ nhàng dành cho mọi lứa tuổi.", 2019, new DateTime(2025, 10, 13, 0, 0, 0, 0, DateTimeKind.Unspecified), 1, 4, 4, 100, 9, "Hoàng tử bé", 3 },
                    { 15, null, 250000m, "S0015", "Lịch sử loài người từ thời đồ đá đến hiện đại.", 2021, new DateTime(2025, 10, 16, 0, 0, 0, 0, DateTimeKind.Unspecified), 6, 3, 3, 560, 10, "Sapiens: Lược sử loài người", 6 },
                    { 16, null, 210000m, "S0016", "Những vấn đề lớn của nhân loại hôm nay.", 2020, new DateTime(2025, 10, 19, 0, 0, 0, 0, DateTimeKind.Unspecified), 6, 2, 2, 440, 10, "21 bài học cho thế kỷ 21", 6 },
                    { 17, null, 220000m, "S0017", "Các nguyên tắc viết mã nguồn dễ đọc, dễ bảo trì.", 2019, new DateTime(2025, 10, 22, 0, 0, 0, 0, DateTimeKind.Unspecified), 6, 3, 3, 460, 11, "Clean Code - Mã sạch", 4 },
                    { 18, null, 115000m, "S0018", "Vũ trụ học từ Big Bang đến hố đen.", 2020, new DateTime(2025, 10, 25, 0, 0, 0, 0, DateTimeKind.Unspecified), 2, 3, 3, 300, 12, "Lược sử thời gian", 4 },
                    { 19, null, 180000m, "S0019", "Bộ sử Việt Nam viết bằng chữ quốc ngữ.", 2018, new DateTime(2025, 10, 28, 0, 0, 0, 0, DateTimeKind.Unspecified), 3, 2, 2, 620, 13, "Việt Nam sử lược", 6 },
                    { 20, null, 110000m, "S0020", "Tiểu thuyết trinh thám nổi tiếng của Nhật Bản.", 2020, new DateTime(2025, 10, 31, 0, 0, 0, 0, DateTimeKind.Unspecified), 3, 3, 3, 400, 14, "Phía sau nghi can X", 2 },
                    { 21, null, 160000m, "S0021", "Tiểu thuyết về tuổi trẻ, tình yêu và mất mát.", 2021, new DateTime(2025, 11, 3, 0, 0, 0, 0, DateTimeKind.Unspecified), 3, 2, 2, 556, 15, "Rừng Na Uy", 2 },
                    { 22, null, 175000m, "S0022", "Tiểu thuyết mang màu sắc siêu thực.", 2020, new DateTime(2025, 11, 6, 0, 0, 0, 0, DateTimeKind.Unspecified), 3, 2, 2, 600, 15, "Kafka bên bờ biển", 2 },
                    { 23, null, 190000m, "S0023", "Tiểu thuyết trinh thám tâm lý.", 2019, new DateTime(2025, 11, 9, 0, 0, 0, 0, DateTimeKind.Unspecified), 3, 2, 2, 640, 14, "Bạch dạ hành", 2 },
                    { 24, null, 95000m, "S0024", "Bài học về tư duy tài chính cá nhân.", 2021, new DateTime(2025, 11, 12, 0, 0, 0, 0, DateTimeKind.Unspecified), 2, 4, 4, 240, 16, "Cha giàu cha nghèo", 5 },
                    { 25, null, 85000m, "S0025", "Cuộc phiêu lưu của bé An ở miền Tây Nam Bộ.", 2019, new DateTime(2025, 11, 15, 0, 0, 0, 0, DateTimeKind.Unspecified), 1, 3, 3, 300, 17, "Đất rừng phương Nam", 3 },
                    { 26, null, 55000m, "S0026", "Tiểu thuyết về người nông dân dưới ách sưu thuế.", 2018, new DateTime(2025, 11, 18, 0, 0, 0, 0, DateTimeKind.Unspecified), 3, 3, 3, 200, 18, "Tắt đèn", 1 },
                    { 27, null, 25000m, "S0027", "Sách giáo khoa Tin học lớp 10.", 2022, new DateTime(2025, 11, 21, 0, 0, 0, 0, DateTimeKind.Unspecified), 4, 10, 10, 160, 19, "Tin học 10", 7 },
                    { 28, null, 26000m, "S0028", "Sách giáo khoa Tin học lớp 11.", 2023, new DateTime(2025, 11, 24, 0, 0, 0, 0, DateTimeKind.Unspecified), 4, 10, 10, 170, 19, "Tin học 11", 7 },
                    { 29, null, 27000m, "S0029", "Sách giáo khoa Tin học lớp 12.", 2024, new DateTime(2025, 11, 27, 0, 0, 0, 0, DateTimeKind.Unspecified), 4, 10, 10, 170, 19, "Tin học 12", 7 },
                    { 30, null, 20000m, "S0030", "Sách giáo khoa Tiếng Việt lớp 5.", 2024, new DateTime(2025, 11, 30, 0, 0, 0, 0, DateTimeKind.Unspecified), 4, 8, 8, 150, 19, "Tiếng Việt 5 - Tập 1", 7 }
                });

            migrationBuilder.CreateIndex(
                name: "IX_ChiTietPhieuMuon_SachId",
                table: "ChiTietPhieuMuon",
                column: "SachId");

            migrationBuilder.CreateIndex(
                name: "IX_NguoiDung_Email",
                table: "NguoiDung",
                column: "Email",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_NguoiDung_TenDangNhap",
                table: "NguoiDung",
                column: "TenDangNhap",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_PhieuMuon_DocGiaId",
                table: "PhieuMuon",
                column: "DocGiaId");

            migrationBuilder.CreateIndex(
                name: "IX_PhieuMuon_MaPhieu",
                table: "PhieuMuon",
                column: "MaPhieu",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_PhieuMuon_ThuThuId",
                table: "PhieuMuon",
                column: "ThuThuId");

            migrationBuilder.CreateIndex(
                name: "IX_Sach_MaSach",
                table: "Sach",
                column: "MaSach",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_Sach_NhaXuatBanId",
                table: "Sach",
                column: "NhaXuatBanId");

            migrationBuilder.CreateIndex(
                name: "IX_Sach_TacGiaId",
                table: "Sach",
                column: "TacGiaId");

            migrationBuilder.CreateIndex(
                name: "IX_Sach_TheLoaiId",
                table: "Sach",
                column: "TheLoaiId");

            migrationBuilder.CreateIndex(
                name: "IX_TheLoai_TenTheLoai",
                table: "TheLoai",
                column: "TenTheLoai",
                unique: true);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "ChiTietPhieuMuon");

            migrationBuilder.DropTable(
                name: "PhieuMuon");

            migrationBuilder.DropTable(
                name: "Sach");

            migrationBuilder.DropTable(
                name: "NguoiDung");

            migrationBuilder.DropTable(
                name: "NhaXuatBan");

            migrationBuilder.DropTable(
                name: "TacGia");

            migrationBuilder.DropTable(
                name: "TheLoai");
        }
    }
}
