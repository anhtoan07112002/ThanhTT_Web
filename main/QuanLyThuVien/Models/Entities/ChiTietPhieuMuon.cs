using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace QuanLyThuVien.Models.Entities
{
    [Table("ChiTietPhieuMuon")]
    public class ChiTietPhieuMuon
    {
        public int PhieuMuonId { get; set; }

        public int SachId { get; set; }

        [Display(Name = "Số lượng")]
        [Range(1, 3, ErrorMessage = "Mỗi đầu sách được mượn tối đa {2} bản")]
        public int SoLuong { get; set; } = 1;

        public virtual PhieuMuon? PhieuMuon { get; set; }
        public virtual Sach? Sach { get; set; }
    }
}
