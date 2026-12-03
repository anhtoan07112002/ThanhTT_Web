using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Entities;

namespace QuanLyThuVien.Models.Data
{
    /// <summary>
    /// Dữ liệu mẫu cố định (danh mục, sách, tài khoản). Được EF Core đưa vào migration nên
    /// cũng có mặt trong script SQL build CSDL (Database/QuanLyThuVien.sql).
    /// Mật khẩu mẫu: admin / Admin@123, thuthu / ThuThu@123, docgia1..3 / DocGia@123.
    /// </summary>
    public static class SeedData
    {
        private const string HashAdmin = "AQAAAAIAAYagAAAAEO+Z87RkZ/keyEDSCm9rzGNxS10DPWXUnaizlgQ4Xl3AZUtuTMAuMccBXgaCz7AUhw==";
        private const string HashThuThu = "AQAAAAIAAYagAAAAEJTODzdaR95QYeUdeasHzecavZZ/E66bUDzD6LiwGD3M0XYOFktIj+g4QkUOlwyxZg==";
        private const string HashDocGia = "AQAAAAIAAYagAAAAEKISZIiUSUYEgMlR7GA+s4/6fXoHRYiKawjIRrd+7x4sD1NzCgHlW1Kh2kJKQE0fSA==";

        public static void Seed(ModelBuilder mb)
        {
            mb.Entity<TheLoai>().HasData(
                new TheLoai { TheLoaiId = 1, TenTheLoai = "Văn học Việt Nam", MoTa = "Tiểu thuyết, truyện ngắn, thơ của các tác giả Việt Nam" },
                new TheLoai { TheLoaiId = 2, TenTheLoai = "Văn học nước ngoài", MoTa = "Tác phẩm văn học dịch" },
                new TheLoai { TheLoaiId = 3, TenTheLoai = "Thiếu nhi", MoTa = "Sách dành cho thiếu nhi" },
                new TheLoai { TheLoaiId = 4, TenTheLoai = "Khoa học - Công nghệ", MoTa = "Khoa học tự nhiên, công nghệ thông tin" },
                new TheLoai { TheLoaiId = 5, TenTheLoai = "Kinh tế - Kỹ năng", MoTa = "Kinh doanh, tài chính, kỹ năng sống" },
                new TheLoai { TheLoaiId = 6, TenTheLoai = "Lịch sử - Xã hội", MoTa = "Lịch sử, văn hóa, xã hội" },
                new TheLoai { TheLoaiId = 7, TenTheLoai = "Giáo trình - Tham khảo", MoTa = "Sách giáo khoa, giáo trình" }
            );

            mb.Entity<TacGia>().HasData(
                new TacGia { TacGiaId = 1, TenTacGia = "Tô Hoài", NamSinh = 1920, QuocTich = "Việt Nam" },
                new TacGia { TacGiaId = 2, TenTacGia = "Nguyễn Nhật Ánh", NamSinh = 1955, QuocTich = "Việt Nam" },
                new TacGia { TacGiaId = 3, TenTacGia = "Nam Cao", NamSinh = 1915, QuocTich = "Việt Nam" },
                new TacGia { TacGiaId = 4, TenTacGia = "Vũ Trọng Phụng", NamSinh = 1912, QuocTich = "Việt Nam" },
                new TacGia { TacGiaId = 5, TenTacGia = "Nguyễn Du", NamSinh = 1766, QuocTich = "Việt Nam" },
                new TacGia { TacGiaId = 6, TenTacGia = "Paulo Coelho", NamSinh = 1947, QuocTich = "Brazil" },
                new TacGia { TacGiaId = 7, TenTacGia = "Dale Carnegie", NamSinh = 1888, QuocTich = "Mỹ" },
                new TacGia { TacGiaId = 8, TenTacGia = "J.K. Rowling", NamSinh = 1965, QuocTich = "Anh" },
                new TacGia { TacGiaId = 9, TenTacGia = "Antoine de Saint-Exupéry", NamSinh = 1900, QuocTich = "Pháp" },
                new TacGia { TacGiaId = 10, TenTacGia = "Yuval Noah Harari", NamSinh = 1976, QuocTich = "Israel" },
                new TacGia { TacGiaId = 11, TenTacGia = "Robert C. Martin", NamSinh = 1952, QuocTich = "Mỹ" },
                new TacGia { TacGiaId = 12, TenTacGia = "Stephen Hawking", NamSinh = 1942, QuocTich = "Anh" },
                new TacGia { TacGiaId = 13, TenTacGia = "Trần Trọng Kim", NamSinh = 1883, QuocTich = "Việt Nam" },
                new TacGia { TacGiaId = 14, TenTacGia = "Higashino Keigo", NamSinh = 1958, QuocTich = "Nhật Bản" },
                new TacGia { TacGiaId = 15, TenTacGia = "Haruki Murakami", NamSinh = 1949, QuocTich = "Nhật Bản" },
                new TacGia { TacGiaId = 16, TenTacGia = "Robert Kiyosaki", NamSinh = 1947, QuocTich = "Mỹ" },
                new TacGia { TacGiaId = 17, TenTacGia = "Đoàn Giỏi", NamSinh = 1925, QuocTich = "Việt Nam" },
                new TacGia { TacGiaId = 18, TenTacGia = "Ngô Tất Tố", NamSinh = 1893, QuocTich = "Việt Nam" },
                new TacGia { TacGiaId = 19, TenTacGia = "Nhiều tác giả", QuocTich = "Việt Nam" }
            );

            mb.Entity<NhaXuatBan>().HasData(
                new NhaXuatBan { NhaXuatBanId = 1, TenNhaXuatBan = "NXB Kim Đồng", DiaChi = "Hà Nội" },
                new NhaXuatBan { NhaXuatBanId = 2, TenNhaXuatBan = "NXB Trẻ", DiaChi = "TP. Hồ Chí Minh" },
                new NhaXuatBan { NhaXuatBanId = 3, TenNhaXuatBan = "NXB Văn học", DiaChi = "Hà Nội" },
                new NhaXuatBan { NhaXuatBanId = 4, TenNhaXuatBan = "NXB Giáo dục Việt Nam", DiaChi = "Hà Nội" },
                new NhaXuatBan { NhaXuatBanId = 5, TenNhaXuatBan = "NXB Tổng hợp TP.HCM", DiaChi = "TP. Hồ Chí Minh" },
                new NhaXuatBan { NhaXuatBanId = 6, TenNhaXuatBan = "NXB Thế giới", DiaChi = "Hà Nội" }
            );

            // (Id, Mã, Tên, Thể loại, Tác giả, NXB, Năm XB, Số trang, Giá, Số lượng, Mô tả)
            var sachs = new (int id, string ten, int tl, int tg, int nxb, int nam, int trang, decimal gia, int sl, string moTa)[]
            {
                (1, "Dế Mèn phiêu lưu ký", 3, 1, 1, 2020, 144, 45000, 5, "Cuộc phiêu lưu của chú Dế Mèn qua thế giới loài vật."),
                (2, "Mắt biếc", 1, 2, 2, 2019, 300, 110000, 4, "Câu chuyện tình đơn phương của Ngạn dành cho Hà Lan."),
                (3, "Cho tôi xin một vé đi tuổi thơ", 1, 2, 2, 2018, 220, 80000, 3, "Hồi ức tuổi thơ trong trẻo và hài hước."),
                (4, "Tôi thấy hoa vàng trên cỏ xanh", 1, 2, 2, 2018, 378, 125000, 4, "Tuổi thơ ở một làng quê nghèo miền Trung."),
                (5, "Kính vạn hoa - Tập 1", 3, 2, 1, 2021, 250, 60000, 3, "Những câu chuyện học trò của nhóm bạn Quý ròm, Tiểu Long, nhỏ Hạnh."),
                (6, "Chí Phèo", 1, 3, 3, 2017, 180, 50000, 3, "Tập truyện ngắn hiện thực phê phán tiêu biểu."),
                (7, "Lão Hạc", 1, 3, 3, 2019, 120, 40000, 2, "Truyện ngắn về số phận người nông dân trước Cách mạng."),
                (8, "Số đỏ", 1, 4, 3, 2016, 260, 70000, 3, "Tiểu thuyết trào phúng về xã hội thành thị thời Pháp thuộc."),
                (9, "Truyện Kiều", 1, 5, 3, 2015, 400, 90000, 2, "Kiệt tác thơ lục bát của văn học trung đại Việt Nam."),
                (10, "Nhà giả kim", 2, 6, 3, 2020, 228, 79000, 5, "Hành trình theo đuổi giấc mơ của chàng chăn cừu Santiago."),
                (11, "Đắc nhân tâm", 5, 7, 5, 2021, 320, 86000, 6, "Nghệ thuật giao tiếp và ứng xử."),
                (12, "Harry Potter và Hòn đá Phù thủy", 2, 8, 2, 2022, 366, 150000, 4, "Tập đầu tiên trong bộ truyện Harry Potter."),
                (13, "Harry Potter và Phòng chứa Bí mật", 2, 8, 2, 2022, 400, 160000, 3, "Tập thứ hai trong bộ truyện Harry Potter."),
                (14, "Hoàng tử bé", 3, 9, 1, 2019, 100, 50000, 4, "Câu chuyện triết lý nhẹ nhàng dành cho mọi lứa tuổi."),
                (15, "Sapiens: Lược sử loài người", 6, 10, 6, 2021, 560, 250000, 3, "Lịch sử loài người từ thời đồ đá đến hiện đại."),
                (16, "21 bài học cho thế kỷ 21", 6, 10, 6, 2020, 440, 210000, 2, "Những vấn đề lớn của nhân loại hôm nay."),
                (17, "Clean Code - Mã sạch", 4, 11, 6, 2019, 460, 220000, 3, "Các nguyên tắc viết mã nguồn dễ đọc, dễ bảo trì."),
                (18, "Lược sử thời gian", 4, 12, 2, 2020, 300, 115000, 3, "Vũ trụ học từ Big Bang đến hố đen."),
                (19, "Việt Nam sử lược", 6, 13, 3, 2018, 620, 180000, 2, "Bộ sử Việt Nam viết bằng chữ quốc ngữ."),
                (20, "Phía sau nghi can X", 2, 14, 3, 2020, 400, 110000, 3, "Tiểu thuyết trinh thám nổi tiếng của Nhật Bản."),
                (21, "Rừng Na Uy", 2, 15, 3, 2021, 556, 160000, 2, "Tiểu thuyết về tuổi trẻ, tình yêu và mất mát."),
                (22, "Kafka bên bờ biển", 2, 15, 3, 2020, 600, 175000, 2, "Tiểu thuyết mang màu sắc siêu thực."),
                (23, "Bạch dạ hành", 2, 14, 3, 2019, 640, 190000, 2, "Tiểu thuyết trinh thám tâm lý."),
                (24, "Cha giàu cha nghèo", 5, 16, 2, 2021, 240, 95000, 4, "Bài học về tư duy tài chính cá nhân."),
                (25, "Đất rừng phương Nam", 3, 17, 1, 2019, 300, 85000, 3, "Cuộc phiêu lưu của bé An ở miền Tây Nam Bộ."),
                (26, "Tắt đèn", 1, 18, 3, 2018, 200, 55000, 3, "Tiểu thuyết về người nông dân dưới ách sưu thuế."),
                (27, "Tin học 10", 7, 19, 4, 2022, 160, 25000, 10, "Sách giáo khoa Tin học lớp 10."),
                (28, "Tin học 11", 7, 19, 4, 2023, 170, 26000, 10, "Sách giáo khoa Tin học lớp 11."),
                (29, "Tin học 12", 7, 19, 4, 2024, 170, 27000, 10, "Sách giáo khoa Tin học lớp 12."),
                (30, "Tiếng Việt 5 - Tập 1", 7, 19, 4, 2024, 150, 20000, 8, "Sách giáo khoa Tiếng Việt lớp 5."),
            };

            var ngayGoc = new DateTime(2025, 9, 1);
            mb.Entity<Sach>().HasData(sachs.Select(s => new Sach
            {
                SachId = s.id,
                MaSach = $"S{s.id:0000}",
                TenSach = s.ten,
                TheLoaiId = s.tl,
                TacGiaId = s.tg,
                NhaXuatBanId = s.nxb,
                NamXuatBan = s.nam,
                SoTrang = s.trang,
                GiaBia = s.gia,
                SoLuong = s.sl,
                SoLuongCon = s.sl,
                MoTa = s.moTa,
                NgayNhap = ngayGoc.AddDays(s.id * 3)
            }));

            var ngayTao = new DateTime(2025, 9, 1, 8, 0, 0);
            mb.Entity<NguoiDung>().HasData(
                new NguoiDung { NguoiDungId = 1, TenDangNhap = "admin", MatKhauHash = HashAdmin, HoTen = "Quản trị hệ thống", Email = "admin@thuvien.local", VaiTro = VaiTro.Admin, NgayTao = ngayTao },
                new NguoiDung { NguoiDungId = 2, TenDangNhap = "thuthu", MatKhauHash = HashThuThu, HoTen = "Nguyễn Thị Lan", Email = "thuthu@thuvien.local", DienThoai = "0912345678", VaiTro = VaiTro.ThuThu, NgayTao = ngayTao },
                new NguoiDung { NguoiDungId = 3, TenDangNhap = "docgia1", MatKhauHash = HashDocGia, HoTen = "Trần Văn An", Email = "an.tran@thuvien.local", DienThoai = "0987654321", DiaChi = "Cầu Giấy, Hà Nội", VaiTro = VaiTro.DocGia, NgayTao = ngayTao },
                new NguoiDung { NguoiDungId = 4, TenDangNhap = "docgia2", MatKhauHash = HashDocGia, HoTen = "Lê Thị Bình", Email = "binh.le@thuvien.local", DienThoai = "0901234567", DiaChi = "Đống Đa, Hà Nội", VaiTro = VaiTro.DocGia, NgayTao = ngayTao },
                new NguoiDung { NguoiDungId = 5, TenDangNhap = "docgia3", MatKhauHash = HashDocGia, HoTen = "Phạm Minh Châu", Email = "chau.pham@thuvien.local", VaiTro = VaiTro.DocGia, NgayTao = ngayTao }
            );
        }
    }
}
