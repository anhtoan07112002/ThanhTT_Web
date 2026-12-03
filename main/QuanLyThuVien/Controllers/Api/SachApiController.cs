using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Models.ViewModels;

namespace QuanLyThuVien.Controllers.Api
{
    /// <summary>
    /// RESTful API cho tài nguyên Sách.
    /// GET    /api/sach          - danh sách (lọc, tìm kiếm, phân trang)
    /// GET    /api/sach/{id}     - chi tiết
    /// POST   /api/sach          - thêm mới   (Admin, Thủ thư)
    /// PUT    /api/sach/{id}     - cập nhật   (Admin, Thủ thư)
    /// DELETE /api/sach/{id}     - xóa        (Admin, Thủ thư)
    /// </summary>
    [ApiController]
    [Route("api/sach")]
    [Produces("application/json")]
    public class SachApiController : ControllerBase
    {
        private readonly ThuVienDbContext _db;
        public SachApiController(ThuVienDbContext db) => _db = db;

        [HttpGet]
        [ProducesResponseType(typeof(TrangDto<SachDto>), StatusCodes.Status200OK)]
        public async Task<ActionResult<TrangDto<SachDto>>> GetAll([FromQuery] string? tuKhoa, [FromQuery] int? theLoaiId,
            [FromQuery] int? tacGiaId, [FromQuery] bool conSach = false, [FromQuery] string sapXep = "moi",
            [FromQuery] int page = 1, [FromQuery] int pageSize = 10)
        {
            var loc = new SachLocVM { TuKhoa = tuKhoa, TheLoaiId = theLoaiId, TacGiaId = tacGiaId, ConSach = conSach, SapXep = sapXep };
            var trang = await PagedList<Sach>.CreateAsync(SachController.TaoTruyVan(_db, loc), page, pageSize);
            return Ok(new TrangDto<SachDto>(trang.Page, trang.PageSize, trang.TotalItems, trang.TotalPages,
                trang.Items.Select(SachDto.Tu)));
        }

        [HttpGet("{id:int}")]
        [ProducesResponseType(typeof(SachDto), StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status404NotFound)]
        public async Task<ActionResult<SachDto>> GetById(int id)
        {
            var s = await TruyVanDayDu().FirstOrDefaultAsync(x => x.SachId == id);
            return s == null ? NotFound(new { message = "Không tìm thấy sách" }) : Ok(SachDto.Tu(s));
        }

        [HttpPost]
        [Authorize(Policy = "QuanLy")]
        [ProducesResponseType(typeof(SachDto), StatusCodes.Status201Created)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        [ProducesResponseType(StatusCodes.Status409Conflict)]
        public async Task<ActionResult<SachDto>> Create([FromBody] SachLuuDto dto)
        {
            // [ApiController] tự trả 400 khi dữ liệu vi phạm annotation
            if (await _db.Sachs.AnyAsync(s => s.MaSach == dto.MaSach))
                return Conflict(new { message = "Mã sách đã tồn tại" });
            var loi = await KiemTraKhoaNgoaiAsync(dto);
            if (loi != null) return BadRequest(new { message = loi });

            var s = new Sach { NgayNhap = DateTime.Today };
            GanGiaTri(s, dto);
            s.SoLuongCon = dto.SoLuong;
            _db.Sachs.Add(s);
            await _db.SaveChangesAsync();

            var moi = await TruyVanDayDu().FirstAsync(x => x.SachId == s.SachId);
            return CreatedAtAction(nameof(GetById), new { id = s.SachId }, SachDto.Tu(moi));
        }

        [HttpPut("{id:int}")]
        [Authorize(Policy = "QuanLy")]
        [ProducesResponseType(StatusCodes.Status204NoContent)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        [ProducesResponseType(StatusCodes.Status404NotFound)]
        public async Task<IActionResult> Update(int id, [FromBody] SachLuuDto dto)
        {
            var s = await _db.Sachs.FindAsync(id);
            if (s == null) return NotFound(new { message = "Không tìm thấy sách" });
            if (await _db.Sachs.AnyAsync(x => x.MaSach == dto.MaSach && x.SachId != id))
                return Conflict(new { message = "Mã sách đã tồn tại" });
            var loi = await KiemTraKhoaNgoaiAsync(dto);
            if (loi != null) return BadRequest(new { message = loi });

            int dangMuon = s.SoLuong - s.SoLuongCon;
            if (dto.SoLuong < dangMuon)
                return BadRequest(new { message = $"Tổng số bản không được nhỏ hơn số bản đang cho mượn ({dangMuon})" });

            GanGiaTri(s, dto);
            s.SoLuongCon = dto.SoLuong - dangMuon;
            await _db.SaveChangesAsync();
            return NoContent();
        }

        [HttpDelete("{id:int}")]
        [Authorize(Policy = "QuanLy")]
        [ProducesResponseType(StatusCodes.Status204NoContent)]
        [ProducesResponseType(StatusCodes.Status404NotFound)]
        [ProducesResponseType(StatusCodes.Status409Conflict)]
        public async Task<IActionResult> Delete(int id)
        {
            var s = await _db.Sachs.Include(x => x.ChiTietPhieuMuons).FirstOrDefaultAsync(x => x.SachId == id);
            if (s == null) return NotFound(new { message = "Không tìm thấy sách" });
            if (s.ChiTietPhieuMuons.Any()) return Conflict(new { message = "Sách đã có lịch sử mượn, không thể xóa" });
            _db.Sachs.Remove(s);
            await _db.SaveChangesAsync();
            return NoContent();
        }

        private IQueryable<Sach> TruyVanDayDu() =>
            _db.Sachs.Include(s => s.TacGia).Include(s => s.TheLoai).Include(s => s.NhaXuatBan);

        private async Task<string?> KiemTraKhoaNgoaiAsync(SachLuuDto dto)
        {
            if (!await _db.TheLoais.AnyAsync(t => t.TheLoaiId == dto.TheLoaiId)) return "TheLoaiId không tồn tại";
            if (!await _db.TacGias.AnyAsync(t => t.TacGiaId == dto.TacGiaId)) return "TacGiaId không tồn tại";
            if (!await _db.NhaXuatBans.AnyAsync(n => n.NhaXuatBanId == dto.NhaXuatBanId)) return "NhaXuatBanId không tồn tại";
            if (dto.NamXuatBan > DateTime.Now.Year) return "Năm xuất bản không được lớn hơn năm hiện tại";
            return null;
        }

        private static void GanGiaTri(Sach s, SachLuuDto dto)
        {
            s.MaSach = dto.MaSach;
            s.TenSach = dto.TenSach;
            s.TheLoaiId = dto.TheLoaiId;
            s.TacGiaId = dto.TacGiaId;
            s.NhaXuatBanId = dto.NhaXuatBanId;
            s.NamXuatBan = dto.NamXuatBan;
            s.SoTrang = dto.SoTrang;
            s.GiaBia = dto.GiaBia;
            s.SoLuong = dto.SoLuong;
            s.MoTa = dto.MoTa;
        }
    }
}
