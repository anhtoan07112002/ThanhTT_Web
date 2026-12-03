using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace QuanLyThuVien.Models.Entities
{
    [Table("PhieuMuon")]
    public class PhieuMuon
    {
        [Key]
        public int PhieuMuonId { get; set; }

        [Display(Name = "Mã phiếu")]
        [Required]
        [StringLength(20)]
        public string MaPhieu { get; set; } = string.Empty;

        [Display(Name = "Độc giả")]
        public int DocGiaId { get; set; }

        [Display(Name = "Thủ thư xử lý")]
        public int? ThuThuId { get; set; }

        [Display(Name = "Ngày đăng ký")]
        [DisplayFormat(DataFormatString = "{0:dd/MM/yyyy HH:mm}")]
        public DateTime NgayDangKy { get; set; } = DateTime.Now;

        [Display(Name = "Ngày mượn")]
        [DisplayFormat(DataFormatString = "{0:dd/MM/yyyy}")]
        public DateTime? NgayMuon { get; set; }

        [Display(Name = "Hạn trả")]
        [DisplayFormat(DataFormatString = "{0:dd/MM/yyyy}")]
        public DateTime? HanTra { get; set; }

        [Display(Name = "Ngày trả")]
        [DisplayFormat(DataFormatString = "{0:dd/MM/yyyy}")]
        public DateTime? NgayTra { get; set; }

        [Display(Name = "Trạng thái")]
        public TrangThaiPhieu TrangThai { get; set; } = TrangThaiPhieu.ChoDuyet;

        [Display(Name = "Tiền phạt (VNĐ)")]
        [Column(TypeName = "decimal(18,0)")]
        [Range(0, 100_000_000)]
        [DisplayFormat(DataFormatString = "{0:N0}")]
        public decimal TienPhat { get; set; }

        [Display(Name = "Ghi chú")]
        [StringLength(500)]
        public string? GhiChu { get; set; }

        [ForeignKey(nameof(DocGiaId))]
        public virtual NguoiDung? DocGia { get; set; }

        [ForeignKey(nameof(ThuThuId))]
        public virtual NguoiDung? ThuThu { get; set; }

        public virtual ICollection<ChiTietPhieuMuon> ChiTietPhieuMuons { get; set; } = new List<ChiTietPhieuMuon>();

        /// <summary>Phiếu đang mượn và đã quá hạn trả.</summary>
        [NotMapped]
        public bool QuaHan => TrangThai == TrangThaiPhieu.DangMuon && HanTra.HasValue && HanTra.Value.Date < DateTime.Today;
    }
}
