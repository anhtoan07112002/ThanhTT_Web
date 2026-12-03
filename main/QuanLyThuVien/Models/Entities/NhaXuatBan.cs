using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace QuanLyThuVien.Models.Entities
{
    [Table("NhaXuatBan")]
    public class NhaXuatBan
    {
        [Key]
        public int NhaXuatBanId { get; set; }

        [Display(Name = "Tên nhà xuất bản")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [StringLength(150, MinimumLength = 2, ErrorMessage = "{0} phải từ {2} đến {1} ký tự")]
        public string TenNhaXuatBan { get; set; } = string.Empty;

        [Display(Name = "Địa chỉ")]
        [StringLength(255)]
        public string? DiaChi { get; set; }

        [Display(Name = "Điện thoại")]
        [RegularExpression(@"^0\d{9,10}$", ErrorMessage = "{0} phải bắt đầu bằng 0 và có 10-11 chữ số")]
        public string? DienThoai { get; set; }

        [Display(Name = "Email")]
        [EmailAddress(ErrorMessage = "{0} không đúng định dạng")]
        [StringLength(100)]
        public string? Email { get; set; }

        public virtual ICollection<Sach> Sachs { get; set; } = new List<Sach>();
    }
}
