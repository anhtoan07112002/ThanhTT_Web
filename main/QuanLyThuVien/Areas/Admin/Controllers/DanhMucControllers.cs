using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Models.ViewModels;

namespace QuanLyThuVien.Areas.Admin.Controllers
{
    /// <summary>Quản lý thể loại sách: thêm / sửa / xóa / tìm kiếm / phân trang.</summary>
    [Area("Admin")]
    [Authorize(Policy = "QuanLy")]
    public class TheLoaiController : Controller
    {
        private readonly ThuVienDbContext _db;
        public TheLoaiController(ThuVienDbContext db) => _db = db;

        public async Task<IActionResult> Index(string? tuKhoa, int page = 1)
        {
            var q = _db.TheLoais.Include(t => t.Sachs).AsQueryable();
            if (!string.IsNullOrWhiteSpace(tuKhoa)) q = q.Where(t => t.TenTheLoai.Contains(tuKhoa.Trim()));
            ViewBag.TuKhoa = tuKhoa;
            return View(await PagedList<TheLoai>.CreateAsync(q.OrderBy(t => t.TenTheLoai), page, 10));
        }

        public IActionResult Create() => View("Form", new TheLoai());

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("TenTheLoai,MoTa")] TheLoai model)
        {
            if (await _db.TheLoais.AnyAsync(t => t.TenTheLoai == model.TenTheLoai))
                ModelState.AddModelError(nameof(model.TenTheLoai), "Tên thể loại đã tồn tại");
            if (!ModelState.IsValid) return View("Form", model);
            _db.Add(model);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = $"Đã thêm thể loại \"{model.TenTheLoai}\".";
            return RedirectToAction(nameof(Index));
        }

        public async Task<IActionResult> Edit(int id)
        {
            var model = await _db.TheLoais.FindAsync(id);
            return model == null ? NotFound() : View("Form", model);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, [Bind("TheLoaiId,TenTheLoai,MoTa")] TheLoai model)
        {
            if (id != model.TheLoaiId) return NotFound();
            if (await _db.TheLoais.AnyAsync(t => t.TenTheLoai == model.TenTheLoai && t.TheLoaiId != id))
                ModelState.AddModelError(nameof(model.TenTheLoai), "Tên thể loại đã tồn tại");
            if (!ModelState.IsValid) return View("Form", model);
            _db.Update(model);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = "Đã cập nhật thể loại.";
            return RedirectToAction(nameof(Index));
        }

        public async Task<IActionResult> Delete(int id)
        {
            var model = await _db.TheLoais.Include(t => t.Sachs).FirstOrDefaultAsync(t => t.TheLoaiId == id);
            return model == null ? NotFound() : View(model);
        }

        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var model = await _db.TheLoais.Include(t => t.Sachs).FirstOrDefaultAsync(t => t.TheLoaiId == id);
            if (model == null) return NotFound();
            if (model.Sachs.Any())
            {
                TempData["Loi"] = $"Không thể xóa: thể loại \"{model.TenTheLoai}\" đang có {model.Sachs.Count} đầu sách.";
                return RedirectToAction(nameof(Index));
            }
            _db.TheLoais.Remove(model);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = $"Đã xóa thể loại \"{model.TenTheLoai}\".";
            return RedirectToAction(nameof(Index));
        }
    }

    /// <summary>Quản lý tác giả.</summary>
    [Area("Admin")]
    [Authorize(Policy = "QuanLy")]
    public class TacGiaController : Controller
    {
        private readonly ThuVienDbContext _db;
        public TacGiaController(ThuVienDbContext db) => _db = db;

        public async Task<IActionResult> Index(string? tuKhoa, int page = 1)
        {
            var q = _db.TacGias.Include(t => t.Sachs).AsQueryable();
            if (!string.IsNullOrWhiteSpace(tuKhoa))
                q = q.Where(t => t.TenTacGia.Contains(tuKhoa.Trim()) || (t.QuocTich != null && t.QuocTich.Contains(tuKhoa.Trim())));
            ViewBag.TuKhoa = tuKhoa;
            return View(await PagedList<TacGia>.CreateAsync(q.OrderBy(t => t.TenTacGia), page, 10));
        }

        public IActionResult Create() => View("Form", new TacGia());

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("TenTacGia,NamSinh,QuocTich,TieuSu")] TacGia model)
        {
            if (!ModelState.IsValid) return View("Form", model);
            _db.Add(model);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = $"Đã thêm tác giả \"{model.TenTacGia}\".";
            return RedirectToAction(nameof(Index));
        }

        public async Task<IActionResult> Edit(int id)
        {
            var model = await _db.TacGias.FindAsync(id);
            return model == null ? NotFound() : View("Form", model);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, [Bind("TacGiaId,TenTacGia,NamSinh,QuocTich,TieuSu")] TacGia model)
        {
            if (id != model.TacGiaId) return NotFound();
            if (!ModelState.IsValid) return View("Form", model);
            _db.Update(model);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = "Đã cập nhật tác giả.";
            return RedirectToAction(nameof(Index));
        }

        public async Task<IActionResult> Delete(int id)
        {
            var model = await _db.TacGias.Include(t => t.Sachs).FirstOrDefaultAsync(t => t.TacGiaId == id);
            return model == null ? NotFound() : View(model);
        }

        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var model = await _db.TacGias.Include(t => t.Sachs).FirstOrDefaultAsync(t => t.TacGiaId == id);
            if (model == null) return NotFound();
            if (model.Sachs.Any())
            {
                TempData["Loi"] = $"Không thể xóa: tác giả \"{model.TenTacGia}\" đang có {model.Sachs.Count} đầu sách.";
                return RedirectToAction(nameof(Index));
            }
            _db.TacGias.Remove(model);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = $"Đã xóa tác giả \"{model.TenTacGia}\".";
            return RedirectToAction(nameof(Index));
        }
    }

    /// <summary>Quản lý nhà xuất bản.</summary>
    [Area("Admin")]
    [Authorize(Policy = "QuanLy")]
    public class NhaXuatBanController : Controller
    {
        private readonly ThuVienDbContext _db;
        public NhaXuatBanController(ThuVienDbContext db) => _db = db;

        public async Task<IActionResult> Index(string? tuKhoa, int page = 1)
        {
            var q = _db.NhaXuatBans.Include(n => n.Sachs).AsQueryable();
            if (!string.IsNullOrWhiteSpace(tuKhoa)) q = q.Where(n => n.TenNhaXuatBan.Contains(tuKhoa.Trim()));
            ViewBag.TuKhoa = tuKhoa;
            return View(await PagedList<NhaXuatBan>.CreateAsync(q.OrderBy(n => n.TenNhaXuatBan), page, 10));
        }

        public IActionResult Create() => View("Form", new NhaXuatBan());

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("TenNhaXuatBan,DiaChi,DienThoai,Email")] NhaXuatBan model)
        {
            if (!ModelState.IsValid) return View("Form", model);
            _db.Add(model);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = $"Đã thêm nhà xuất bản \"{model.TenNhaXuatBan}\".";
            return RedirectToAction(nameof(Index));
        }

        public async Task<IActionResult> Edit(int id)
        {
            var model = await _db.NhaXuatBans.FindAsync(id);
            return model == null ? NotFound() : View("Form", model);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, [Bind("NhaXuatBanId,TenNhaXuatBan,DiaChi,DienThoai,Email")] NhaXuatBan model)
        {
            if (id != model.NhaXuatBanId) return NotFound();
            if (!ModelState.IsValid) return View("Form", model);
            _db.Update(model);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = "Đã cập nhật nhà xuất bản.";
            return RedirectToAction(nameof(Index));
        }

        public async Task<IActionResult> Delete(int id)
        {
            var model = await _db.NhaXuatBans.Include(n => n.Sachs).FirstOrDefaultAsync(n => n.NhaXuatBanId == id);
            return model == null ? NotFound() : View(model);
        }

        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var model = await _db.NhaXuatBans.Include(n => n.Sachs).FirstOrDefaultAsync(n => n.NhaXuatBanId == id);
            if (model == null) return NotFound();
            if (model.Sachs.Any())
            {
                TempData["Loi"] = $"Không thể xóa: nhà xuất bản \"{model.TenNhaXuatBan}\" đang có {model.Sachs.Count} đầu sách.";
                return RedirectToAction(nameof(Index));
            }
            _db.NhaXuatBans.Remove(model);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = $"Đã xóa nhà xuất bản \"{model.TenNhaXuatBan}\".";
            return RedirectToAction(nameof(Index));
        }
    }
}
