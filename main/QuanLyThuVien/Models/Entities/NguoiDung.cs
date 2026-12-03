using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace QuanLyThuVien.Models.Entities
{
    [Table("NguoiDung")]
    public class NguoiDung
    {
        [Key]
        public int NguoiDungId { get; set; }

        [Display(Name = "Tên đăng nhập")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [StringLength(50, MinimumLength = 4, ErrorMessage = "{0} phải từ {2} đến {1} ký tự")]
        [RegularExpression(@"^[a-zA-Z0-9_]+$", ErrorMessage = "{0} chỉ gồm chữ không dấu, số và dấu gạch dưới")]
        public string TenDangNhap { get; set; } = string.Empty;

        /// <summary>Mật khẩu đã băm (PBKDF2 - PasswordHasher), không bao giờ lưu mật khẩu gốc.</summary>
        [Required]
        [StringLength(255)]
        public string MatKhauHash { get; set; } = string.Empty;

        [Display(Name = "Họ tên")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [StringLength(100, MinimumLength = 2, ErrorMessage = "{0} phải từ {2} đến {1} ký tự")]
        public string HoTen { get; set; } = string.Empty;

        [Display(Name = "Email")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [EmailAddress(ErrorMessage = "{0} không đúng định dạng")]
        [StringLength(100)]
        public string Email { get; set; } = string.Empty;

        [Display(Name = "Điện thoại")]
        [RegularExpression(@"^0\d{9,10}$", ErrorMessage = "{0} phải bắt đầu bằng 0 và có 10-11 chữ số")]
        public string? DienThoai { get; set; }

        [Display(Name = "Địa chỉ")]
        [StringLength(255)]
        public string? DiaChi { get; set; }

        [Display(Name = "Vai trò")]
        public VaiTro VaiTro { get; set; } = VaiTro.DocGia;

        [Display(Name = "Kích hoạt")]
        public bool KichHoat { get; set; } = true;

        [Display(Name = "Ngày tạo")]
        [DisplayFormat(DataFormatString = "{0:dd/MM/yyyy}")]
        public DateTime NgayTao { get; set; } = DateTime.Now;

        /// <summary>Số lần đăng nhập sai liên tiếp (chống dò mật khẩu).</summary>
        public int SoLanDangNhapSai { get; set; }

        /// <summary>Tài khoản bị khóa tạm tới thời điểm này.</summary>
        public DateTime? KhoaDen { get; set; }

        [InverseProperty(nameof(PhieuMuon.DocGia))]
        public virtual ICollection<PhieuMuon> PhieuMuons { get; set; } = new List<PhieuMuon>();
    }
}
