using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Models.ViewModels;
using QuanLyThuVien.Services;

namespace QuanLyThuVien.Areas.Admin.Controllers
{
    /// <summary>Thủ thư xử lý phiếu mượn: duyệt, từ chối, ghi nhận trả sách.</summary>
    [Area("Admin")]
    [Authorize(Policy = "QuanLy")]
    public class PhieuMuonController : Controller
    {
        private readonly ThuVienDbContext _db;
        private readonly PhieuMuonService _service;

        public PhieuMuonController(ThuVienDbContext db, PhieuMuonService service)
        {
            _db = db;
            _service = service;
        }

        public async Task<IActionResult> Index(TrangThaiPhieu? trangThai, bool quaHan = false, string? tuKhoa = null, int page = 1)
        {
            var q = _db.PhieuMuons.Include(p => p.DocGia).Include(p => p.ChiTietPhieuMuons).AsQueryable();
            if (trangThai.HasValue) q = q.Where(p => p.TrangThai == trangThai);
            if (quaHan) q = q.Where(p => p.TrangThai == TrangThaiPhieu.DangMuon && p.HanTra < DateTime.Today);
            if (!string.IsNullOrWhiteSpace(tuKhoa))
            {
                var tk = tuKhoa.Trim();
                q = q.Where(p => p.MaPhieu.Contains(tk) || p.DocGia!.HoTen.Contains(tk) || p.DocGia.TenDangNhap.Contains(tk));
            }

            // Phiếu chờ duyệt lên đầu, sau đó mới nhất trước
            q = q.OrderBy(p => p.TrangThai == TrangThaiPhieu.ChoDuyet ? 0 : 1).ThenByDescending(p => p.NgayDangKy);

            ViewBag.TrangThai = trangThai;
            ViewBag.QuaHan = quaHan;
            ViewBag.TuKhoa = tuKhoa;
            ViewBag.DemTheoTrangThai = await _db.PhieuMuons.GroupBy(p => p.TrangThai)
                .Select(g => new { g.Key, SoLuong = g.Count() }).ToDictionaryAsync(x => x.Key, x => x.SoLuong);
            ViewBag.SoQuaHan = await _db.PhieuMuons.CountAsync(p => p.TrangThai == TrangThaiPhieu.DangMuon && p.HanTra < DateTime.Today);
            return View(await PagedList<PhieuMuon>.CreateAsync(q, page, 10));
        }

        public async Task<IActionResult> ChiTiet(int id)
        {
            var phieu = await _db.PhieuMuons.Include(p => p.DocGia).Include(p => p.ThuThu)
                .Include(p => p.ChiTietPhieuMuons).ThenInclude(c => c.Sach).ThenInclude(s => s!.TacGia)
                .FirstOrDefaultAsync(p => p.PhieuMuonId == id);
            if (phieu == null) return NotFound();
            if (phieu.TrangThai == TrangThaiPhieu.DangMuon)
                ViewBag.PhatDuKien = PhieuMuonService.TinhTienPhat(phieu.HanTra!.Value, DateTime.Today, phieu.ChiTietPhieuMuons.Sum(c => c.SoLuong));
            return View(phieu);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Duyet(int id) =>
            KetQuaVe(await _service.DuyetAsync(id, User.LayNguoiDungId()), id);

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> TuChoi(int id, string? lyDo) =>
            KetQuaVe(await _service.TuChoiAsync(id, User.LayNguoiDungId(), lyDo), id);

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> TraSach(int id) =>
            KetQuaVe(await _service.TraSachAsync(id, User.LayNguoiDungId()), id);

        private IActionResult KetQuaVe(KetQua kq, int id)
        {
            TempData[kq.ThanhCong ? "ThanhCong" : "Loi"] = kq.ThongBao;
            return RedirectToAction(nameof(ChiTiet), new { id });
        }
    }
}
