# Bài giải Đề thi mẫu 2023 – Lập trình Web (ASP.NET Core MVC)

Đề: `docs/.../DeThiMau/DeThi_Mau_2023/DeThi_Mau_2023.pdf`. Project: `NguyenVanAn_123456/` (.NET 8, EF Core 8, SQL Server).

> Khi thi: đổi tên project/namespace thành `HoTen_MaSV` của bạn, đổi tiền tố `NguyenVanAn_` của layout/partial thành họ tên của bạn,
> và sửa họ tên trong `ThongTinSinhVien.cs` (một chỗ duy nhất).

## Chạy thử

```bash
# 1. Tạo CSDL (script gốc của đề là UTF-16 và trỏ file vào ổ D:\ -> đã chuyển thành QLHangHoa.sql)
docker cp QLHangHoa.sql btlweb-sqlserver:/tmp/QLHangHoa.sql
docker exec btlweb-sqlserver /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P 'Btl@Web2026' -C -i /tmp/QLHangHoa.sql
# 2. Chạy web
cd NguyenVanAn_123456 && dotnet run --urls http://localhost:5199
```

Trên Windows/SSMS: mở `Database_script.sql` gốc, sửa đường dẫn `D:\` cho phù hợp rồi Execute; đổi chuỗi kết nối trong `appsettings.json`.

## Đối chiếu từng câu

| Câu | Điểm | Cách làm | File |
|---|---|---|---|
| 1 | | Tạo project `dotnet new mvc -n HoTen_MaSV` | `NguyenVanAn_123456.csproj` |
| 1.1 | 1 | Tách `index.html` thành layout + partial Header / Footer / MainContent, render bằng `<partial>` và `@RenderBody()`; `_ViewStart` dùng layout mới | `Views/Shared/NguyenVanAn_Layout.cshtml`, `NguyenVanAn_Header.cshtml`, `NguyenVanAn_Footer.cshtml`, `NguyenVanAn_MainContent.cshtml` |
| 1.2 | 1 | Chép `css`, `images`, `js`, `font` vào `wwwroot/` (Core không có thư mục Content/Scripts như MVC 5); đường dẫn dùng `~/css/...` | `wwwroot/` |
| 2.1 | 1 | Database First: `dotnet ef dbcontext scaffold "<chuỗi kết nối>" Microsoft.EntityFrameworkCore.SqlServer -o Models`; đăng ký `AddDbContext` | `Models/*.cs`, `Program.cs` |
| 2.2 | 1 | ViewComponent đọc bảng LoaiHang, mục Home thay bằng họ tên SV | `ViewComponents/MenuLoaiHangViewComponent.cs`, `Views/Shared/Components/MenuLoaiHang/Default.cshtml` |
| 3 | 1 | `Where(h => h.Gia >= 100)`, tiêu đề = họ tên SV | `Controllers/HomeController.cs` (Index) |
| 4 | 2 | Link loại hàng có `data-maloai`; jQuery `$.ajax` gọi `/Home/LocTheoLoai/{id}` → action trả `PartialView` và thay nội dung `#main-content` | `NguyenVanAn_Layout.cshtml` (script), `HomeController.LocTheoLoai` |
| 5.1 | 2 | Controller GET/POST `Create`, `SelectList` loại hàng, `ValidateAntiForgeryToken`, lưu bằng `SaveChangesAsync` | `Controllers/HangHoaController.cs`, `Views/HangHoa/Create.cshtml` |
| 5.2 | 1 | Hai annotation tự viết kế thừa `ValidationAttribute` (+ `IClientModelValidator` để báo lỗi ngay trên trình duyệt), gắn qua lớp metadata vì Model sinh tự động | `Validation/KiemTraAttributes.cs`, `Models/HangHoaMetadata.cs`, `wwwroot/js/nguyenvanan-validation.js` |

## Đã kiểm thử

- Menu: `Nguyễn Văn An | Điện thoại | Máy tính | Ti vi | Tủ lạnh | Phụ kiện`; trang chủ 13 hàng có giá ≥ 100 (bỏ "Honda" giá NULL).
- Bấm "Máy tính": request có header `X-Requested-With: XMLHttpRequest`, URL không đổi, hiện 3 hàng; "Tủ lạnh" báo chưa có hàng.
- Thêm hàng: Giá `abc` → "Giá phải là số."; `50`/`6000` → "Giá phải là số và nằm trong khoảng 100 đến 5000."; ảnh `.bmp`, `.jpeg`, không đuôi → "Tên file ảnh phải có đuôi: .jpg | .png | .gif | .tiff". Kiểm tra cả khi tắt JavaScript (validate phía server). Thêm hợp lệ → quay về trang chủ, có thông báo.
- Ảnh chụp: `anh/`.

Ghi chú: dữ liệu mẫu của đề có 1 bản ghi ảnh `img_2.jpg` (chữ thường) trong khi file là `Img_2.jpg` – trên Linux ảnh này không hiện, trên Windows hiện bình thường.
