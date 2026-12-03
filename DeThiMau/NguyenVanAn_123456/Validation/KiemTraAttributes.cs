using System.ComponentModel.DataAnnotations;
using System.Globalization;
using Microsoft.AspNetCore.Mvc.ModelBinding.Validation;

namespace NguyenVanAn_123456.Validation;

// Câu 5.2: Giá phải là số và nằm trong khoảng [min, max]
[AttributeUsage(AttributeTargets.Property)]
public class KiemTraGiaAttribute : ValidationAttribute, IClientModelValidator
{
    public decimal Min { get; }
    public decimal Max { get; }

    public KiemTraGiaAttribute(double min, double max)
    {
        Min = (decimal)min;
        Max = (decimal)max;
        ErrorMessage = $"Giá phải là số và nằm trong khoảng {min} đến {max}.";
    }

    protected override ValidationResult? IsValid(object? value, ValidationContext context)
    {
        if (value == null) return ValidationResult.Success; // để [Required] xử lý trường hợp bỏ trống

        if (!decimal.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture),
                NumberStyles.Number, CultureInfo.InvariantCulture, out var gia))
            return new ValidationResult(ErrorMessage);

        return gia >= Min && gia <= Max ? ValidationResult.Success : new ValidationResult(ErrorMessage);
    }

    // Sinh thuộc tính data-val-* để kiểm tra ngay trên trình duyệt
    public void AddValidation(ClientModelValidationContext context)
    {
        context.Attributes["data-val"] = "true";
        context.Attributes["data-val-kiemtragia"] = ErrorMessage!;
        context.Attributes["data-val-kiemtragia-min"] = Min.ToString(CultureInfo.InvariantCulture);
        context.Attributes["data-val-kiemtragia-max"] = Max.ToString(CultureInfo.InvariantCulture);
        context.Attributes.Remove("data-val-number"); // dùng thông báo của annotation này thay cho thông báo mặc định
    }
}

// Câu 5.2: Tên file ảnh phải có đuôi .jpg | .png | .gif | .tiff
[AttributeUsage(AttributeTargets.Property)]
public class KiemTraDuoiAnhAttribute : ValidationAttribute, IClientModelValidator
{
    public string[] DuoiHopLe { get; }

    public KiemTraDuoiAnhAttribute(params string[] duoiHopLe)
    {
        DuoiHopLe = duoiHopLe;
        ErrorMessage = "Tên file ảnh phải có đuôi: " + string.Join(" | ", duoiHopLe);
    }

    protected override ValidationResult? IsValid(object? value, ValidationContext context)
    {
        var tenFile = value as string;
        if (string.IsNullOrWhiteSpace(tenFile)) return ValidationResult.Success;

        var duoi = Path.GetExtension(tenFile.Trim()).ToLowerInvariant();
        return DuoiHopLe.Contains(duoi) ? ValidationResult.Success : new ValidationResult(ErrorMessage);
    }

    public void AddValidation(ClientModelValidationContext context)
    {
        context.Attributes["data-val"] = "true";
        context.Attributes["data-val-kiemtraduoianh"] = ErrorMessage!;
        context.Attributes["data-val-kiemtraduoianh-duoi"] = string.Join(",", DuoiHopLe);
    }
}
