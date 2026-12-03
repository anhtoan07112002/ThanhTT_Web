using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using NguyenVanAn_123456.Models;

namespace NguyenVanAn_123456.ViewComponents;

// Câu 2.2: lấy danh sách LoaiHang để hiển thị trên thanh điều hướng
public class MenuLoaiHangViewComponent : ViewComponent
{
    private readonly QlhangHoaContext _db;

    public MenuLoaiHangViewComponent(QlhangHoaContext db) => _db = db;

    public async Task<IViewComponentResult> InvokeAsync()
    {
        var loaiHang = await _db.LoaiHangs.OrderBy(l => l.MaLoai).ToListAsync();
        return View(loaiHang);
    }
}
