using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Models.ViewModels;

namespace QuanLyThuVien.Areas.Admin.Controllers
{
    /// <summary>Trang tổng quan: số liệu thống kê nhanh cho thủ thư / quản trị viên.</summary>
    [Area("Admin")]
    [Authorize(Policy = "QuanLy")]
    public class DashboardController : Controller
    {
        private readonly ThuVienDbContext _db;
        public DashboardController(ThuVienDbContext db) => _db = db;

        public async Task<IActionResult> Index()
        {
            var homNay = DateTime.Today;
            var vm = new DashboardVM
            {
                TongDauSach = await _db.Sachs.CountAsync(),
                TongBanSach = await _db.Sachs.SumAsync(s => s.SoLuong),
                SoDocGia = await _db.NguoiDungs.CountAsync(n => n.VaiTro == VaiTro.DocGia),
                PhieuChoDuyet = await _db.PhieuMuons.CountAsync(p => p.TrangThai == TrangThaiPhieu.ChoDuyet),
                PhieuDangMuon = await _db.PhieuMuons.CountAsync(p => p.TrangThai == TrangThaiPhieu.DangMuon),
                PhieuQuaHan = await _db.PhieuMuons.CountAsync(p => p.TrangThai == TrangThaiPhieu.DangMuon && p.HanTra < homNay),
                TongTienPhat = await _db.PhieuMuons.SumAsync(p => p.TienPhat),
                PhieuMoiNhat = await _db.PhieuMuons.Include(p => p.DocGia)
                    .OrderByDescending(p => p.NgayDangKy).Take(6).ToListAsync()
            };

            vm.TopSach = (await _db.ChiTietPhieuMuons
                    .Where(c => c.PhieuMuon!.TrangThai == TrangThaiPhieu.DangMuon || c.PhieuMuon.TrangThai == TrangThaiPhieu.DaTra)
                    .GroupBy(c => c.Sach!.TenSach)
                    .Select(g => new { Ten = g.Key, SoLuot = g.Sum(c => c.SoLuong) })
                    .OrderByDescending(x => x.SoLuot).Take(5).ToListAsync())
                .Select(x => (x.Ten, x.SoLuot)).ToList();

            vm.SachTheoTheLoai = (await _db.TheLoais
                    .Select(t => new { t.TenTheLoai, SoSach = t.Sachs.Count })
                    .OrderByDescending(x => x.SoSach).ToListAsync())
                .Select(x => (x.TenTheLoai, x.SoSach)).ToList();

            return View(vm);
        }
    }
}
