# Mô phỏng 7 hiện tượng đồng thời trên Northwind (T-SQL)

Bài tập môn Hệ quản trị cơ sở dữ liệu. Làm trên SQL Server 2019, SSMS, CSDL Northwind.

## Cách chạy

1. Chạy `00_chuan_bi.sql` **1 lần** để bật snapshot và tạo dữ liệu cho bài write skew.
2. Mỗi hiện tượng mở `T1.sql` và `T2.sql` trên 2 cửa sổ query riêng.
3. Chạy T1 trước, trong lúc T1 đang `waitfor` 10 giây thì qua cửa sổ T2 chạy.
4. File `*_khac_phuc.sql` là bản đã sửa, chạy lại theo cách trên để thấy hết lỗi.

## Danh sách

| Thư mục | Hiện tượng | Cách khắc phục |
|---|---|---|
| `01_dirty_read` | Dirty Read | read committed |
| `02_non_repeatable_read` | Non-repeatable Read | repeatable read |
| `03_phantom_read` | Phantom Read | serializable |
| `04_write_skew` | Write Skew | `updlock, holdlock` |
| `05_lost_update` | Lost Update | `updlock` (hoặc snapshot, T2 báo lỗi 3960) |
| `06_dirty_write` | Dirty Write | SQL Server tự chặn bằng khóa X, `xem_khoa.sql` để xem khóa |
| `07_read_skew` | Read Skew | snapshot |
