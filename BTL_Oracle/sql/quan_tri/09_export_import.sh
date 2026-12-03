#!/usr/bin/env bash
# 09. EXPORT / IMPORT 1 SCHEMA bằng Oracle Data Pump (expdp / impdp)
#   Export schema THUVIEN -> file thuvien.dmp
#   Import vào schema mới THUVIEN_BK (REMAP_SCHEMA) để kiểm tra
C=oracle-thuvien
CONN="system/OracleBtl2026@//localhost:1521/FREEPDB1"
show() { printf '%s\n' "$2" | sed -e "1s/^/$1 /" -e '2,$s/^/  /'; }
sys() { show "SQL>" "$1"; docker exec -i $C bash -c "sqlplus -s / as sysdba" <<SQL
SET LINESIZE 150 PAGESIZE 50 FEEDBACK ON
COLUMN DIRECTORY_NAME FORMAT A12
COLUMN DIRECTORY_PATH FORMAT A40
COLUMN OBJECT_TYPE FORMAT A12
ALTER SESSION SET CONTAINER = FREEPDB1;
$1
SQL
echo; }

echo "===== 1. Tạo thư mục và DIRECTORY object cho Data Pump"
echo "$ mkdir -p /opt/oracle/oradata/dpdump_thuvien"
docker exec $C mkdir -p /opt/oracle/oradata/dpdump_thuvien
sys "CREATE OR REPLACE DIRECTORY DP_THUVIEN AS '/opt/oracle/oradata/dpdump_thuvien';
GRANT READ, WRITE ON DIRECTORY DP_THUVIEN TO SYSTEM;
SELECT DIRECTORY_NAME, DIRECTORY_PATH FROM DBA_DIRECTORIES WHERE DIRECTORY_NAME = 'DP_THUVIEN';"

echo "===== 2. EXPORT schema THUVIEN"
echo "$ expdp system/***@//localhost:1521/FREEPDB1 SCHEMAS=THUVIEN DIRECTORY=DP_THUVIEN DUMPFILE=thuvien.dmp LOGFILE=exp_thuvien.log REUSE_DUMPFILES=YES"
docker exec $C bash -c "expdp $CONN SCHEMAS=THUVIEN DIRECTORY=DP_THUVIEN DUMPFILE=thuvien.dmp LOGFILE=exp_thuvien.log REUSE_DUMPFILES=YES" 2>&1 | grep -vE "^$|Copyright|Connected|^Version"
echo "$ ls -l /opt/oracle/oradata/dpdump_thuvien"
docker exec $C ls -l /opt/oracle/oradata/dpdump_thuvien

echo "===== 3. IMPORT vào schema mới THUVIEN_BK"
sys "DROP USER THUVIEN_BK CASCADE;" >/dev/null 2>&1
echo "$ impdp system/***@//localhost:1521/FREEPDB1 SCHEMAS=THUVIEN REMAP_SCHEMA=THUVIEN:THUVIEN_BK DIRECTORY=DP_THUVIEN DUMPFILE=thuvien.dmp LOGFILE=imp_thuvien_bk.log"
docker exec $C bash -c "impdp $CONN SCHEMAS=THUVIEN REMAP_SCHEMA=THUVIEN:THUVIEN_BK DIRECTORY=DP_THUVIEN DUMPFILE=thuvien.dmp LOGFILE=imp_thuvien_bk.log" 2>&1 | grep -vE "^$|Copyright|Connected|^Version"

echo "===== 4. Kiểm tra: so sánh đối tượng và số bản ghi giữa 2 schema"
sys "SELECT OWNER, OBJECT_TYPE, COUNT(*) AS SO_DOI_TUONG FROM DBA_OBJECTS
WHERE OWNER IN ('THUVIEN', 'THUVIEN_BK') GROUP BY OWNER, OBJECT_TYPE ORDER BY OBJECT_TYPE, OWNER;
SELECT (SELECT COUNT(*) FROM THUVIEN.SACH) AS SACH_GOC, (SELECT COUNT(*) FROM THUVIEN_BK.SACH) AS SACH_BK,
       (SELECT COUNT(*) FROM THUVIEN.PHIEU_MUON) AS PHIEU_GOC, (SELECT COUNT(*) FROM THUVIEN_BK.PHIEU_MUON) AS PHIEU_BK FROM DUAL;"

# Sao dump ra máy host để nộp kèm
docker cp $C:/opt/oracle/oradata/dpdump_thuvien/thuvien.dmp "$(dirname "$0")/../../thuvien.dmp" && echo "Đã chép thuvien.dmp ra thư mục BTL_Oracle"
