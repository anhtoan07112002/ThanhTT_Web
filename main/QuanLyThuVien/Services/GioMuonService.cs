using System.Text.Json;

namespace QuanLyThuVien.Services
{
    /// <summary>Một dòng trong giỏ mượn (lưu trong Session).</summary>
    public class GioMuonItem
    {
        public int SachId { get; set; }
        public string MaSach { get; set; } = string.Empty;
        public string TenSach { get; set; } = string.Empty;
        public string? AnhBia { get; set; }
        public int SoLuong { get; set; } = 1;
    }

    /// <summary>
    /// Giỏ mượn sách lưu trong Session (key "GioMuon") dưới dạng JSON.
    /// Mỗi trình duyệt có một session riêng, mất khi hết hạn (20 phút không thao tác) hoặc đăng xuất.
    /// </summary>
    public class GioMuonService
    {
        public const string SessionKey = "GioMuon";
        private readonly IHttpContextAccessor _accessor;

        public GioMuonService(IHttpContextAccessor accessor) => _accessor = accessor;

        private ISession Session => _accessor.HttpContext!.Session;

        public List<GioMuonItem> LayGio()
        {
            var json = Session.GetString(SessionKey);
            return string.IsNullOrEmpty(json)
                ? new List<GioMuonItem>()
                : JsonSerializer.Deserialize<List<GioMuonItem>>(json) ?? new List<GioMuonItem>();
        }

        public void LuuGio(List<GioMuonItem> gio) =>
            Session.SetString(SessionKey, JsonSerializer.Serialize(gio));

        public int TongSoCuon() => LayGio().Sum(x => x.SoLuong);

        public void XoaGio() => Session.Remove(SessionKey);
    }
}
