using Microsoft.AspNetCore.Localization;
using Microsoft.AspNetCore.Mvc;

namespace QuanLyThuVien.Controllers
{
    /// <summary>Đổi ngôn ngữ giao diện: lưu lựa chọn vào cookie ".AspNetCore.Culture" trong 1 năm.</summary>
    public class NgonNguController : Controller
    {
        private static readonly string[] HoTro = { "vi-VN", "en-US" };

        [HttpPost]
        [ValidateAntiForgeryToken]
        public IActionResult Doi(string culture, string? returnUrl)
        {
            if (!HoTro.Contains(culture)) culture = "vi-VN";

            Response.Cookies.Append(
                CookieRequestCultureProvider.DefaultCookieName,
                CookieRequestCultureProvider.MakeCookieValue(new RequestCulture(culture)),
                new CookieOptions { Expires = DateTimeOffset.UtcNow.AddYears(1), IsEssential = true, SameSite = SameSiteMode.Lax });

            return LocalRedirect(Url.IsLocalUrl(returnUrl) ? returnUrl! : "/");
        }
    }
}
