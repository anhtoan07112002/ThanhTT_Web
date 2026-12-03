using Microsoft.EntityFrameworkCore;
using QuanLyThuVien.Models.Entities;

namespace QuanLyThuVien.Models.Data
{
    public class ThuVienDbContext : DbContext
    {
        public ThuVienDbContext(DbContextOptions<ThuVienDbContext> options) : base(options) { }

        public DbSet<TheLoai> TheLoais { get; set; }
        public DbSet<TacGia> TacGias { get; set; }
        public DbSet<NhaXuatBan> NhaXuatBans { get; set; }
        public DbSet<Sach> Sachs { get; set; }
        public DbSet<NguoiDung> NguoiDungs { get; set; }
        public DbSet<PhieuMuon> PhieuMuons { get; set; }
        public DbSet<ChiTietPhieuMuon> ChiTietPhieuMuons { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            // ---- Ràng buộc duy nhất (UNIQUE) ----
            modelBuilder.Entity<TheLoai>().HasIndex(t => t.TenTheLoai).IsUnique();
            modelBuilder.Entity<Sach>().HasIndex(s => s.MaSach).IsUnique();
            modelBuilder.Entity<NguoiDung>().HasIndex(n => n.TenDangNhap).IsUnique();
            modelBuilder.Entity<NguoiDung>().HasIndex(n => n.Email).IsUnique();
            modelBuilder.Entity<PhieuMuon>().HasIndex(p => p.MaPhieu).IsUnique();

            // ---- Ràng buộc CHECK ----
            modelBuilder.Entity<Sach>().ToTable(t =>
            {
                t.HasCheckConstraint("CK_Sach_SoLuong", "[SoLuong] >= 0 AND [SoLuongCon] >= 0 AND [SoLuongCon] <= [SoLuong]");
                t.HasCheckConstraint("CK_Sach_GiaBia", "[GiaBia] >= 0");
            });
            modelBuilder.Entity<ChiTietPhieuMuon>().ToTable(t =>
                t.HasCheckConstraint("CK_ChiTietPhieuMuon_SoLuong", "[SoLuong] BETWEEN 1 AND 3"));
            modelBuilder.Entity<PhieuMuon>().ToTable(t =>
                t.HasCheckConstraint("CK_PhieuMuon_TienPhat", "[TienPhat] >= 0"));

            // ---- Khóa chính kép cho bảng chi tiết ----
            modelBuilder.Entity<ChiTietPhieuMuon>().HasKey(c => new { c.PhieuMuonId, c.SachId });

            // ---- Quan hệ & hành vi xóa ----
            // Không cho xóa danh mục khi còn sách tham chiếu (Restrict) để bảo toàn dữ liệu
            modelBuilder.Entity<Sach>().HasOne(s => s.TheLoai).WithMany(t => t.Sachs)
                .HasForeignKey(s => s.TheLoaiId).OnDelete(DeleteBehavior.Restrict);
            modelBuilder.Entity<Sach>().HasOne(s => s.TacGia).WithMany(t => t.Sachs)
                .HasForeignKey(s => s.TacGiaId).OnDelete(DeleteBehavior.Restrict);
            modelBuilder.Entity<Sach>().HasOne(s => s.NhaXuatBan).WithMany(n => n.Sachs)
                .HasForeignKey(s => s.NhaXuatBanId).OnDelete(DeleteBehavior.Restrict);

            modelBuilder.Entity<PhieuMuon>().HasOne(p => p.DocGia).WithMany(n => n.PhieuMuons)
                .HasForeignKey(p => p.DocGiaId).OnDelete(DeleteBehavior.Restrict);
            modelBuilder.Entity<PhieuMuon>().HasOne(p => p.ThuThu).WithMany()
                .HasForeignKey(p => p.ThuThuId).OnDelete(DeleteBehavior.NoAction);

            // Xóa phiếu thì xóa luôn chi tiết; không cho xóa sách đã từng được mượn
            modelBuilder.Entity<ChiTietPhieuMuon>().HasOne(c => c.PhieuMuon).WithMany(p => p.ChiTietPhieuMuons)
                .HasForeignKey(c => c.PhieuMuonId).OnDelete(DeleteBehavior.Cascade);
            modelBuilder.Entity<ChiTietPhieuMuon>().HasOne(c => c.Sach).WithMany(s => s.ChiTietPhieuMuons)
                .HasForeignKey(c => c.SachId).OnDelete(DeleteBehavior.Restrict);

            // Lưu enum dạng số nguyên (mặc định), đặt giá trị mặc định ở CSDL
            modelBuilder.Entity<NguoiDung>().Property(n => n.NgayTao).HasDefaultValueSql("GETDATE()");
            modelBuilder.Entity<PhieuMuon>().Property(p => p.NgayDangKy).HasDefaultValueSql("GETDATE()");

            // ---- Dữ liệu mẫu (sinh vào migration / script SQL) ----
            SeedData.Seed(modelBuilder);
        }
    }
}
