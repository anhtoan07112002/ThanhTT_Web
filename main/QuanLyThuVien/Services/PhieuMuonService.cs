using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;

namespace QuanLyThuVien.Services
{
    /// <summary>Các quy định nghiệp vụ của thư viện.</summary>
    public static class QuyDinh
    {
        /// <summary>Tổng số cuốn một độc giả được giữ cùng lúc (đang mượn + chờ duyệt).</summary>
        public const int SoSachToiDa = 5;
        /// <summary>Số bản tối đa của một đầu sách trong một phiếu.</summary>
        public const int SoBanToiDaMoiDauSach = 3;
        /// <summary>Số ngày được mượn kể từ ngày duyệt.</summary>
        public const int SoNgayMuon = 14;
        /// <summary>Tiền phạt cho mỗi cuốn, mỗi ngày trả trễ.</summary>
        public const decimal PhatMoiNgayMoiCuon = 5000;
    }

    /// <summary>Kết quả thao tác nghiệp vụ: thành công hoặc thông báo lỗi.</summary>
    public record KetQua(bool ThanhCong, string ThongBao, PhieuMuon? Phieu = null)
    {
        public static KetQua Loi(string thongBao) => new(false, thongBao);
        public static KetQua Ok(string thongBao, PhieuMuon? phieu = null) => new(true, thongBao, phieu);
    }

    /// <summary>
    /// Xử lý vòng đời phiếu mượn: đăng ký -> duyệt / từ chối / hủy -> trả sách.
    /// Dùng chung cho Controller MVC và Web API để đảm bảo cùng một quy tắc nghiệp vụ.
    /// </summary>
    public class PhieuMuonService
    {
        private readonly ThuVienDbContext _db;

        public PhieuMuonService(ThuVienDbContext db) => _db = db;

        /// <summary>Độc giả đăng ký mượn danh sách sách (SachId, số lượng).</summary>
        public async Task<KetQua> DangKyMuonAsync(int docGiaId, IReadOnlyCollection<(int SachId, int SoLuong)> dsSach, string? ghiChu = null)
        {
            if (dsSach.Count == 0) return KetQua.Loi("Giỏ mượn đang trống.");
            if (dsSach.Any(x => x.SoLuong < 1 || x.SoLuong > QuyDinh.SoBanToiDaMoiDauSach))
                return KetQua.Loi($"Mỗi đầu sách được mượn từ 1 đến {QuyDinh.SoBanToiDaMoiDauSach} bản.");

            var docGia = await _db.NguoiDungs.FindAsync(docGiaId);
            if (docGia == null || !docGia.KichHoat || docGia.VaiTro != VaiTro.DocGia)
                return KetQua.Loi("Tài khoản không hợp lệ để mượn sách.");

            var homNay = DateTime.Today;
            bool coPhieuQuaHan = await _db.PhieuMuons.AnyAsync(p => p.DocGiaId == docGiaId
                && p.TrangThai == TrangThaiPhieu.DangMuon && p.HanTra < homNay);
            if (coPhieuQuaHan)
                return KetQua.Loi("Bạn đang có phiếu mượn quá hạn. Vui lòng trả sách trước khi mượn thêm.");

            int dangGiu = await _db.ChiTietPhieuMuons
                .Where(c => c.PhieuMuon!.DocGiaId == docGiaId
                    && (c.PhieuMuon.TrangThai == TrangThaiPhieu.DangMuon || c.PhieuMuon.TrangThai == TrangThaiPhieu.ChoDuyet))
                .SumAsync(c => (int?)c.SoLuong) ?? 0;
            int tongMoi = dsSach.Sum(x => x.SoLuong);
            if (dangGiu + tongMoi > QuyDinh.SoSachToiDa)
                return KetQua.Loi($"Mỗi độc giả chỉ được giữ tối đa {QuyDinh.SoSachToiDa} cuốn (bạn đang có {dangGiu} cuốn đang mượn/chờ duyệt).");

            var ids = dsSach.Select(x => x.SachId).ToList();
            var sachs = await _db.Sachs.Where(s => ids.Contains(s.SachId)).ToDictionaryAsync(s => s.SachId);
            foreach (var (sachId, soLuong) in dsSach)
            {
                if (!sachs.TryGetValue(sachId, out var sach)) return KetQua.Loi("Có sách không tồn tại trong hệ thống.");
                if (sach.SoLuongCon < soLuong) return KetQua.Loi($"Sách \"{sach.TenSach}\" chỉ còn {sach.SoLuongCon} bản.");
            }

            var phieu = new PhieuMuon
            {
                MaPhieu = await SinhMaPhieuAsync(),
                DocGiaId = docGiaId,
                NgayDangKy = DateTime.Now,
                TrangThai = TrangThaiPhieu.ChoDuyet,
                GhiChu = ghiChu,
                ChiTietPhieuMuons = dsSach.Select(x => new ChiTietPhieuMuon { SachId = x.SachId, SoLuong = x.SoLuong }).ToList()
            };
            _db.PhieuMuons.Add(phieu);
            await _db.SaveChangesAsync();
            return KetQua.Ok($"Đã gửi phiếu đăng ký mượn {phieu.MaPhieu}. Vui lòng chờ thủ thư duyệt.", phieu);
        }

