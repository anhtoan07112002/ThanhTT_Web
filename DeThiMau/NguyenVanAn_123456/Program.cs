using System.Text.Encodings.Web;
using System.Text.Unicode;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using NguyenVanAn_123456.Models;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddControllersWithViews(o =>
{
    // Thông báo lỗi model binding bằng tiếng Việt (ví dụ nhập chữ vào ô Giá)
    var m = o.ModelBindingMessageProvider;
    m.SetAttemptedValueIsInvalidAccessor((v, f) => $"{f} phải là số.");
    m.SetValueMustBeANumberAccessor(f => $"{f} phải là số.");
    m.SetValueMustNotBeNullAccessor(f => $"Vui lòng nhập {f}.");
});

// Giữ nguyên ký tự tiếng Việt trong HTML (không chuyển thành &#x...;)
builder.Services.Configure<Microsoft.Extensions.WebEncoders.WebEncoderOptions>(o =>
    o.TextEncoderSettings = new TextEncoderSettings(UnicodeRanges.All));

// Đăng ký DbContext sinh từ CSDL QLHangHoa (câu 2.1)
builder.Services.AddDbContext<QlhangHoaContext>(o =>
    o.UseSqlServer(builder.Configuration.GetConnectionString("QLHangHoa")));

var app = builder.Build();

if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    app.UseHsts();
}

app.UseStaticFiles();
app.UseRouting();
app.UseAuthorization();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.Run();
