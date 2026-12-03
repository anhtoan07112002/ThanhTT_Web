using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using NguyenVanAn_123456.Models;

namespace NguyenVanAn_123456.Controllers;

// Câu 5.1: thêm hàng hóa mới
public class HangHoaController : Controller
{
    private readonly QlhangHoaContext _db;

    public HangHoaController(QlhangHoaContext db) => _db = db;

    [HttpGet]
    public IActionResult Create()
    {
        TaoDanhSachLoai();
        return View(new HangHoa());
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Create([Bind("MaLoai,TenHang,Gia,Anh")] HangHoa hangHoa)
    {
        // Thuộc tính điều hướng không nhập từ form
        ModelState.Remove(nameof(HangHoa.MaLoaiNavigation));

        if (!ModelState.IsValid)
        {
            TaoDanhSachLoai(hangHoa.MaLoai);
            return View(hangHoa);
        }

        hangHoa.Anh = hangHoa.Anh?.Trim();
        _db.HangHoas.Add(hangHoa);
        await _db.SaveChangesAsync();
        TempData["ThongBao"] = $"Đã thêm hàng hóa \"{hangHoa.TenHang}\".";
        return RedirectToAction("Index", "Home");
    }

    private void TaoDanhSachLoai(int? chon = null)
    {
        ViewBag.MaLoai = new SelectList(_db.LoaiHangs.OrderBy(l => l.MaLoai).ToList(), "MaLoai", "TenLoai", chon);
    }
}