        /// <summary>Thủ thư duyệt phiếu: trừ tồn kho, đặt ngày mượn và hạn trả.</summary>
        public async Task<KetQua> DuyetAsync(int phieuId, int thuThuId)
        {
            var phieu = await LayPhieuAsync(phieuId);
            if (phieu == null) return KetQua.Loi("Không tìm thấy phiếu mượn.");
            if (phieu.TrangThai != TrangThaiPhieu.ChoDuyet) return KetQua.Loi("Chỉ duyệt được phiếu đang chờ duyệt.");

            foreach (var ct in phieu.ChiTietPhieuMuons)
            {
                if (ct.Sach!.SoLuongCon < ct.SoLuong)
                    return KetQua.Loi($"Sách \"{ct.Sach.TenSach}\" không đủ số lượng (còn {ct.Sach.SoLuongCon}).");
            }
            foreach (var ct in phieu.ChiTietPhieuMuons) ct.Sach!.SoLuongCon -= ct.SoLuong;

            phieu.TrangThai = TrangThaiPhieu.DangMuon;
            phieu.ThuThuId = thuThuId;
            phieu.NgayMuon = DateTime.Today;
            phieu.HanTra = DateTime.Today.AddDays(QuyDinh.SoNgayMuon);
            await _db.SaveChangesAsync();
            return KetQua.Ok($"Đã duyệt phiếu {phieu.MaPhieu}. Hạn trả: {phieu.HanTra:dd/MM/yyyy}.", phieu);
        }

        /// <summary>Thủ thư từ chối phiếu đang chờ duyệt.</summary>
        public async Task<KetQua> TuChoiAsync(int phieuId, int thuThuId, string? lyDo)
        {
            var phieu = await _db.PhieuMuons.FindAsync(phieuId);
            if (phieu == null) return KetQua.Loi("Không tìm thấy phiếu mượn.");
            if (phieu.TrangThai != TrangThaiPhieu.ChoDuyet) return KetQua.Loi("Chỉ từ chối được phiếu đang chờ duyệt.");
            phieu.TrangThai = TrangThaiPhieu.TuChoi;
            phieu.ThuThuId = thuThuId;
            phieu.GhiChu = string.IsNullOrWhiteSpace(lyDo) ? phieu.GhiChu : "Lý do từ chối: " + lyDo.Trim();
            await _db.SaveChangesAsync();
            return KetQua.Ok($"Đã từ chối phiếu {phieu.MaPhieu}.", phieu);
        }

        /// <summary>Độc giả tự hủy phiếu của mình khi phiếu còn chờ duyệt.</summary>
        public async Task<KetQua> HuyAsync(int phieuId, int docGiaId)
        {
            var phieu = await _db.PhieuMuons.FindAsync(phieuId);
            if (phieu == null || phieu.DocGiaId != docGiaId) return KetQua.Loi("Không tìm thấy phiếu mượn.");
            if (phieu.TrangThai != TrangThaiPhieu.ChoDuyet) return KetQua.Loi("Chỉ hủy được phiếu đang chờ duyệt.");
            phieu.TrangThai = TrangThaiPhieu.DaHuy;
            await _db.SaveChangesAsync();
            return KetQua.Ok($"Đã hủy phiếu {phieu.MaPhieu}.", phieu);
        }

        /// <summary>Ghi nhận trả sách: cộng lại tồn kho, tính tiền phạt nếu trễ hạn.</summary>
        public async Task<KetQua> TraSachAsync(int phieuId, int thuThuId, DateTime? ngayTra = null)
        {
            var phieu = await LayPhieuAsync(phieuId);
            if (phieu == null) return KetQua.Loi("Không tìm thấy phiếu mượn.");
            if (phieu.TrangThai != TrangThaiPhieu.DangMuon) return KetQua.Loi("Chỉ ghi nhận trả cho phiếu đang mượn.");

            var ngay = (ngayTra ?? DateTime.Today).Date;
            if (ngay < phieu.NgayMuon!.Value.Date) return KetQua.Loi("Ngày trả không được trước ngày mượn.");

            foreach (var ct in phieu.ChiTietPhieuMuons) ct.Sach!.SoLuongCon += ct.SoLuong;

            phieu.TienPhat = TinhTienPhat(phieu.HanTra!.Value, ngay, phieu.ChiTietPhieuMuons.Sum(c => c.SoLuong));
            phieu.NgayTra = ngay;
            phieu.TrangThai = TrangThaiPhieu.DaTra;
            phieu.ThuThuId ??= thuThuId;
            await _db.SaveChangesAsync();

            var tb = $"Đã ghi nhận trả phiếu {phieu.MaPhieu}.";
            if (phieu.TienPhat > 0) tb += $" Tiền phạt trễ hạn: {phieu.TienPhat:N0} đ.";
            return KetQua.Ok(tb, phieu);
        }

        /// <summary>Phạt = số ngày trễ x số cuốn x mức phạt/ngày/cuốn.</summary>
        public static decimal TinhTienPhat(DateTime hanTra, DateTime ngayTra, int soCuon)
        {
            int soNgayTre = (ngayTra.Date - hanTra.Date).Days;
            return soNgayTre > 0 ? soNgayTre * soCuon * QuyDinh.PhatMoiNgayMoiCuon : 0;
        }

        private Task<PhieuMuon?> LayPhieuAsync(int phieuId) =>
            _db.PhieuMuons.Include(p => p.ChiTietPhieuMuons).ThenInclude(c => c.Sach)
               .FirstOrDefaultAsync(p => p.PhieuMuonId == phieuId);

        /// <summary>Mã phiếu dạng PMyyMMdd-xxx, tăng dần trong ngày.</summary>
        private async Task<string> SinhMaPhieuAsync()
        {
            var tienTo = "PM" + DateTime.Now.ToString("yyMMdd") + "-";
            var maCuoi = await _db.PhieuMuons.Where(p => p.MaPhieu.StartsWith(tienTo))
                .OrderByDescending(p => p.MaPhieu).Select(p => p.MaPhieu).FirstOrDefaultAsync();
            int so = maCuoi != null && int.TryParse(maCuoi[tienTo.Length..], out var n) ? n + 1 : 1;
            return tienTo + so.ToString("000");
        }
    }
}
