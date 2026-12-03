using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc;
using NguyenVanAn_123456.Validation;

namespace NguyenVanAn_123456.Models;

// Model HangHoa được sinh tự động từ CSDL (có thể bị ghi đè khi scaffold lại),
// nên các annotation validate được khai báo ở lớp metadata riêng.
[ModelMetadataType(typeof(HangHoaMetadata))]
public partial class HangHoa
{
}

public class HangHoaMetadata
{
    [Display(Name = "Loại hàng")]
    [Required(ErrorMessage = "Vui lòng chọn loại hàng.")]
    public int MaLoai { get; set; }

    [Display(Name = "Tên hàng")]
    [Required(ErrorMessage = "Vui lòng nhập tên hàng.")]
    [StringLength(50, ErrorMessage = "Tên hàng tối đa 50 ký tự.")]
    public string TenHang { get; set; } = null!;

    [Display(Name = "Giá")]
    [Required(ErrorMessage = "Vui lòng nhập giá.")]
    [KiemTraGia(100, 5000)]
    public decimal? Gia { get; set; }

    [Display(Name = "Ảnh")]
    [Required(ErrorMessage = "Vui lòng nhập tên file ảnh.")]
    [StringLength(100)]
    [KiemTraDuoiAnh(".jpg", ".png", ".gif", ".tiff")]
    public string? Anh { get; set; }
}
