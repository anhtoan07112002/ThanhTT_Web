using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc.ModelBinding.Validation;

namespace QuanLyThuVien.Validation
{
    /// <summary>
    /// Annotation tự viết: năm (năm sinh, năm xuất bản...) không được lớn hơn năm hiện tại.
    /// </summary>
    [AttributeUsage(AttributeTargets.Property)]
    public class NamKhongVuotHienTaiAttribute : ValidationAttribute, IClientModelValidator
    {
        public NamKhongVuotHienTaiAttribute()
            : base("{0} không được lớn hơn năm hiện tại") { }

        protected override ValidationResult? IsValid(object? value, ValidationContext validationContext)
        {
            if (value is int nam && nam > DateTime.Now.Year)
            {
                return new ValidationResult(FormatErrorMessage(validationContext.DisplayName));
            }
            return ValidationResult.Success;
        }

        /// <summary>Sinh thuộc tính data-val-namhientai để jQuery Validation kiểm tra ngay trên trình duyệt.</summary>
        public void AddValidation(ClientModelValidationContext context)
        {
            context.Attributes["data-val"] = "true";
            context.Attributes["data-val-namhientai"] = FormatErrorMessage(context.ModelMetadata.GetDisplayName());
            context.Attributes["data-val-namhientai-max"] = DateTime.Now.Year.ToString();
        }
    }

    /// <summary>
    /// Annotation tự viết: kiểm tra đuôi và dung lượng file upload (IFormFile).
    /// Có kiểm tra cả phía client qua jQuery Unobtrusive Validation (IClientModelValidator).
    /// </summary>
    [AttributeUsage(AttributeTargets.Property)]
    public class FileHopLeAttribute : ValidationAttribute, IClientModelValidator
    {
        public string[] DuoiChoPhep { get; }
        public int DungLuongToiDaKB { get; }

        public FileHopLeAttribute(string duoiChoPhep = ".jpg,.jpeg,.png,.gif", int dungLuongToiDaKB = 2048)
        {
            DuoiChoPhep = duoiChoPhep.Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
                                     .Select(d => d.ToLowerInvariant()).ToArray();
            DungLuongToiDaKB = dungLuongToiDaKB;
            ErrorMessage = "{0} phải có đuôi " + string.Join(" | ", DuoiChoPhep) + $" và không quá {dungLuongToiDaKB} KB";
        }

        protected override ValidationResult? IsValid(object? value, ValidationContext validationContext)
        {
            if (value is not IFormFile file) return ValidationResult.Success; // không bắt buộc upload

            var duoi = Path.GetExtension(file.FileName).ToLowerInvariant();
            if (!DuoiChoPhep.Contains(duoi) || file.Length > DungLuongToiDaKB * 1024L)
            {
                return new ValidationResult(FormatErrorMessage(validationContext.DisplayName));
            }
            return ValidationResult.Success;
        }

        public void AddValidation(ClientModelValidationContext context)
        {
            var displayName = context.ModelMetadata.GetDisplayName();
            context.Attributes["data-val"] = "true";
            context.Attributes["data-val-filehople"] = FormatErrorMessage(displayName);
            context.Attributes["data-val-filehople-extensions"] = string.Join(",", DuoiChoPhep);
            context.Attributes["data-val-filehople-maxkb"] = DungLuongToiDaKB.ToString();
        }
    }

    /// <summary>
    /// Annotation tự viết: checkbox bắt buộc phải được chọn (ví dụ: đồng ý nội quy).
    /// Kiểm tra cả server và client.
    /// </summary>
    [AttributeUsage(AttributeTargets.Property)]
    public class BatBuocChonAttribute : ValidationAttribute, IClientModelValidator
    {
        public BatBuocChonAttribute() : base("Bạn phải chọn {0}") { }

        public override bool IsValid(object? value) => value is true;

        public void AddValidation(ClientModelValidationContext context)
        {
            context.Attributes["data-val"] = "true";
            context.Attributes["data-val-batbuocchon"] = FormatErrorMessage(context.ModelMetadata.GetDisplayName());
        }
    }
}
