using System.Text.Encodings.Web;
using System.Text.Unicode;
using Microsoft.Extensions.WebEncoders;
using System.Globalization;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Localization;
using Microsoft.AspNetCore.Mvc.Razor;
using Microsoft.EntityFrameworkCore;
using Microsoft.OpenApi.Models;
using QuanLyThuVien;
using QuanLyThuVien.Models.Data;
using QuanLyThuVien.Services;

var builder = WebApplication.CreateBuilder(args);

// Razor xuất trực tiếp ký tự tiếng Việt thay vì mã hóa &#x...; (vẫn mã hóa các ký tự nguy hiểm như < > " &)
builder.Services.Configure<WebEncoderOptions>(options =>
    options.TextEncoderSettings = new TextEncoderSettings(UnicodeRanges.All));

// ---------- Quốc tế hóa (i18n): tiếng Việt (mặc định) và tiếng Anh ----------
builder.Services.AddLocalization(options => options.ResourcesPath = "Resources");
var supportedCultures = new[] { new CultureInfo("vi-VN"), new CultureInfo("en-US") };
builder.Services.Configure<RequestLocalizationOptions>(options =>
{
    options.DefaultRequestCulture = new RequestCulture("vi-VN");
    options.SupportedCultures = supportedCultures;
    options.SupportedUICultures = supportedCultures;
    // Ngôn ngữ người dùng chọn được lưu trong cookie ".AspNetCore.Culture"
    options.RequestCultureProviders = new List<IRequestCultureProvider>
    {
        new QueryStringRequestCultureProvider(),
        new CookieRequestCultureProvider()
    };
});

// ---------- MVC + View localization + DataAnnotations localization ----------
builder.Services.AddControllersWithViews(options =>
    {
        // Thông báo lỗi ràng buộc dữ liệu mặc định bằng tiếng Việt
        var m = options.ModelBindingMessageProvider;
        m.SetValueMustBeANumberAccessor(f => $"{f} phải là số");
        m.SetValueMustNotBeNullAccessor(f => $"Vui lòng nhập {f}");
        m.SetAttemptedValueIsInvalidAccessor((v, f) => $"Giá trị \"{v}\" không hợp lệ cho {f}");
        m.SetMissingBindRequiredValueAccessor(f => $"Thiếu giá trị cho {f}");
        m.SetValueIsInvalidAccessor(v => $"Giá trị \"{v}\" không hợp lệ");
        m.SetUnknownValueIsInvalidAccessor(f => $"Giá trị của {f} không hợp lệ");
        m.SetNonPropertyValueMustBeANumberAccessor(() => "Giá trị phải là số");
    })
    .AddViewLocalization(LanguageViewLocationExpanderFormat.Suffix)
    .AddDataAnnotationsLocalization(options =>
    {
        options.DataAnnotationLocalizerProvider = (type, factory) => factory.Create(typeof(SharedResource));
    });

// ---------- Entity Framework Core + SQL Server ----------
builder.Services.AddDbContext<ThuVienDbContext>(options =>
    options.UseSqlServer(builder.Configuration.GetConnectionString("ThuVienDb")));

// ---------- Session (giỏ mượn) ----------
builder.Services.AddDistributedMemoryCache();
builder.Services.AddSession(options =>
{
    options.IdleTimeout = TimeSpan.FromMinutes(20);
    options.Cookie.Name = ".ThuVien.Session";
    options.Cookie.HttpOnly = true;     // JavaScript không đọc được cookie session (chống XSS đánh cắp)
    options.Cookie.IsEssential = true;
    options.Cookie.SameSite = SameSiteMode.Lax;
});

// ---------- Xác thực bằng Cookie + phân quyền theo vai trò ----------
builder.Services.AddAuthentication(CookieAuthenticationDefaults.AuthenticationScheme)
    .AddCookie(options =>
    {
        options.Cookie.Name = ".ThuVien.Auth";
        options.Cookie.HttpOnly = true;
        options.Cookie.SameSite = SameSiteMode.Lax;
        options.LoginPath = "/TaiKhoan/DangNhap";
        options.LogoutPath = "/TaiKhoan/DangXuat";
        options.AccessDeniedPath = "/TaiKhoan/TuChoiTruyCap";
        options.ExpireTimeSpan = TimeSpan.FromHours(8);
        options.SlidingExpiration = true;
        // Với Web API: trả mã 401/403 thay vì chuyển hướng sang trang đăng nhập
        options.Events.OnRedirectToLogin = ctx =>
        {
            if (ctx.Request.Path.StartsWithSegments("/api")) ctx.Response.StatusCode = StatusCodes.Status401Unauthorized;
            else ctx.Response.Redirect(ctx.RedirectUri);
            return Task.CompletedTask;
        };
        options.Events.OnRedirectToAccessDenied = ctx =>
        {
            if (ctx.Request.Path.StartsWithSegments("/api")) ctx.Response.StatusCode = StatusCodes.Status403Forbidden;
            else ctx.Response.Redirect(ctx.RedirectUri);
            return Task.CompletedTask;
        };
    });
builder.Services.AddAuthorization(options =>
{
    options.AddPolicy("QuanLy", p => p.RequireRole("Admin", "ThuThu"));
    options.AddPolicy("ChiAdmin", p => p.RequireRole("Admin"));
});

// Header chống CSRF cho các lời gọi AJAX
builder.Services.AddAntiforgery(options => options.HeaderName = "RequestVerificationToken");

builder.Services.AddHttpContextAccessor();
builder.Services.AddScoped<PhieuMuonService>();
builder.Services.AddScoped<GioMuonService>();

// ---------- Swagger: tài liệu cho RESTful Web API ----------
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(c =>
{
    c.SwaggerDoc("v1", new OpenApiInfo
    {
        Title = "Thư viện - RESTful API",
        Version = "v1",
        Description = "Web API tra cứu sách, thể loại và quản lý phiếu mượn"
    });
    // Chỉ đưa các endpoint REST (/api/...) vào tài liệu, bỏ qua các action MVC trả về View
    c.DocInclusionPredicate((_, api) => api.RelativePath?.StartsWith("api/") == true);
});

var app = builder.Build();

// Tạo / cập nhật CSDL và dữ liệu mẫu
DbInitializer.Initialize(app.Services);

if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    app.UseHsts();
    app.UseHttpsRedirection();
}
app.UseStatusCodePagesWithReExecute("/Home/MaLoi/{0}");

// Một số HTTP header bảo mật cơ bản
app.Use(async (context, next) =>
{
    var h = context.Response.Headers;
    h["X-Content-Type-Options"] = "nosniff";
    h["X-Frame-Options"] = "SAMEORIGIN";
    h["Referrer-Policy"] = "strict-origin-when-cross-origin";
    await next();
});

app.UseStaticFiles();
app.UseRequestLocalization();
app.UseRouting();
app.UseSession();
app.UseAuthentication();
app.UseAuthorization();

app.UseSwagger();
app.UseSwaggerUI(c => c.SwaggerEndpoint("/swagger/v1/swagger.json", "Thư viện API v1"));

app.MapControllerRoute(
    name: "areas",
    pattern: "{area:exists}/{controller=Dashboard}/{action=Index}/{id?}");
app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.Run();
