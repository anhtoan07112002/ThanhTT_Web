using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc;
using QuanLyThuVien.Models.Entities;
using QuanLyThuVien.Validation;

namespace QuanLyThuVien.Models.ViewModels
{
    /// <summary>Tham số lọc / tìm kiếm / sắp xếp / phân trang danh sách sách.</summary>
    public class SachLocVM
    {
        public string? TuKhoa { get; set; }
        public int? TheLoaiId { get; set; }
        public int? TacGiaId { get; set; }
        public bool ConSach { get; set; }
        /// <summary>moi | ten | namxb | luotmuon</summary>
        public string SapXep { get; set; } = "moi";
        public int Page { get; set; } = 1;
        public int PageSize { get; set; } = 8;
    }

    public class SachDanhSachVM
    {
        public SachLocVM Loc { get; set; } = new();
        public PagedList<Sach> KetQua { get; set; } = new();
        public string? TenTheLoai { get; set; }
    }

    public class DangNhapVM
    {
        [Display(Name = "Tên đăng nhập")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        public string TenDangNhap { get; set; } = string.Empty;

        [Display(Name = "Mật khẩu")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [DataType(DataType.Password)]
        public string MatKhau { get; set; } = string.Empty;

        [Display(Name = "Ghi nhớ đăng nhập")]
        public bool GhiNho { get; set; }

        public string? ReturnUrl { get; set; }
    }

    public class DangKyVM
    {
        [Display(Name = "Tên đăng nhập")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [StringLength(50, MinimumLength = 4, ErrorMessage = "{0} phải từ {2} đến {1} ký tự")]
        [RegularExpression(@"^[a-zA-Z0-9_]+$", ErrorMessage = "{0} chỉ gồm chữ không dấu, số và dấu gạch dưới")]
        [Remote(action: "KiemTraTenDangNhap", controller: "TaiKhoan", ErrorMessage = "Tên đăng nhập đã được sử dụng")]
        public string TenDangNhap { get; set; } = string.Empty;

        [Display(Name = "Họ tên")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [StringLength(100, MinimumLength = 2, ErrorMessage = "{0} phải từ {2} đến {1} ký tự")]
        public string HoTen { get; set; } = string.Empty;

        [Display(Name = "Email")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [EmailAddress(ErrorMessage = "{0} không đúng định dạng")]
        [Remote(action: "KiemTraEmail", controller: "TaiKhoan", ErrorMessage = "Email đã được sử dụng")]
        public string Email { get; set; } = string.Empty;

        [Display(Name = "Điện thoại")]
        [RegularExpression(@"^0\d{9,10}$", ErrorMessage = "{0} phải bắt đầu bằng 0 và có 10-11 chữ số")]
        public string? DienThoai { get; set; }

        [Display(Name = "Địa chỉ")]
        [StringLength(255)]
        public string? DiaChi { get; set; }

        [Display(Name = "Mật khẩu")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [DataType(DataType.Password)]
        [RegularExpression(@"^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$%^&*]).{6,}$",
            ErrorMessage = "{0} tối thiểu 6 ký tự, gồm chữ hoa, chữ thường, số và ký tự đặc biệt (!@#$%^&*)")]
        public string MatKhau { get; set; } = string.Empty;

        [Display(Name = "Nhập lại mật khẩu")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [DataType(DataType.Password)]
        [Compare(nameof(MatKhau), ErrorMessage = "Mật khẩu nhập lại không khớp")]
        public string XacNhanMatKhau { get; set; } = string.Empty;

        [Display(Name = "Tôi đồng ý với nội quy thư viện")]
        [BatBuocChon(ErrorMessage = "Bạn phải đồng ý với nội quy thư viện")]
        public bool DongYNoiQuy { get; set; }
    }

    public class HoSoVM
    {
        [Display(Name = "Tên đăng nhập")]
        public string TenDangNhap { get; set; } = string.Empty;

        [Display(Name = "Họ tên")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [StringLength(100, MinimumLength = 2, ErrorMessage = "{0} phải từ {2} đến {1} ký tự")]
        public string HoTen { get; set; } = string.Empty;

        [Display(Name = "Email")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [EmailAddress(ErrorMessage = "{0} không đúng định dạng")]
        public string Email { get; set; } = string.Empty;

        [Display(Name = "Điện thoại")]
        [RegularExpression(@"^0\d{9,10}$", ErrorMessage = "{0} phải bắt đầu bằng 0 và có 10-11 chữ số")]
        public string? DienThoai { get; set; }

        [Display(Name = "Địa chỉ")]
        [StringLength(255)]
        public string? DiaChi { get; set; }
    }

    public class DoiMatKhauVM
    {
        [Display(Name = "Mật khẩu hiện tại")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [DataType(DataType.Password)]
        public string MatKhauCu { get; set; } = string.Empty;

        [Display(Name = "Mật khẩu mới")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [DataType(DataType.Password)]
        [RegularExpression(@"^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$%^&*]).{6,}$",
            ErrorMessage = "{0} tối thiểu 6 ký tự, gồm chữ hoa, chữ thường, số và ký tự đặc biệt (!@#$%^&*)")]
        public string MatKhauMoi { get; set; } = string.Empty;

        [Display(Name = "Nhập lại mật khẩu mới")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [DataType(DataType.Password)]
        [Compare(nameof(MatKhauMoi), ErrorMessage = "Mật khẩu nhập lại không khớp")]
        public string XacNhanMatKhau { get; set; } = string.Empty;
    }

    /// <summary>Form thêm/sửa sách trong trang quản trị (kèm upload ảnh bìa).</summary>
    public class SachFormVM
    {
        public Sach Sach { get; set; } = new();

        [Display(Name = "Ảnh bìa")]
        [FileHopLe(".jpg,.jpeg,.png,.gif", 2048)]
        public IFormFile? FileAnhBia { get; set; }
    }

    /// <summary>Form tạo/sửa tài khoản trong trang quản trị.</summary>
    public class NguoiDungFormVM
    {
        public int NguoiDungId { get; set; }

        [Display(Name = "Tên đăng nhập")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [StringLength(50, MinimumLength = 4, ErrorMessage = "{0} phải từ {2} đến {1} ký tự")]
        [RegularExpression(@"^[a-zA-Z0-9_]+$", ErrorMessage = "{0} chỉ gồm chữ không dấu, số và dấu gạch dưới")]
        public string TenDangNhap { get; set; } = string.Empty;

        [Display(Name = "Họ tên")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [StringLength(100, MinimumLength = 2, ErrorMessage = "{0} phải từ {2} đến {1} ký tự")]
        public string HoTen { get; set; } = string.Empty;

        [Display(Name = "Email")]
        [Required(ErrorMessage = "Vui lòng nhập {0}")]
        [EmailAddress(ErrorMessage = "{0} không đúng định dạng")]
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

        [Display(Name = "Mật khẩu (để trống nếu không đổi)")]
        [DataType(DataType.Password)]
        [RegularExpression(@"^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$%^&*]).{6,}$",
            ErrorMessage = "Mật khẩu tối thiểu 6 ký tự, gồm chữ hoa, chữ thường, số và ký tự đặc biệt")]
        public string? MatKhau { get; set; }
    }

    public class DashboardVM
    {
        public int TongDauSach { get; set; }
        public int TongBanSach { get; set; }
        public int SoDocGia { get; set; }
        public int PhieuChoDuyet { get; set; }
        public int PhieuDangMuon { get; set; }
        public int PhieuQuaHan { get; set; }
        public decimal TongTienPhat { get; set; }
        public List<(string TenSach, int LuotMuon)> TopSach { get; set; } = new();
        public List<(string TheLoai, int SoDauSach)> SachTheoTheLoai { get; set; } = new();
        public List<PhieuMuon> PhieuMoiNhat { get; set; } = new();
    }
}
