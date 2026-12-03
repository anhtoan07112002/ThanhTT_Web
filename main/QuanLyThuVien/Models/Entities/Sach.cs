using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using QuanLyThuVien.Validation;

namespace QuanLyThuVien.Models.Entities
{
    [Table("Sach")]
    public class Sach
    {
        [Key]
        public int SachId { get; set; }

        [Display(Name = "Mã sách")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [RegularExpression(@"^S\d{4}$", ErrorMessage = "{0} có dạng S + 4 chữ số, ví dụ S0001")]
        [StringLength(5)]
        public string MaSach { get; set; } = string.Empty;

        [Display(Name = "Tên sách")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [StringLength(200, MinimumLength = 2, ErrorMessage = "{0} phải từ {2} đến {1} ký tự")]
        public string TenSach { get; set; } = string.Empty;

        [Display(Name = "Thể loại")]
        [Required(ErrorMessage = "Vui lòng chọn {0}")]
        public int TheLoaiId { get; set; }

        [Display(Name = "Tác giả")]
        [Required(ErrorMessage = "Vui lòng chọn {0}")]
        public int TacGiaId { get; set; }

        [Display(Name = "Nhà xuất bản")]
        [Required(ErrorMessage = "Vui lòng chọn {0}")]
        public int NhaXuatBanId { get; set; }

        [Display(Name = "Năm xuất bản")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [Range(1900, 3000, ErrorMessage = "{0} phải từ năm {1} trở đi")]
        [NamKhongVuotHienTai]
        public int NamXuatBan { get; set; }

        [Display(Name = "Số trang")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [Range(1, 10000, ErrorMessage = "{0} phải trong khoảng {1} - {2}")]
        public int SoTrang { get; set; }

        [Display(Name = "Giá bìa (VNĐ)")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [Range(0, 10_000_000, ErrorMessage = "{0} phải trong khoảng {1} - {2}")]
        [Column(TypeName = "decimal(18,0)")]
        [DisplayFormat(DataFormatString = "{0:N0}")]
        public decimal GiaBia { get; set; }

        [Display(Name = "Tổng số bản")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [Range(0, 1000, ErrorMessage = "{0} phải trong khoảng {1} - {2}")]
        public int SoLuong { get; set; }

        [Display(Name = "Số bản còn")]
        [Range(0, 1000, ErrorMessage = "{0} phải trong khoảng {1} - {2}")]
        public int SoLuongCon { get; set; }

        [Display(Name = "Ảnh bìa")]
        [StringLength(255)]
        public string? AnhBia { get; set; }

        [Display(Name = "Mô tả")]
        [StringLength(2000)]
        public string? MoTa { get; set; }

        [Display(Name = "Ngày nhập")]
        [DataType(DataType.Date)]
        [DisplayFormat(DataFormatString = "{0:dd/MM/yyyy}")]
        public DateTime NgayNhap { get; set; } = DateTime.Today;

        public virtual TheLoai? TheLoai { get; set; }
        public virtual TacGia? TacGia { get; set; }
        public virtual NhaXuatBan? NhaXuatBan { get; set; }
        public virtual ICollection<ChiTietPhieuMuon> ChiTietPhieuMuons { get; set; } = new List<ChiTietPhieuMuon>();
    }
}
