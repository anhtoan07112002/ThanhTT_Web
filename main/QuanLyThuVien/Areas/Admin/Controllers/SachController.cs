using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Models.ViewModels;
using QuanLyThuVien.Services;

namespace QuanLyThuVien.Areas.Admin.Controllers
{
    /// <summary>Quản lý sách: CRUD, upload ảnh bìa, lọc + phân trang bằng AJAX.</summary>
    [Area("Admin")]
    [Authorize(Policy = "QuanLy")]
    public class SachController : Controller
    {
        private readonly ThuVienDbContext _db;
        private readonly IWebHostEnvironment _env;

        public SachController(ThuVienDbContext db, IWebHostEnvironment env)
        {
            _db = db;
            _env = env;
        }

        public async Task<IActionResult> Index(SachLocVM loc)
        {
            loc.PageSize = 10;
            var vm = new SachDanhSachVM
            {
                Loc = loc,
                KetQua = await PagedList<Sach>.CreateAsync(
                    QuanLyThuVien.Controllers.SachController.TaoTruyVan(_db, loc), loc.Page, loc.PageSize)
            };
            if (Request.LaAjax()) return PartialView("_BangSach", vm);

            ViewBag.TheLoais = new SelectList(await _db.TheLoais.OrderBy(t => t.TenTheLoai).ToListAsync(), "TheLoaiId", "TenTheLoai", loc.TheLoaiId);
            return View(vm);
        }

        public async Task<IActionResult> Details(int id)
        {
            var sach = await _db.Sachs.Include(s => s.TacGia).Include(s => s.TheLoai).Include(s => s.NhaXuatBan)
                .Include(s => s.ChiTietPhieuMuons).ThenInclude(c => c.PhieuMuon).ThenInclude(p => p!.DocGia)
                .FirstOrDefaultAsync(s => s.SachId == id);
            return sach == null ? NotFound() : View(sach);
        }

