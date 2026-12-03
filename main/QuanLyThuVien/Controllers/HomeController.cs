using System.Diagnostics;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;

namespace QuanLyThuVien.Controllers
{
    public class HomeController : Controller
    {
        private readonly ThuVienDbContext _db;

        public HomeController(ThuVienDbContext db) => _db = db;

        public async Task<IActionResult> Index()
        {
            // Cookie lưu lâu dài: thời điểm truy cập (footer hiển thị "Lần truy cập trước")
            Response.Cookies.Append("LanTruyCapTruoc", DateTime.Now.ToString("dd/MM/yyyy HH:mm"), new CookieOptions
            {
                Expires = DateTimeOffset.Now.AddDays(30),
                HttpOnly = true,
                SameSite = SameSiteMode.Lax,
                IsEssential = true
            });

            ViewBag.SachMoi = await _db.Sachs.Include(s => s.TacGia)
                .OrderByDescending(s => s.NgayNhap).Take(8).ToListAsync();

            ViewBag.SachMuonNhieu = await _db.Sachs.Include(s => s.TacGia)
                .OrderByDescending(s => s.ChiTietPhieuMuons.Count(c => c.PhieuMuon!.TrangThai == TrangThaiPhieu.DangMuon
                                                                    || c.PhieuMuon.TrangThai == TrangThaiPhieu.DaTra))
                .ThenBy(s => s.TenSach).Take(4).ToListAsync();

            // Cookie "SachDaXem" do SachController ghi: danh sách id sách vừa xem
            var daXem = DocSachDaXem(Request);
            ViewBag.SachDaXem = daXem.Count == 0 ? new List<Sach>()
                : (await _db.Sachs.Where(s => daXem.Contains(s.SachId)).ToListAsync())
                    .OrderBy(s => daXem.IndexOf(s.SachId)).ToList();

            ViewBag.TongDauSach = await _db.Sachs.CountAsync();
            ViewBag.TongTheLoai = await _db.TheLoais.CountAsync();
            ViewBag.TongDocGia = await _db.NguoiDungs.CountAsync(n => n.VaiTro == VaiTro.DocGia);
            return View();
        }

        public IActionResult GioiThieu() => View();

        /// <summary>Trang lỗi theo mã HTTP (404, 403...).</summary>
        [Route("Home/MaLoi/{code:int}")]
        public IActionResult MaLoi(int code)
        {
            ViewBag.Code = code;
            return View();
        }

        [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
        public IActionResult Error()
        {
            return View(new ErrorViewModel { RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier });
        }

        public static List<int> DocSachDaXem(HttpRequest request)
        {
            var raw = request.Cookies["SachDaXem"];
            if (string.IsNullOrEmpty(raw)) return new List<int>();
            return raw.Split('-', StringSplitOptions.RemoveEmptyEntries)
                      .Select(x => int.TryParse(x, out var id) ? id : 0)
                      .Where(id => id > 0).Distinct().Take(5).ToList();
        }
    }
}
