using System.Diagnostics;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using NguyenVanAn_123456.Models;

namespace NguyenVanAn_123456.Controllers;

public class HomeController : Controller
{
    private readonly QlhangHoaContext _db;

    public HomeController(QlhangHoaContext db) => _db = db;

    // Câu 3: danh sách hàng hóa có giá >= 100, tiêu đề là họ tên sinh viên
    public async Task<IActionResult> Index()
    {
        var hangHoa = await _db.HangHoas
            .Where(h => h.Gia >= 100)
            .OrderBy(h => h.MaHang)
            .ToListAsync();
        ViewBag.TieuDe = ThongTinSinhVien.HoTen;
        return View(hangHoa);
    }

    // Câu 4: lọc hàng hóa theo loại, trả về partial view để nạp vào main content bằng AJAX
    public async Task<IActionResult> LocTheoLoai(int id)
    {
        var loai = await _db.LoaiHangs.FindAsync(id);
        if (loai == null) return NotFound();

        var hangHoa = await _db.HangHoas
            .Where(h => h.MaLoai == id)
            .OrderBy(h => h.MaHang)
            .ToListAsync();
        ViewBag.TieuDe = $"{ThongTinSinhVien.HoTen} - {loai.TenLoai}";

        // Gọi bằng AJAX (jQuery gửi header X-Requested-With) -> chỉ trả phần main content
        if (Request.Headers.XRequestedWith == "XMLHttpRequest")
            return PartialView("NguyenVanAn_MainContent", hangHoa);

        // Mở trực tiếp đường dẫn -> trả về trang đầy đủ
        return View("Index", hangHoa);
    }

    [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
    public IActionResult Error()
    {
        return View(new ErrorViewModel { RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier });
    }
}
