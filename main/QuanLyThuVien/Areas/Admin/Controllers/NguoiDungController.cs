using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Models.ViewModels;
using QuanLyThuVien.Services;

namespace QuanLyThuVien.Areas.Admin.Controllers
{
    /// <summary>Quản lý tài khoản (chỉ Admin): thêm, sửa, phân quyền, khóa/mở khóa.</summary>
    [Area("Admin")]
    [Authorize(Policy = "ChiAdmin")]
    public class NguoiDungController : Controller
    {
        private readonly ThuVienDbContext _db;
        private readonly IPasswordHasher<NguoiDung> _hasher = new PasswordHasher<NguoiDung>();

        public NguoiDungController(ThuVienDbContext db) => _db = db;

        public async Task<IActionResult> Index(VaiTro? vaiTro, string? tuKhoa, int page = 1)
        {
            var q = _db.NguoiDungs.AsQueryable();
            if (vaiTro.HasValue) q = q.Where(n => n.VaiTro == vaiTro);
            if (!string.IsNullOrWhiteSpace(tuKhoa))
            {
                var tk = tuKhoa.Trim();
                q = q.Where(n => n.TenDangNhap.Contains(tk) || n.HoTen.Contains(tk) || n.Email.Contains(tk));
            }
            ViewBag.VaiTro = vaiTro;
            ViewBag.TuKhoa = tuKhoa;
            return View(await PagedList<NguoiDung>.CreateAsync(q.OrderBy(n => n.VaiTro).ThenBy(n => n.TenDangNhap), page, 10));
        }

        public IActionResult Create() => View("Form", new NguoiDungFormVM());

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(NguoiDungFormVM vm)
        {
            if (string.IsNullOrEmpty(vm.MatKhau)) ModelState.AddModelError(nameof(vm.MatKhau), "Vui lòng nhập mật khẩu cho tài khoản mới");
            await KiemTraTrungAsync(vm);
            if (!ModelState.IsValid) return View("Form", vm);

            var nd = new NguoiDung
            {
                TenDangNhap = vm.TenDangNhap.Trim(),
                HoTen = vm.HoTen.Trim(),
                Email = vm.Email.Trim(),
                DienThoai = vm.DienThoai,
                DiaChi = vm.DiaChi,
                VaiTro = vm.VaiTro,
                KichHoat = vm.KichHoat,
                NgayTao = DateTime.Now
            };
            nd.MatKhauHash = _hasher.HashPassword(nd, vm.MatKhau!);
            _db.NguoiDungs.Add(nd);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = $"Đã tạo tài khoản \"{nd.TenDangNhap}\".";
            return RedirectToAction(nameof(Index));
        }

        public async Task<IActionResult> Edit(int id)
        {
            var nd = await _db.NguoiDungs.FindAsync(id);
            if (nd == null) return NotFound();
            return View("Form", new NguoiDungFormVM
            {
                NguoiDungId = nd.NguoiDungId, TenDangNhap = nd.TenDangNhap, HoTen = nd.HoTen, Email = nd.Email,
                DienThoai = nd.DienThoai, DiaChi = nd.DiaChi, VaiTro = nd.VaiTro, KichHoat = nd.KichHoat
            });
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, NguoiDungFormVM vm)
        {
            var nd = await _db.NguoiDungs.FindAsync(id);
            if (nd == null || id != vm.NguoiDungId) return NotFound();
            await KiemTraTrungAsync(vm);
            if (id == User.LayNguoiDungId() && (vm.VaiTro != VaiTro.Admin || !vm.KichHoat))
                ModelState.AddModelError(string.Empty, "Không thể tự hạ quyền hoặc tự khóa tài khoản đang đăng nhập.");
            if (!ModelState.IsValid) return View("Form", vm);

            nd.TenDangNhap = vm.TenDangNhap.Trim();
            nd.HoTen = vm.HoTen.Trim();
            nd.Email = vm.Email.Trim();
            nd.DienThoai = vm.DienThoai;
            nd.DiaChi = vm.DiaChi;
            nd.VaiTro = vm.VaiTro;
            nd.KichHoat = vm.KichHoat;
            if (!string.IsNullOrEmpty(vm.MatKhau)) nd.MatKhauHash = _hasher.HashPassword(nd, vm.MatKhau);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = $"Đã cập nhật tài khoản \"{nd.TenDangNhap}\".";
            return RedirectToAction(nameof(Index));
        }

        /// <summary>AJAX: khóa / mở khóa tài khoản.</summary>
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DoiTrangThai(int id)
        {
            if (id == User.LayNguoiDungId())
                return Json(new { ok = false, message = "Không thể tự khóa tài khoản đang đăng nhập." });
            var nd = await _db.NguoiDungs.FindAsync(id);
            if (nd == null) return Json(new { ok = false, message = "Không tìm thấy tài khoản." });
            nd.KichHoat = !nd.KichHoat;
            nd.SoLanDangNhapSai = 0;
            nd.KhoaDen = null;
            await _db.SaveChangesAsync();
            return Json(new { ok = true, kichHoat = nd.KichHoat, message = (nd.KichHoat ? "Đã mở khóa " : "Đã khóa ") + nd.TenDangNhap });
        }

        private async Task KiemTraTrungAsync(NguoiDungFormVM vm)
        {
            if (await _db.NguoiDungs.AnyAsync(n => n.TenDangNhap == vm.TenDangNhap && n.NguoiDungId != vm.NguoiDungId))
                ModelState.AddModelError(nameof(vm.TenDangNhap), "Tên đăng nhập đã được sử dụng");
            if (await _db.NguoiDungs.AnyAsync(n => n.Email == vm.Email && n.NguoiDungId != vm.NguoiDungId))
                ModelState.AddModelError(nameof(vm.Email), "Email đã được sử dụng");
        }
    }
}
