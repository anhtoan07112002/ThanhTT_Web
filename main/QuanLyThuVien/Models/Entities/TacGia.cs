using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using QuanLyThuVien.Validation;

namespace QuanLyThuVien.Models.Entities
{
    [Table("TacGia")]
    public class TacGia
    {
        [Key]
        public int TacGiaId { get; set; }

        [Display(Name = "Tên tác giả")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [StringLength(100, MinimumLength = 2, ErrorMessage = "{0} phải từ {2} đến {1} ký tự")]
        public string TenTacGia { get; set; } = string.Empty;

        [Display(Name = "Năm sinh")]
        [Range(1000, 3000, ErrorMessage = "{0} không hợp lệ")]
        [NamKhongVuotHienTai]
        public int? NamSinh { get; set; }

        [Display(Name = "Quốc tịch")]
        [StringLength(50)]
        public string? QuocTich { get; set; }

        [Display(Name = "Tiểu sử")]
        [StringLength(1000)]
        public string? TieuSu { get; set; }

        public virtual ICollection<Sach> Sachs { get; set; } = new List<Sach>();
    }
}
