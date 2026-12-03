using System.Security.Claims;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Models.ViewModels;
using QuanLyThuVien.Services;

namespace QuanLyThuVien.Controllers
{
    /// <summary>Đăng ký, đăng nhập (Cookie Authentication), hồ sơ, đổi mật khẩu.</summary>
    public class TaiKhoanController : Controller
    {
        private const int SoLanSaiToiDa = 5;
        private const int SoPhutKhoa = 5;

        private readonly ThuVienDbContext _db;
        private readonly IPasswordHasher<NguoiDung> _hasher = new PasswordHasher<NguoiDung>();

        public TaiKhoanController(ThuVienDbContext db) => _db = db;

        [HttpGet]
        public IActionResult DangNhap(string? returnUrl = null)
        {
            if (User.Identity?.IsAuthenticated == true) return RedirectToAction("Index", "Home");
            return View(new DangNhapVM { ReturnUrl = returnUrl });
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DangNhap(DangNhapVM vm)
        {
            if (!ModelState.IsValid) return View(vm);

            var nd = await _db.NguoiDungs.FirstOrDefaultAsync(n => n.TenDangNhap == vm.TenDangNhap.Trim());

            if (nd != null && nd.KhoaDen.HasValue && nd.KhoaDen > DateTime.Now)
            {
                ModelState.AddModelError(string.Empty,
                    $"Tài khoản tạm khóa do đăng nhập sai nhiều lần. Thử lại sau {Math.Ceiling((nd.KhoaDen.Value - DateTime.Now).TotalMinutes)} phút.");
                return View(vm);
            }

            var dung = nd != null && _hasher.VerifyHashedPassword(nd, nd.MatKhauHash, vm.MatKhau) != PasswordVerificationResult.Failed;
            if (!dung)
            {
                if (nd != null)
                {
                    nd.SoLanDangNhapSai++;
                    if (nd.SoLanDangNhapSai >= SoLanSaiToiDa)
                    {
                        nd.KhoaDen = DateTime.Now.AddMinutes(SoPhutKhoa);
                        nd.SoLanDangNhapSai = 0;
                    }
                    await _db.SaveChangesAsync();
                }
                // Thông báo chung, không tiết lộ là sai tên đăng nhập hay sai mật khẩu
                ModelState.AddModelError(string.Empty, "Tên đăng nhập hoặc mật khẩu không đúng.");
                return View(vm);
            }

            if (!nd!.KichHoat)
            {
                ModelState.AddModelError(string.Empty, "Tài khoản đã bị khóa. Vui lòng liên hệ thư viện.");
                return View(vm);
            }

            nd.SoLanDangNhapSai = 0;
            nd.KhoaDen = null;
            await _db.SaveChangesAsync();

            await DangNhapCookieAsync(nd, vm.GhiNho);

            if (!string.IsNullOrEmpty(vm.ReturnUrl) && Url.IsLocalUrl(vm.ReturnUrl)) // chống Open Redirect
                return Redirect(vm.ReturnUrl);
            if (nd.VaiTro is VaiTro.Admin or VaiTro.ThuThu)
                return RedirectToAction("Index", "Dashboard", new { area = "Admin" });
            return RedirectToAction("Index", "Home");
        }

        [HttpGet]
        public IActionResult DangKy() => View(new DangKyVM());

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DangKy(DangKyVM vm)
        {
            if (await _db.NguoiDungs.AnyAsync(n => n.TenDangNhap == vm.TenDangNhap))
                ModelState.AddModelError(nameof(vm.TenDangNhap), "Tên đăng nhập đã được sử dụng");
            if (await _db.NguoiDungs.AnyAsync(n => n.Email == vm.Email))
                ModelState.AddModelError(nameof(vm.Email), "Email đã được sử dụng");
            if (!ModelState.IsValid) return View(vm);

            var nd = new NguoiDung
            {
                TenDangNhap = vm.TenDangNhap.Trim(),
                HoTen = vm.HoTen.Trim(),
                Email = vm.Email.Trim(),
                DienThoai = vm.DienThoai,
                DiaChi = vm.DiaChi,
                VaiTro = VaiTro.DocGia, // tự đăng ký luôn là độc giả, không thể tự nâng quyền
                KichHoat = true,
                NgayTao = DateTime.Now
            };
            nd.MatKhauHash = _hasher.HashPassword(nd, vm.MatKhau);
            _db.NguoiDungs.Add(nd);
            await _db.SaveChangesAsync();

            await DangNhapCookieAsync(nd, false);
            TempData["ThanhCong"] = $"Chào mừng {nd.HoTen}! Tài khoản độc giả đã được tạo.";
            return RedirectToAction("Index", "Home");
        }

        /// <summary>Remote validation (AJAX): kiểm tra tên đăng nhập đã tồn tại chưa.</summary>
        [AcceptVerbs("GET", "POST")]
        public async Task<IActionResult> KiemTraTenDangNhap(string tenDangNhap) =>
            Json(!await _db.NguoiDungs.AnyAsync(n => n.TenDangNhap == tenDangNhap));

        /// <summary>Remote validation (AJAX): kiểm tra email đã tồn tại chưa.</summary>
        [AcceptVerbs("GET", "POST")]
        public async Task<IActionResult> KiemTraEmail(string email) =>
            Json(!await _db.NguoiDungs.AnyAsync(n => n.Email == email));

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DangXuat()
        {
            HttpContext.Session.Clear();
            await HttpContext.SignOutAsync(CookieAuthenticationDefaults.AuthenticationScheme);
            return RedirectToAction("Index", "Home");
        }

        [Authorize]
        [HttpGet]
        public async Task<IActionResult> HoSo()
        {
            var nd = await _db.NguoiDungs.FindAsync(User.LayNguoiDungId());
            if (nd == null) return NotFound();
            ViewBag.VaiTro = nd.VaiTro.TenHienThi();
            ViewBag.NgayTao = nd.NgayTao;
            return View(new HoSoVM { TenDangNhap = nd.TenDangNhap, HoTen = nd.HoTen, Email = nd.Email, DienThoai = nd.DienThoai, DiaChi = nd.DiaChi });
        }

        [Authorize]
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> HoSo(HoSoVM vm)
        {
            var nd = await _db.NguoiDungs.FindAsync(User.LayNguoiDungId());
            if (nd == null) return NotFound();
            if (await _db.NguoiDungs.AnyAsync(n => n.Email == vm.Email && n.NguoiDungId != nd.NguoiDungId))
                ModelState.AddModelError(nameof(vm.Email), "Email đã được sử dụng");
            if (!ModelState.IsValid)
            {
                vm.TenDangNhap = nd.TenDangNhap;
                ViewBag.VaiTro = nd.VaiTro.TenHienThi();
                ViewBag.NgayTao = nd.NgayTao;
                return View(vm);
            }

            nd.HoTen = vm.HoTen.Trim();
            nd.Email = vm.Email.Trim();
            nd.DienThoai = vm.DienThoai;
            nd.DiaChi = vm.DiaChi;
            await _db.SaveChangesAsync();
            await DangNhapCookieAsync(nd, false); // cập nhật claim HoTen hiển thị trên header
            TempData["ThanhCong"] = "Đã cập nhật hồ sơ.";
            return RedirectToAction(nameof(HoSo));
        }

        [Authorize]
        [HttpGet]
        public IActionResult DoiMatKhau() => View(new DoiMatKhauVM());

        [Authorize]
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DoiMatKhau(DoiMatKhauVM vm)
        {
            if (!ModelState.IsValid) return View(vm);
            var nd = await _db.NguoiDungs.FindAsync(User.LayNguoiDungId());
            if (nd == null) return NotFound();
            if (_hasher.VerifyHashedPassword(nd, nd.MatKhauHash, vm.MatKhauCu) == PasswordVerificationResult.Failed)
            {
                ModelState.AddModelError(nameof(vm.MatKhauCu), "Mật khẩu hiện tại không đúng");
                return View(vm);
            }
            nd.MatKhauHash = _hasher.HashPassword(nd, vm.MatKhauMoi);
            await _db.SaveChangesAsync();
            TempData["ThanhCong"] = "Đổi mật khẩu thành công.";
            return RedirectToAction(nameof(HoSo));
        }

        public IActionResult TuChoiTruyCap() => View();

        private async Task DangNhapCookieAsync(NguoiDung nd, bool ghiNho)
        {
            var claims = new List<Claim>
            {
                new(ClaimTypes.NameIdentifier, nd.NguoiDungId.ToString()),
                new(ClaimTypes.Name, nd.TenDangNhap),
                new("HoTen", nd.HoTen),
                new(ClaimTypes.Role, nd.VaiTro.ToString())
            };
            var principal = new ClaimsPrincipal(new ClaimsIdentity(claims, CookieAuthenticationDefaults.AuthenticationScheme));
            await HttpContext.SignInAsync(CookieAuthenticationDefaults.AuthenticationScheme, principal,
                new AuthenticationProperties
                {
                    IsPersistent = ghiNho, // "Ghi nhớ đăng nhập": cookie lưu lại sau khi đóng trình duyệt
                    ExpiresUtc = ghiNho ? DateTimeOffset.UtcNow.AddDays(7) : null
                });
        }
    }
}
