using System.ComponentModel.DataAnnotations;

namespace QuanLyThuVien.Models.Entities
{
    /// <summary>Các lớp người dùng của hệ thống.</summary>
    public enum VaiTro
    {
        [Display(Name = "Quản trị viên")]
        Admin = 1,
        [Display(Name = "Thủ thư")]
        ThuThu = 2,
        [Display(Name = "Độc giả")]
        DocGia = 3
    }

    /// <summary>Vòng đời của một phiếu mượn.</summary>
    public enum TrangThaiPhieu
    {
        [Display(Name = "Chờ duyệt")]
        ChoDuyet = 0,
        [Display(Name = "Đang mượn")]
        DangMuon = 1,
        [Display(Name = "Đã trả")]
        DaTra = 2,
        [Display(Name = "Từ chối")]
        TuChoi = 3,
        [Display(Name = "Đã hủy")]
        DaHuy = 4
    }

    public static class EnumExtensions
    {
        /// <summary>Lấy tên hiển thị khai báo bằng [Display(Name=...)].</summary>
        public static string TenHienThi(this Enum value)
        {
            var member = value.GetType().GetMember(value.ToString()).FirstOrDefault();
            var attr = member?.GetCustomAttributes(typeof(DisplayAttribute), false)
                              .Cast<DisplayAttribute>().FirstOrDefault();
            return attr?.Name ?? value.ToString();
        }
    }
}
