using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Models.ViewModels;
using QuanLyThuVien.Services;

namespace QuanLyThuVien.Controllers
{
    /// <summary>Lịch sử mượn của độc giả đang đăng nhập.</summary>
    [Authorize(Roles = "DocGia")]
    public class PhieuMuonController : Controller
    {
        private readonly ThuVienDbContext _db;
        private readonly PhieuMuonService _service;

        public PhieuMuonController(ThuVienDbContext db, PhieuMuonService service)
        {
            _db = db;
            _service = service;
        }

        public async Task<IActionResult> Index(TrangThaiPhieu? trangThai, int page = 1)
        {
            int id = User.LayNguoiDungId();
            var q = _db.PhieuMuons.Include(p => p.ChiTietPhieuMuons).ThenInclude(c => c.Sach)
                .Where(p => p.DocGiaId == id);
            if (trangThai.HasValue) q = q.Where(p => p.TrangThai == trangThai);

            ViewBag.TrangThai = trangThai;
            return View(await PagedList<PhieuMuon>.CreateAsync(q.OrderByDescending(p => p.NgayDangKy), page, 5));
        }

        public async Task<IActionResult> ChiTiet(int id)
        {
            var phieu = await _db.PhieuMuons
                .Include(p => p.ThuThu)
                .Include(p => p.ChiTietPhieuMuons).ThenInclude(c => c.Sach).ThenInclude(s => s!.TacGia)
                .FirstOrDefaultAsync(p => p.PhieuMuonId == id && p.DocGiaId == User.LayNguoiDungId());
            // Không cho xem phiếu của người khác: trả 404 thay vì lộ thông tin
            if (phieu == null) return NotFound();
            return View(phieu);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Huy(int id)
        {
            var kq = await _service.HuyAsync(id, User.LayNguoiDungId());
            TempData[kq.ThanhCong ? "ThanhCong" : "Loi"] = kq.ThongBao;
            return RedirectToAction(nameof(ChiTiet), new { id });
        }
    }
}
