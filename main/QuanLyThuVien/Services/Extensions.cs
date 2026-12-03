using System.Security.Claims;

namespace QuanLyThuVien.Services
{
    public static class Extensions
    {
        /// <summary>Lấy NguoiDungId của người đang đăng nhập (claim NameIdentifier).</summary>
        public static int LayNguoiDungId(this ClaimsPrincipal user) =>
            int.TryParse(user.FindFirstValue(ClaimTypes.NameIdentifier), out var id) ? id : 0;

        /// <summary>Request có phải gọi bằng AJAX (jQuery gửi header X-Requested-With).</summary>
        public static bool LaAjax(this HttpRequest request) =>
            request.Headers["X-Requested-With"] == "XMLHttpRequest";
    }
}
