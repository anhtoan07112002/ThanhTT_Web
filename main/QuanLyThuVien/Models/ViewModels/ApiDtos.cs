using System.ComponentModel.DataAnnotations;
using QuanLyThuVien.Models.Entities;

namespace QuanLyThuVien.Models.ViewModels
{
    // ===== Các DTO (Data Transfer Object) dùng cho RESTful Web API =====
    // Không trả thẳng entity ra ngoài để tránh vòng lặp tham chiếu và lộ dữ liệu nhạy cảm (ví dụ MatKhauHash).

    public record TheLoaiDto(int Id, string Ten, string? MoTa, int SoDauSach);

    public record SachDto(int Id, string MaSach, string TenSach, string TacGia, string TheLoai, string NhaXuatBan,
        int NamXuatBan, int SoTrang, decimal GiaBia, int SoLuong, int SoLuongCon, string? AnhBia, string? MoTa)
    {
        public static SachDto Tu(Sach s) => new(s.SachId, s.MaSach, s.TenSach, s.TacGia?.TenTacGia ?? "",
            s.TheLoai?.TenTheLoai ?? "", s.NhaXuatBan?.TenNhaXuatBan ?? "", s.NamXuatBan, s.SoTrang, s.GiaBia,
            s.SoLuong, s.SoLuongCon, s.AnhBia, s.MoTa);
    }

    public record TrangDto<T>(int Page, int PageSize, int TotalItems, int TotalPages, IEnumerable<T> Items);

    /// <summary>Dữ liệu tạo / cập nhật sách qua API (có kiểm tra bằng annotation).</summary>
    public class SachLuuDto
    {
        [Required, RegularExpression(@"^S\d{4}$", ErrorMessage = "MaSach có dạng S + 4 chữ số")]
        public string MaSach { get; set; } = string.Empty;

        [Required, StringLength(200, MinimumLength = 2)]
        public string TenSach { get; set; } = string.Empty;

        [Range(1, int.MaxValue)] public int TheLoaiId { get; set; }
        [Range(1, int.MaxValue)] public int TacGiaId { get; set; }
        [Range(1, int.MaxValue)] public int NhaXuatBanId { get; set; }

        [Range(1900, 3000)] public int NamXuatBan { get; set; }
        [Range(1, 10000)] public int SoTrang { get; set; }
        [Range(0, 10_000_000)] public decimal GiaBia { get; set; }
        [Range(0, 1000)] public int SoLuong { get; set; }

        [StringLength(2000)] public string? MoTa { get; set; }
    }

    public record ChiTietMuonDto([Range(1, int.MaxValue)] int SachId, [Range(1, 3)] int SoLuong);

    public class DangKyMuonDto
    {
        [Required, MinLength(1, ErrorMessage = "Phải có ít nhất 1 sách")]
        public List<ChiTietMuonDto> Sachs { get; set; } = new();

        [StringLength(500)]
        public string? GhiChu { get; set; }
    }

    public record PhieuMuonDto(int Id, string MaPhieu, string DocGia, string TrangThai, DateTime NgayDangKy,
        DateTime? NgayMuon, DateTime? HanTra, DateTime? NgayTra, decimal TienPhat, bool QuaHan,
        IEnumerable<ChiTietPhieuDto> Sachs)
    {
        public static PhieuMuonDto Tu(PhieuMuon p) => new(p.PhieuMuonId, p.MaPhieu, p.DocGia?.HoTen ?? "",
            p.TrangThai.ToString(), p.NgayDangKy, p.NgayMuon, p.HanTra, p.NgayTra, p.TienPhat, p.QuaHan,
            p.ChiTietPhieuMuons.Select(c => new ChiTietPhieuDto(c.SachId, c.Sach?.TenSach ?? "", c.SoLuong)));
    }

    public record ChiTietPhieuDto(int SachId, string TenSach, int SoLuong);

    public record TuChoiDto([StringLength(200)] string? LyDo);
}