        public async Task<IActionResult> Create()
        {
            // Gợi ý mã sách kế tiếp
            var maCuoi = await _db.Sachs.OrderByDescending(s => s.MaSach).Select(s => s.MaSach).FirstOrDefaultAsync();
            int so = maCuoi != null && int.TryParse(maCuoi[1..], out var n) ? n + 1 : 1;
            await NapDanhMucAsync();
            return View("Form", new SachFormVM { Sach = new Sach { MaSach = $"S{so:0000}", NamXuatBan = DateTime.Now.Year, SoLuong = 1 } });
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(SachFormVM vm)
        {
            var sach = vm.Sach;
            if (await _db.Sachs.AnyAsync(s => s.MaSach == sach.MaSach))
                ModelState.AddModelError("Sach.MaSach", "Mã sách đã tồn tại");
            if (!ModelState.IsValid)
            {
                await NapDanhMucAsync();
                return View("Form", vm);
            }

            sach.SoLuongCon = sach.SoLuong; // sách mới: tất cả bản đều có sẵn
            sach.NgayNhap = DateTime.Today;
            if (vm.FileAnhBia != null) sach.AnhBia = await LuuAnhAsync(vm.FileAnhBia);

            _db.Sachs.Add(sach);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = $"Đã thêm sách \"{sach.TenSach}\".";
            return RedirectToAction(nameof(Index));
        }

        public async Task<IActionResult> Edit(int id)
        {
            var sach = await _db.Sachs.FindAsync(id);
            if (sach == null) return NotFound();
            await NapDanhMucAsync();
            return View("Form", new SachFormVM { Sach = sach });
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, SachFormVM vm)
        {
            var goc = await _db.Sachs.FindAsync(id);
            if (goc == null || id != vm.Sach.SachId) return NotFound();

            if (await _db.Sachs.AnyAsync(s => s.MaSach == vm.Sach.MaSach && s.SachId != id))
                ModelState.AddModelError("Sach.MaSach", "Mã sách đã tồn tại");

            // Số bản đang cho mượn không đổi khi sửa tổng số lượng
            int dangMuon = goc.SoLuong - goc.SoLuongCon;
            if (vm.Sach.SoLuong < dangMuon)
                ModelState.AddModelError("Sach.SoLuong", $"Tổng số bản không được nhỏ hơn số bản đang cho mượn ({dangMuon})");

            if (!ModelState.IsValid)
            {
                vm.Sach.AnhBia = goc.AnhBia;
                await NapDanhMucAsync();
                return View("Form", vm);
            }

            goc.MaSach = vm.Sach.MaSach;
            goc.TenSach = vm.Sach.TenSach;
            goc.TheLoaiId = vm.Sach.TheLoaiId;
            goc.TacGiaId = vm.Sach.TacGiaId;
            goc.NhaXuatBanId = vm.Sach.NhaXuatBanId;
            goc.NamXuatBan = vm.Sach.NamXuatBan;
            goc.SoTrang = vm.Sach.SoTrang;
            goc.GiaBia = vm.Sach.GiaBia;
            goc.MoTa = vm.Sach.MoTa;
            goc.SoLuong = vm.Sach.SoLuong;
            goc.SoLuongCon = vm.Sach.SoLuong - dangMuon;
            if (vm.FileAnhBia != null)
            {
                XoaAnh(goc.AnhBia);
                goc.AnhBia = await LuuAnhAsync(vm.FileAnhBia);
            }

            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = $"Đã cập nhật sách \"{goc.TenSach}\".";
            return RedirectToAction(nameof(Index));
        }

        public async Task<IActionResult> Delete(int id)
        {
            var sach = await _db.Sachs.Include(s => s.TacGia).Include(s => s.TheLoai).Include(s => s.ChiTietPhieuMuons)
                .FirstOrDefaultAsync(s => s.SachId == id);
            return sach == null ? NotFound() : View(sach);
        }

        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var sach = await _db.Sachs.Include(s => s.ChiTietPhieuMuons).FirstOrDefaultAsync(s => s.SachId == id);
            if (sach == null) return NotFound();
            if (sach.ChiTietPhieuMuons.Any())
            {
                TempData["Loi"] = $"Không thể xóa \"{sach.TenSach}\" vì sách đã có lịch sử mượn. Bạn có thể giảm số lượng về 0.";
                return RedirectToAction(nameof(Index));
            }
            XoaAnh(sach.AnhBia);
            _db.Sachs.Remove(sach);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = $"Đã xóa sách \"{sach.TenSach}\".";
            return RedirectToAction(nameof(Index));
        }

        private async Task NapDanhMucAsync()
        {
            ViewBag.TheLoais = new SelectList(await _db.TheLoais.OrderBy(t => t.TenTheLoai).ToListAsync(), "TheLoaiId", "TenTheLoai");
            ViewBag.TacGias = new SelectList(await _db.TacGias.OrderBy(t => t.TenTacGia).ToListAsync(), "TacGiaId", "TenTacGia");
            ViewBag.NhaXuatBans = new SelectList(await _db.NhaXuatBans.OrderBy(n => n.TenNhaXuatBan).ToListAsync(), "NhaXuatBanId", "TenNhaXuatBan");
        }

        /// <summary>
        /// Lưu ảnh bìa vào wwwroot/images/sach với tên ngẫu nhiên (GUID) để tránh trùng tên
        /// và tránh người dùng điều khiển đường dẫn file (path traversal).
        /// </summary>
        private async Task<string> LuuAnhAsync(IFormFile file)
        {
            var duoi = Path.GetExtension(file.FileName).ToLowerInvariant();
            var ten = $"{Guid.NewGuid():N}{duoi}";
            var thuMuc = Path.Combine(_env.WebRootPath, "images", "sach");
            Directory.CreateDirectory(thuMuc);
            await using var stream = new FileStream(Path.Combine(thuMuc, ten), FileMode.Create);
            await file.CopyToAsync(stream);
            return $"/images/sach/{ten}";
        }

        private void XoaAnh(string? duongDan)
        {
            if (string.IsNullOrEmpty(duongDan) || !duongDan.StartsWith("/images/sach/")) return;
            var file = Path.Combine(_env.WebRootPath, "images", "sach", Path.GetFileName(duongDan));
            if (System.IO.File.Exists(file)) System.IO.File.Delete(file);
        }
    }
}
