using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Services;

namespace QuanLyThuVien.Models.Data
{
    /// <summary>
    /// Khởi tạo CSDL khi chạy ứng dụng: áp dụng migration (tạo bảng + dữ liệu danh mục)
    /// và sinh thêm một số phiếu mượn mẫu có ngày tháng tính theo hôm nay để demo
    /// (phiếu chờ duyệt, đang mượn, quá hạn, đã trả).
    /// </summary>
    public static class DbInitializer
    {
        public static void Initialize(IServiceProvider serviceProvider)
        {
            using var scope = serviceProvider.CreateScope();
            var context = scope.ServiceProvider.GetRequiredService<ThuVienDbContext>();
            context.Database.Migrate();

            if (context.PhieuMuons.Any()) return; // đã có dữ liệu giao dịch

            var homNay = DateTime.Today;

            // (Mã, Độc giả, Trạng thái, Ngày đăng ký lùi bao nhiêu ngày, Ngày trả lùi bao nhiêu ngày, [(Sách, SL)])
            var mau = new (string ma, int docGia, TrangThaiPhieu tt, int lui, int? traLui, (int sach, int sl)[] ct)[]
            {
                ("PM-MAU-001", 3, TrangThaiPhieu.DaTra, 40, 28, new[] { (2, 1), (10, 1) }),
                ("PM-MAU-002", 4, TrangThaiPhieu.DaTra, 35, 15, new[] { (11, 1) }),          // trả trễ hạn -> có tiền phạt
                ("PM-MAU-003", 3, TrangThaiPhieu.DangMuon, 5, null, new[] { (12, 1), (17, 1) }),
                ("PM-MAU-004", 5, TrangThaiPhieu.DangMuon, 20, null, new[] { (15, 1) }),       // quá hạn
                ("PM-MAU-005", 4, TrangThaiPhieu.ChoDuyet, 1, null, new[] { (4, 1), (14, 1) }),
                ("PM-MAU-006", 5, TrangThaiPhieu.TuChoi, 10, null, new[] { (9, 2) }),
            };

            foreach (var m in mau)
            {
                var phieu = new PhieuMuon
                {
                    MaPhieu = m.ma,
                    DocGiaId = m.docGia,
                    TrangThai = m.tt,
                    NgayDangKy = homNay.AddDays(-m.lui).AddHours(9),
                    ChiTietPhieuMuons = m.ct.Select(c => new ChiTietPhieuMuon { SachId = c.sach, SoLuong = c.sl }).ToList()
                };

                if (m.tt is TrangThaiPhieu.DangMuon or TrangThaiPhieu.DaTra)
                {
                    phieu.ThuThuId = 2;
                    phieu.NgayMuon = homNay.AddDays(-m.lui + 1);
                    phieu.HanTra = phieu.NgayMuon.Value.AddDays(QuyDinh.SoNgayMuon);
                }
                if (m.tt == TrangThaiPhieu.DaTra)
                {
                    phieu.NgayTra = homNay.AddDays(-m.traLui!.Value);
                    phieu.TienPhat = PhieuMuonService.TinhTienPhat(phieu.HanTra!.Value, phieu.NgayTra.Value, m.ct.Sum(c => c.sl));
                }
                if (m.tt == TrangThaiPhieu.TuChoi)
                {
                    phieu.ThuThuId = 2;
                    phieu.GhiChu = "Lý do từ chối: chỉ còn 1 bản lưu trữ tại chỗ";
                }
                if (m.tt == TrangThaiPhieu.DangMuon)
                {
                    foreach (var c in m.ct)
                    {
                        var sach = context.Sachs.Find(c.sach)!;
                        sach.SoLuongCon -= c.sl;
                    }
                }
                context.PhieuMuons.Add(phieu);
            }
            context.SaveChanges();
        }
    }
}
