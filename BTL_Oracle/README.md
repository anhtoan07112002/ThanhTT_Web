# BTL Công nghệ Oracle – Đề 8: CSDL hệ thống quản lý thư viện

Oracle AI Database 26ai Free + ORDS + APEX 26.2 chạy bằng Docker.

## 1. Khởi động

```bash
cd docker
# Bộ cài APEX (apex_26.2.zip) giải nén vào docker/apex_dist/  ->  docker/apex_dist/apex/apxsilentins.sql
docker login container-registry.oracle.com          # nếu image yêu cầu đăng nhập
docker compose up -d
docker logs -f ords-thuvien                          # lần đầu ORDS tự cài APEX, mất 10–20 phút
```

| Thành phần | Địa chỉ / tài khoản |
|---|---|
| Oracle DB | `localhost:1521/FREEPDB1`, SYS/SYSTEM: `OracleBtl2026` |
| Schema đề tài | `THUVIEN` / `ThuVien2026` (tablespace `TS_THUVIEN`) |
| APEX builder | http://localhost:8181/ords/apex – workspace `THUVIEN`, user `ADMIN` / `ThuVien@2026` |
| Ứng dụng | http://localhost:8181/ords/r/thuvien/thu-vien/ (đăng nhập `ADMIN`) |

## 2. Tạo CSDL (thư mục `sql/` được mount vào `/home/oracle/sql`)

```bash
X="docker exec -i oracle-thuvien bash -c"
$X "cd /home/oracle/sql && NLS_LANG=AMERICAN_AMERICA.AL32UTF8 sqlplus / as sysdba @01_tablespace_user.sql" <<< exit
for f in 02_tao_bang 03_du_lieu 02b_kiem_tra_cau_truc 04_truy_van; do
  $X "cd /home/oracle/sql && NLS_LANG=AMERICAN_AMERICA.AL32UTF8 sqlplus THUVIEN/ThuVien2026@//localhost:1521/FREEPDB1 @$f.sql" <<< exit
done
```

## 3. Quản trị (`sql/quan_tri/`)

| Script | Nội dung | Cách chạy |
|---|---|---|
| `05_instance.sh` | STARTUP/SHUTDOWN các chế độ, RESTRICT, READ ONLY (khởi động lại DB) | `bash sql/quan_tri/05_instance.sh` |
| `06_tablespace_datafile.sql` | Thêm/sửa/xóa/di chuyển tablespace, datafile, autoextend | sqlplus `/ as sysdba` |
| `07_khoi_phuc_datafile.sh` | ARCHIVELOG, RMAN backup, xóa datafile, RESTORE/RECOVER | `bash ...` |
| `08_nguoi_dung_phan_quyen.sql` | PROFILE, ROLE, USER, GRANT | sqlplus `/ as sysdba` |
| `08b_kiem_tra_quyen.sh` | Đăng nhập từng user kiểm tra quyền, khóa tài khoản | `bash ...` |
| `09_export_import.sh` | expdp schema THUVIEN, impdp sang THUVIEN_BK | `bash ...` |

Kết quả chạy thật của từng script nằm trong `ket_qua/`.

Lưu ý với bản Free: tablespace mặc định là BIGFILE (thêm datafile phải dùng `CREATE SMALLFILE TABLESPACE`); không có `ALTER DATABASE MOVE DATAFILE` online (ORA-00439) nên dùng OFFLINE → mv → `RENAME DATAFILE` → ONLINE.

## 4. APEX

Tạo workspace (bằng SYS trong FREEPDB1):

```sql
BEGIN
  APEX_INSTANCE_ADMIN.ADD_WORKSPACE(p_workspace => 'THUVIEN', p_primary_schema => 'THUVIEN');
  APEX_UTIL.SET_WORKSPACE('THUVIEN');
  APEX_UTIL.CREATE_USER(p_user_name => 'ADMIN', p_web_password => 'ThuVien@2026',
      p_developer_privs => 'ADMIN:CREATE:DATA_LOADER:EDIT:HELP:MONITOR:SQL',
      p_change_password_on_first_use => 'N');
  COMMIT;
END;
/
```

Cài ứng dụng: chạy `apex/f101.sql` bằng user THUVIEN (`NLS_LANG=AMERICAN_AMERICA.AL32UTF8`). Export lại: `apex/export_app.sql`.

## 5. Báo cáo

`BaoCao/BaoCao_BTL_Oracle_De8_QuanLyThuVien.docx` – khi mở bằng Word chọn **Yes** để cập nhật mục lục; điền trang bìa (GVHD, lớp, thành viên).
