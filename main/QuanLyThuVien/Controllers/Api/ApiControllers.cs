using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Models.ViewModels;
using QuanLyThuVien.Services;

namespace QuanLyThuVien.Controllers.Api
{
    /// <summary>RESTful API cho tài nguyên Thể loại (chỉ đọc).</summary>
    [ApiController]
    [Route("api/theloai")]
    [Produces("application/json")]
    public class TheLoaiApiController : ControllerBase
    {
        private readonly ThuVienDbContext _db;
        public TheLoaiApiController(ThuVienDbContext db) => _db = db;

        [HttpGet]
        public async Task<ActionResult<IEnumerable<TheLoaiDto>>> GetAll() =>
            Ok(await _db.TheLoais.OrderBy(t => t.TenTheLoai)
                .Select(t => new TheLoaiDto(t.TheLoaiId, t.TenTheLoai, t.MoTa, t.Sachs.Count)).ToListAsync());

        [HttpGet("{id:int}/sach")]
        public async Task<ActionResult<IEnumerable<SachDto>>> GetSach(int id)
        {
            if (!await _db.TheLoais.AnyAsync(t => t.TheLoaiId == id)) return NotFound(new { message = "Không tìm thấy thể loại" });
            var ds = await _db.Sachs.Include(s => s.TacGia).Include(s => s.TheLoai).Include(s => s.NhaXuatBan)
                .Where(s => s.TheLoaiId == id).OrderBy(s => s.TenSach).ToListAsync();
            return Ok(ds.Select(SachDto.Tu));
        }
    }

    /// <summary>
    /// RESTful API cho tài nguyên Phiếu mượn.
    /// GET  /api/phieumuon               - danh sách (Admin, Thủ thư)
    /// GET  /api/phieumuon/cua-toi       - phiếu của độc giả đang đăng nhập
    /// GET  /api/phieumuon/{id}          - chi tiết (chủ phiếu hoặc quản lý)
    /// POST /api/phieumuon               - độc giả đăng ký mượn
    /// PUT  /api/phieumuon/{id}/duyet    - thủ thư duyệt
    /// PUT  /api/phieumuon/{id}/tu-choi  - thủ thư từ chối
    /// PUT  /api/phieumuon/{id}/tra-sach - thủ thư ghi nhận trả
    /// PUT  /api/phieumuon/{id}/huy      - độc giả hủy phiếu chờ duyệt
    /// </summary>
    [ApiController]
    [Route("api/phieumuon")]
    [Produces("application/json")]
    [Authorize]
    public class PhieuMuonApiController : ControllerBase
    {
        private readonly ThuVienDbContext _db;
        private readonly PhieuMuonService _service;

        public PhieuMuonApiController(ThuVienDbContext db, PhieuMuonService service)
        {
            _db = db;
            _service = service;
        }

        [HttpGet]
        [Authorize(Policy = "QuanLy")]
        public async Task<ActionResult<TrangDto<PhieuMuonDto>>> GetAll([FromQuery] TrangThaiPhieu? trangThai,
            [FromQuery] int page = 1, [FromQuery] int pageSize = 10)
        {
            var q = TruyVan();
            if (trangThai.HasValue) q = q.Where(p => p.TrangThai == trangThai);
            var trang = await PagedList<PhieuMuon>.CreateAsync(q.OrderByDescending(p => p.NgayDangKy), page, pageSize);
            return Ok(new TrangDto<PhieuMuonDto>(trang.Page, trang.PageSize, trang.TotalItems, trang.TotalPages,
                trang.Items.Select(PhieuMuonDto.Tu)));
        }

        [HttpGet("cua-toi")]
        [Authorize(Roles = "DocGia")]
        public async Task<ActionResult<IEnumerable<PhieuMuonDto>>> GetCuaToi()
        {
            int id = User.LayNguoiDungId();
            var ds = await TruyVan().Where(p => p.DocGiaId == id).OrderByDescending(p => p.NgayDangKy).ToListAsync();
            return Ok(ds.Select(PhieuMuonDto.Tu));
        }

        [HttpGet("{id:int}")]
        public async Task<ActionResult<PhieuMuonDto>> GetById(int id)
        {
            var p = await TruyVan().FirstOrDefaultAsync(x => x.PhieuMuonId == id);
            if (p == null) return NotFound(new { message = "Không tìm thấy phiếu mượn" });
            bool laQuanLy = User.IsInRole("Admin") || User.IsInRole("ThuThu");
            if (!laQuanLy && p.DocGiaId != User.LayNguoiDungId()) return Forbid();
            return Ok(PhieuMuonDto.Tu(p));
        }

        [HttpPost]
        [Authorize(Roles = "DocGia")]
        public async Task<ActionResult<PhieuMuonDto>> DangKy([FromBody] DangKyMuonDto dto)
        {
            var ds = dto.Sachs.GroupBy(x => x.SachId).Select(g => (g.Key, g.Sum(x => x.SoLuong))).ToList();
            var kq = await _service.DangKyMuonAsync(User.LayNguoiDungId(), ds, dto.GhiChu);
            if (!kq.ThanhCong) return BadRequest(new { message = kq.ThongBao });
            var p = await TruyVan().FirstAsync(x => x.PhieuMuonId == kq.Phieu!.PhieuMuonId);
            return CreatedAtAction(nameof(GetById), new { id = p.PhieuMuonId }, PhieuMuonDto.Tu(p));
        }

        [HttpPut("{id:int}/duyet")]
        [Authorize(Policy = "QuanLy")]
        public async Task<IActionResult> Duyet(int id) => TraKetQua(await _service.DuyetAsync(id, User.LayNguoiDungId()));

        [HttpPut("{id:int}/tu-choi")]
        [Authorize(Policy = "QuanLy")]
        public async Task<IActionResult> TuChoi(int id, [FromBody] TuChoiDto? dto) =>
            TraKetQua(await _service.TuChoiAsync(id, User.LayNguoiDungId(), dto?.LyDo));

        [HttpPut("{id:int}/tra-sach")]
        [Authorize(Policy = "QuanLy")]
        public async Task<IActionResult> TraSach(int id) => TraKetQua(await _service.TraSachAsync(id, User.LayNguoiDungId()));

        [HttpPut("{id:int}/huy")]
        [Authorize(Roles = "DocGia")]
        public async Task<IActionResult> Huy(int id) => TraKetQua(await _service.HuyAsync(id, User.LayNguoiDungId()));

        private IQueryable<PhieuMuon> TruyVan() =>
            _db.PhieuMuons.Include(p => p.DocGia).Include(p => p.ChiTietPhieuMuons).ThenInclude(c => c.Sach);

        private IActionResult TraKetQua(KetQua kq) =>
            kq.ThanhCong
                ? Ok(new { message = kq.ThongBao, phieu = kq.Phieu == null ? null : new { kq.Phieu.PhieuMuonId, kq.Phieu.MaPhieu, TrangThai = kq.Phieu.TrangThai.ToString(), kq.Phieu.TienPhat } })
                : BadRequest(new { message = kq.ThongBao });
    }
}
