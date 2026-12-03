#!/usr/bin/env bash
# 07. KHÔI PHỤC DATAFILE BỊ MẤT bằng RMAN
#   B1. Bật ARCHIVELOG    B2. Sao lưu (RMAN)    B3. Thêm dữ liệu sau khi sao lưu
#   B4. Xóa datafile (giả lập mất file)          B5. RESTORE + RECOVER      B6. Kiểm tra dữ liệu
C=oracle-thuvien
DF=/opt/oracle/oradata/FREE/FREEPDB1/ts_thuvien01.dbf
show() { printf '%s\n' "$2" | sed -e "1s/^/$1 /" -e '2,$s/^/  /'; }
sys() { show "SQL>" "$1"; docker exec -i $C bash -c "sqlplus -s / as sysdba" <<SQL
SET LINESIZE 150 PAGESIZE 50 FEEDBACK ON
COLUMN NAME FORMAT A60
COLUMN TEN_THE_LOAI FORMAT A30
COLUMN MO_TA FORMAT A30
$1
SQL
echo; }
tv() { show "THUVIEN SQL>" "$1"; docker exec -i $C bash -c "NLS_LANG=AMERICAN_AMERICA.AL32UTF8 sqlplus -s THUVIEN/ThuVien2026@//localhost:1521/FREEPDB1" <<SQL
SET LINESIZE 150 PAGESIZE 50 FEEDBACK ON
COLUMN TEN_THE_LOAI FORMAT A30
COLUMN MO_TA FORMAT A30
$1
SQL
echo; }
rman() { docker exec -i $C bash -c "rman target /" <<RMAN
$1
RMAN
echo; }

echo "===== B1. Bật chế độ ARCHIVELOG (cần để phục hồi đến thời điểm hiện tại)"
LM=$(docker exec -i $C bash -c "sqlplus -s / as sysdba" <<< "set heading off feedback off
select log_mode from v\$database;" | tr -d '[:space:]')
sys "SELECT LOG_MODE FROM V\$DATABASE;"
[ "$LM" = "ARCHIVELOG" ] && echo "(CSDL đã ở chế độ ARCHIVELOG, bỏ qua bước bật)" || sys "SHUTDOWN IMMEDIATE
STARTUP MOUNT
ALTER DATABASE ARCHIVELOG;
ALTER DATABASE OPEN;
ALTER PLUGGABLE DATABASE ALL OPEN;
SELECT LOG_MODE FROM V\$DATABASE;"

echo "===== B2. Sao lưu tablespace TS_THUVIEN bằng RMAN"
rman "BACKUP TABLESPACE FREEPDB1:TS_THUVIEN;
LIST BACKUP OF TABLESPACE FREEPDB1:TS_THUVIEN SUMMARY;"

echo "===== B3. Thêm dữ liệu SAU khi sao lưu (để chứng minh RECOVER áp dụng archive/redo log)"
tv "DELETE FROM THE_LOAI WHERE TEN_THE_LOAI = 'Tâm lý học';
INSERT INTO THE_LOAI (TEN_THE_LOAI, MO_TA) VALUES ('Tâm lý học', 'Thêm sau khi backup');
COMMIT;
SELECT MA_THE_LOAI, TEN_THE_LOAI FROM THE_LOAI ORDER BY MA_THE_LOAI;"
sys "ALTER SYSTEM ARCHIVE LOG CURRENT;"

echo "===== B4. Giả lập sự cố: xóa mất datafile $DF"
echo "$ ls -l $DF"; docker exec $C ls -l $DF
echo "$ rm -f $DF"; docker exec $C rm -f $DF
echo "$ ls -l $DF"; docker exec $C ls -l $DF
sys "ALTER SESSION SET CONTAINER = FREEPDB1;
ALTER SYSTEM FLUSH BUFFER_CACHE;"
echo "--- Truy cập dữ liệu sau khi mất file:"
tv "SELECT COUNT(*) FROM THE_LOAI;"
sys "SELECT FILE#, NAME, STATUS FROM V\$DATAFILE WHERE NAME = '$DF';
SELECT FILE#, ERROR FROM V\$RECOVER_FILE;"

echo "===== B5. Khôi phục: OFFLINE datafile -> RESTORE -> RECOVER -> ONLINE (PDB vẫn mở cho các tablespace khác)"
FNO=$(docker exec -i $C bash -c "sqlplus -s / as sysdba" <<< "set heading off feedback off
select file# from v\$datafile where name = '$DF';" | tr -d '[:space:]')
sys "ALTER SESSION SET CONTAINER = FREEPDB1;
ALTER DATABASE DATAFILE $FNO OFFLINE;
SELECT FILE#, STATUS FROM V\$DATAFILE WHERE FILE# = $FNO;"
rman "RESTORE DATAFILE $FNO;
RECOVER DATAFILE $FNO;"
sys "ALTER SESSION SET CONTAINER = FREEPDB1;
ALTER DATABASE DATAFILE $FNO ONLINE;
SELECT FILE#, STATUS FROM V\$DATAFILE WHERE FILE# = $FNO;"
echo "$ ls -l $DF"; docker exec $C ls -l $DF

echo "===== B6. Kiểm tra dữ liệu sau khôi phục (có cả bản ghi thêm sau backup)"
tv "SELECT MA_THE_LOAI, TEN_THE_LOAI FROM THE_LOAI ORDER BY MA_THE_LOAI;
SELECT COUNT(*) AS SO_SACH FROM SACH;"
