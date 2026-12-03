using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Services;

namespace QuanLyThuVien.ViewComponents
{
    /// <summary>Menu thể loại trên thanh điều hướng: nạp từ bảng TheLoai kèm số đầu sách.</summary>
    public class DanhMucTheLoaiViewComponent : ViewComponent
    {
        private readonly ThuVienDbContext _db;
        public DanhMucTheLoaiViewComponent(ThuVienDbContext db) => _db = db;

        public async Task<IViewComponentResult> InvokeAsync()
        {
            var ds = await _db.TheLoais.OrderBy(t => t.TenTheLoai)
                .Select(t => new DanhMucItem(t.TheLoaiId, t.TenTheLoai, t.Sachs.Count))
                .ToListAsync();
            return View(ds);
        }
    }

    public record DanhMucItem(int Id, string Ten, int SoSach);

    /// <summary>Số cuốn trong giỏ mượn (đọc từ Session) hiển thị trên header.</summary>
    public class GioMuonBadgeViewComponent : ViewComponent
    {
        private readonly GioMuonService _gio;
        public GioMuonBadgeViewComponent(GioMuonService gio) => _gio = gio;

        public IViewComponentResult Invoke() => View(_gio.TongSoCuon());
    }

    /// <summary>Menu trái của trang quản trị, hiển thị theo vai trò người dùng.</summary>
    public class AdminMenuViewComponent : ViewComponent
    {
        private readonly ThuVienDbContext _db;
        public AdminMenuViewComponent(ThuVienDbContext db) => _db = db;

        public async Task<IViewComponentResult> InvokeAsync()
        {
            // Số phiếu chờ duyệt hiển thị dạng badge cạnh menu "Phiếu mượn"
            ViewBag.SoPhieuChoDuyet = await _db.PhieuMuons
                .CountAsync(p => p.TrangThai == Models.Entities.TrangThaiPhieu.ChoDuyet);
            return View();
        }
    }
}
