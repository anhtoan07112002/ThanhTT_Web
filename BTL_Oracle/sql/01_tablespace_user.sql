-- =====================================================================
-- 01. TẠO TABLESPACE MỚI VÀ USER MỚI CHO ĐỀ TÀI (chạy bằng SYS trong PDB FREEPDB1)
--     sqlplus sys/OracleBtl2026@//localhost:1521/FREEPDB1 as sysdba @01_tablespace_user.sql
-- =====================================================================
SET ECHO ON
ALTER SESSION SET CONTAINER = FREEPDB1;

-- Tablespace dữ liệu riêng của đề tài (không dùng USERS/SYSTEM có sẵn)
CREATE TABLESPACE TS_THUVIEN
    DATAFILE '/opt/oracle/oradata/FREE/FREEPDB1/ts_thuvien01.dbf' SIZE 100M
    AUTOEXTEND ON NEXT 10M MAXSIZE 500M
    EXTENT MANAGEMENT LOCAL
    SEGMENT SPACE MANAGEMENT AUTO;

-- Tablespace tạm riêng
CREATE TEMPORARY TABLESPACE TS_THUVIEN_TEMP
    TEMPFILE '/opt/oracle/oradata/FREE/FREEPDB1/ts_thuvien_temp01.dbf' SIZE 50M
    AUTOEXTEND ON NEXT 10M MAXSIZE 200M;

-- User (schema) chứa toàn bộ bảng của đề tài
CREATE USER THUVIEN IDENTIFIED BY "ThuVien2026"
    DEFAULT TABLESPACE TS_THUVIEN
    TEMPORARY TABLESPACE TS_THUVIEN_TEMP
    QUOTA UNLIMITED ON TS_THUVIEN;

GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE,
      CREATE PROCEDURE, CREATE TRIGGER, CREATE SYNONYM TO THUVIEN;

-- Kiểm tra
SELECT username, default_tablespace, temporary_tablespace, account_status
FROM   dba_users WHERE username = 'THUVIEN';
SELECT tablespace_name, file_name, bytes/1024/1024 AS mb, autoextensible
FROM   dba_data_files WHERE tablespace_name = 'TS_THUVIEN';
