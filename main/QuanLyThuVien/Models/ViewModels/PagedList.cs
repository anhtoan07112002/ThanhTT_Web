using Microsoft.EntityFrameworkCore;

namespace QuanLyThuVien.Models.ViewModels
{
    /// <summary>Một trang dữ liệu + thông tin phân trang (theo cách Lab 5: pageSize, Math.Ceiling).</summary>
    public class PagedList<T>
    {
        public List<T> Items { get; init; } = new();
        public int Page { get; init; }
        public int PageSize { get; init; }
        public int TotalItems { get; init; }
        public int TotalPages => (int)Math.Ceiling(TotalItems / (double)PageSize);
        public bool HasPrevious => Page > 1;
        public bool HasNext => Page < TotalPages;

        public static async Task<PagedList<T>> CreateAsync(IQueryable<T> source, int page, int pageSize)
        {
            pageSize = Math.Clamp(pageSize, 1, 100);
            int total = await source.CountAsync();
            int totalPages = Math.Max(1, (int)Math.Ceiling(total / (double)pageSize));
            page = Math.Clamp(page, 1, totalPages);
            var items = await source.Skip((page - 1) * pageSize).Take(pageSize).ToListAsync();
            return new PagedList<T> { Items = items, Page = page, PageSize = pageSize, TotalItems = total };
        }
    }
}
