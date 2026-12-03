# Hệ thống Quản lý Thư viện – Bài tập lớn Lập trình Web

ASP.NET Core MVC (.NET 8) · Entity Framework Core 8 (Code First) · SQL Server · Bootstrap 5 · jQuery

## 1. Cấu trúc thư mục

```
main/
├── QuanLyThuVien.sln
├── QuanLyThuVien/                 # Mã nguồn ứng dụng
│   ├── Areas/Admin/               # Khu quản trị (template SB Admin)
│   ├── Controllers/               # Controller phía độc giả + Api/ (RESTful API)
│   ├── Models/Entities|Data|ViewModels
│   ├── Services/                  # Nghiệp vụ mượn/trả, giỏ mượn (Session)
│   ├── Validation/                # Annotation tự viết
│   ├── ViewComponents/  Views/  Resources/ (đa ngôn ngữ)  wwwroot/
│   └── appsettings.json           # Chuỗi kết nối "ThuVienDb"
└── Database/QuanLyThuVien_schema_data.sql   # Script tạo CSDL + dữ liệu mẫu
```

## 2. Yêu cầu cài đặt

| Thành phần | Phiên bản |
|---|---|
| .NET SDK | 8.0 trở lên (`dotnet --version`) |
| SQL Server | 2019/2022 (Express, Developer hoặc Docker) |
| IDE (tùy chọn) | Visual Studio 2022 17.8+ / VS Code / Rider |

## 3. Chuẩn bị cơ sở dữ liệu (chọn 1 trong 2 cách)

**Cách A – để ứng dụng tự tạo (khuyến nghị).** Ở lần chạy đầu, `DbInitializer` gọi `Database.Migrate()` để tạo CSDL `QuanLyThuVien`, nạp dữ liệu mẫu và 6 phiếu mượn mẫu. Bạn chỉ cần sửa chuỗi kết nối (mục 4).

**Cách B – chạy script SQL.** Mở `Database/QuanLyThuVien_schema_data.sql` trong SSMS hoặc Azure Data Studio rồi Execute. Cũng có thể chạy bằng dòng lệnh:

```bash
sqlcmd -S localhost -U sa -P "<mật khẩu>" -C -i Database/QuanLyThuVien_schema_data.sql
```

Nếu chưa có SQL Server, có thể chạy bằng Docker:

```bash
docker run -d --name btlweb-sqlserver -e ACCEPT_EULA=Y -e MSSQL_SA_PASSWORD='Btl@Web2026' \
  -p 127.0.0.1:14330:1433 mcr.microsoft.com/mssql/server:2022-latest
```

## 4. Cấu hình chuỗi kết nối

Sửa `QuanLyThuVien/appsettings.json` → `ConnectionStrings:ThuVienDb`:

```jsonc
// Docker như trên (mặc định của project)
"Server=localhost,14330;Database=QuanLyThuVien;User ID=sa;Password=Btl@Web2026;TrustServerCertificate=True;MultipleActiveResultSets=true"
// SQL Server Express trên Windows, đăng nhập Windows
"Server=.\\SQLEXPRESS;Database=QuanLyThuVien;Trusted_Connection=True;TrustServerCertificate=True;MultipleActiveResultSets=true"
```

## 5. Chạy ứng dụng

```bash
cd QuanLyThuVien
dotnet restore
dotnet run --launch-profile http        # http://localhost:5141
```

Với Visual Studio: mở `QuanLyThuVien.sln` rồi nhấn F5.

| Địa chỉ | Nội dung |
|---|---|
| http://localhost:5141 | Trang độc giả |
| http://localhost:5141/Admin | Khu quản trị (Thủ thư / Admin) |
| http://localhost:5141/swagger | Tài liệu và thử RESTful API |

## 6. Tài khoản dùng thử

| Vai trò | Tên đăng nhập | Mật khẩu |
|---|---|---|
| Admin | `admin` | `Admin@123` |
| Thủ thư | `thuthu` | `ThuThu@123` |
| Độc giả | `docgia1`, `docgia2`, `docgia3` | `DocGia@123` |

`docgia3` có sẵn một phiếu quá hạn, dùng để thử quy định "không được mượn thêm khi đang có phiếu quá hạn".

## 7. (Tùy chọn) Tạo lại migration / script

```bash
dotnet tool restore
dotnet ef migrations script --idempotent -p QuanLyThuVien -o Database/QuanLyThuVien_schema_data.sql
```

Nếu tạo lại script theo cách này, cần thêm lại khối `CREATE DATABASE` / `USE` ở đầu file.
