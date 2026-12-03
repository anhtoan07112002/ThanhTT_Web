using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Models.ViewModels;
using QuanLyThuVien.Services;

namespace QuanLyThuVien.Controllers
{
    /// <summary>Tra cứu sách cho độc giả / khách: lọc, tìm kiếm, sắp xếp, phân trang (AJAX).</summary>
    public class SachController : Controller
    {
        private readonly ThuVienDbContext _db;

        public SachController(ThuVienDbContext db) => _db = db;

        /// <summary>
        /// Danh sách sách. Gọi thường trả về cả trang; gọi bằng AJAX (lọc thể loại, tìm kiếm,
        /// chuyển trang) chỉ trả về PartialView _DanhSachSach để thay vào vùng kết quả.
        /// </summary>
        public async Task<IActionResult> Index(SachLocVM loc)
        {
            var query = TaoTruyVan(_db, loc);
            var vm = new SachDanhSachVM
            {
                Loc = loc,
                KetQua = await PagedList<Sach>.CreateAsync(query, loc.Page, loc.PageSize),
                TenTheLoai = loc.TheLoaiId.HasValue
                    ? await _db.TheLoais.Where(t => t.TheLoaiId == loc.TheLoaiId).Select(t => t.TenTheLoai).FirstOrDefaultAsync()
                    : null
            };

            if (Request.LaAjax()) return PartialView("_DanhSachSach", vm);

            ViewBag.TheLoais = await _db.TheLoais.OrderBy(t => t.TenTheLoai).ToListAsync();
            ViewBag.TacGias = new SelectList(await _db.TacGias.OrderBy(t => t.TenTacGia).ToListAsync(), "TacGiaId", "TenTacGia", loc.TacGiaId);
            return View(vm);
        }

        /// <summary>Truy vấn LINQ dùng chung cho trang MVC và Web API.</summary>
        public static IQueryable<Sach> TaoTruyVan(ThuVienDbContext db, SachLocVM loc)
        {
            IQueryable<Sach> q = db.Sachs.Include(s => s.TacGia).Include(s => s.TheLoai).Include(s => s.NhaXuatBan);

            if (!string.IsNullOrWhiteSpace(loc.TuKhoa))
            {
                var tk = loc.TuKhoa.Trim();
                q = q.Where(s => s.TenSach.Contains(tk) || s.MaSach.Contains(tk) || s.TacGia!.TenTacGia.Contains(tk));
            }
            if (loc.TheLoaiId.HasValue) q = q.Where(s => s.TheLoaiId == loc.TheLoaiId);
            if (loc.TacGiaId.HasValue) q = q.Where(s => s.TacGiaId == loc.TacGiaId);
            if (loc.ConSach) q = q.Where(s => s.SoLuongCon > 0);

            q = loc.SapXep switch
            {
                "ten" => q.OrderBy(s => s.TenSach),
                "namxb" => q.OrderByDescending(s => s.NamXuatBan).ThenBy(s => s.TenSach),
                "luotmuon" => q.OrderByDescending(s => s.ChiTietPhieuMuons.Count).ThenBy(s => s.TenSach),
                _ => q.OrderByDescending(s => s.NgayNhap).ThenBy(s => s.SachId)
            };
            return q;
        }

        public async Task<IActionResult> ChiTiet(int id)
        {
            var sach = await _db.Sachs.Include(s => s.TacGia).Include(s => s.TheLoai).Include(s => s.NhaXuatBan)
                .FirstOrDefaultAsync(s => s.SachId == id);
            if (sach == null) return NotFound();

            // Ghi cookie "SachDaXem": tối đa 5 sách xem gần nhất, lưu 7 ngày
            var daXem = HomeController.DocSachDaXem(Request);
            daXem.Remove(id);
            daXem.Insert(0, id);
            Response.Cookies.Append("SachDaXem", string.Join("-", daXem.Take(5)), new CookieOptions
            {
                Expires = DateTimeOffset.Now.AddDays(7),
                HttpOnly = true,
                SameSite = SameSiteMode.Lax,
                IsEssential = true
            });

            ViewBag.CungTheLoai = await _db.Sachs.Include(s => s.TacGia)
                .Where(s => s.TheLoaiId == sach.TheLoaiId && s.SachId != id)
                .OrderByDescending(s => s.NgayNhap).Take(4).ToListAsync();
            return View(sach);
        }

        /// <summary>Gợi ý tìm kiếm nhanh: trả JSON cho $.getJSON ở ô tìm kiếm trên header.</summary>
        [HttpGet]
        public async Task<IActionResult> GoiY(string term)
        {
            if (string.IsNullOrWhiteSpace(term) || term.Trim().Length < 2) return Json(Array.Empty<object>());
            term = term.Trim();
            var ds = await _db.Sachs
                .Where(s => s.TenSach.Contains(term) || s.TacGia!.TenTacGia.Contains(term))
                .OrderBy(s => s.TenSach).Take(6)
                .Select(s => new { id = s.SachId, ten = s.TenSach, tacGia = s.TacGia!.TenTacGia, con = s.SoLuongCon })
                .ToListAsync();
            return Json(ds);
        }
    }
}
