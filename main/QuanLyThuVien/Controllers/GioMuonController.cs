using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Services;

namespace QuanLyThuVien.Controllers
{
    /// <summary>Giỏ mượn sách lưu trong Session; thêm / sửa / xóa bằng AJAX.</summary>
    public class GioMuonController : Controller
    {
        private readonly ThuVienDbContext _db;
        private readonly GioMuonService _gio;
        private readonly PhieuMuonService _phieuMuon;

        public GioMuonController(ThuVienDbContext db, GioMuonService gio, PhieuMuonService phieuMuon)
        {
            _db = db;
            _gio = gio;
            _phieuMuon = phieuMuon;
        }

        public IActionResult Index() => View(_gio.LayGio());

        /// <summary>AJAX: thêm 1 cuốn vào giỏ.</summary>
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Them(int sachId)
        {
            if (User.IsInRole("Admin") || User.IsInRole("ThuThu"))
                return Json(new { ok = false, message = "Tài khoản quản lý không mượn sách qua giỏ mượn." });

            var sach = await _db.Sachs.FindAsync(sachId);
            if (sach == null) return Json(new { ok = false, message = "Sách không tồn tại." });

            var gio = _gio.LayGio();
            var dong = gio.FirstOrDefault(x => x.SachId == sachId);
            int soLuongMoi = (dong?.SoLuong ?? 0) + 1;

            if (soLuongMoi > QuyDinh.SoBanToiDaMoiDauSach)
                return Json(new { ok = false, message = $"Mỗi đầu sách chỉ được mượn tối đa {QuyDinh.SoBanToiDaMoiDauSach} bản." });
            if (soLuongMoi > sach.SoLuongCon)
                return Json(new { ok = false, message = $"Sách \"{sach.TenSach}\" chỉ còn {sach.SoLuongCon} bản." });
            if (_gio.TongSoCuon() + 1 > QuyDinh.SoSachToiDa)
                return Json(new { ok = false, message = $"Giỏ mượn tối đa {QuyDinh.SoSachToiDa} cuốn." });

            if (dong == null)
                gio.Add(new GioMuonItem { SachId = sach.SachId, MaSach = sach.MaSach, TenSach = sach.TenSach, AnhBia = sach.AnhBia, SoLuong = 1 });
            else
                dong.SoLuong = soLuongMoi;

            _gio.LuuGio(gio);
            return Json(new { ok = true, message = $"Đã thêm \"{sach.TenSach}\" vào giỏ mượn.", tongSo = _gio.TongSoCuon() });
        }

        /// <summary>AJAX: cập nhật số lượng một dòng.</summary>
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> CapNhat(int sachId, int soLuong)
        {
            var gio = _gio.LayGio();
            var dong = gio.FirstOrDefault(x => x.SachId == sachId);
            if (dong == null) return Json(new { ok = false, message = "Sách không có trong giỏ." });

            var sach = await _db.Sachs.FindAsync(sachId);
            if (soLuong < 1 || soLuong > QuyDinh.SoBanToiDaMoiDauSach)
                return Json(new { ok = false, message = $"Số lượng phải từ 1 đến {QuyDinh.SoBanToiDaMoiDauSach}.", soLuong = dong.SoLuong });
            if (sach == null || soLuong > sach.SoLuongCon)
                return Json(new { ok = false, message = $"Chỉ còn {sach?.SoLuongCon ?? 0} bản.", soLuong = dong.SoLuong });
            if (_gio.TongSoCuon() - dong.SoLuong + soLuong > QuyDinh.SoSachToiDa)
                return Json(new { ok = false, message = $"Giỏ mượn tối đa {QuyDinh.SoSachToiDa} cuốn.", soLuong = dong.SoLuong });

            dong.SoLuong = soLuong;
            _gio.LuuGio(gio);
            return Json(new { ok = true, message = "Đã cập nhật số lượng.", tongSo = _gio.TongSoCuon(), soLuong });
        }

        /// <summary>AJAX: xóa một sách khỏi giỏ.</summary>
        [HttpPost]
        [ValidateAntiForgeryToken]
        public IActionResult Xoa(int sachId)
        {
            var gio = _gio.LayGio();
            gio.RemoveAll(x => x.SachId == sachId);
            _gio.LuuGio(gio);
            return Json(new { ok = true, message = "Đã xóa khỏi giỏ mượn.", tongSo = _gio.TongSoCuon() });
        }

        /// <summary>Gửi phiếu đăng ký mượn từ giỏ (chỉ độc giả đã đăng nhập).</summary>
        [HttpPost]
        [ValidateAntiForgeryToken]
        [Authorize(Roles = "DocGia")]
        public async Task<IActionResult> XacNhan(string? ghiChu)
        {
            var gio = _gio.LayGio();
            var kq = await _phieuMuon.DangKyMuonAsync(User.LayNguoiDungId(),
                gio.Select(x => (x.SachId, x.SoLuong)).ToList(), ghiChu?.Trim());
            if (!kq.ThanhCong)
            {
                TempData["Loi"] = kq.ThongBao;
                return RedirectToAction(nameof(Index));
            }
            _gio.XoaGio();
            TempData["ThanhCong"] = kq.ThongBao;
            return RedirectToAction("ChiTiet", "PhieuMuon", new { id = kq.Phieu!.PhieuMuonId });
        }
    }
}
