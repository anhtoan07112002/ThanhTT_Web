using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace QuanLyThuVien.Models.Entities
{
    [Table("TheLoai")]
    public class TheLoai
    {
        [Key]
        public int TheLoaiId { get; set; }

        [Display(Name = "Tên thể loại")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [StringLength(100, MinimumLength = 2, ErrorMessage = "{0} phải từ {2} đến {1} ký tự")]
        public string TenTheLoai { get; set; } = string.Empty;

        [Display(Name = "Mô tả")]
        [StringLength(500, ErrorMessage = "{0} tối đa {1} ký tự")]
        public string? MoTa { get; set; }

        public virtual ICollection<Sach> Sachs { get; set; } = new List<Sach>();
    }
}
