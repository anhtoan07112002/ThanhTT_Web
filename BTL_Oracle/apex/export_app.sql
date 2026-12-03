-- Export ứng dụng APEX 101 ra file f101.sql (chạy bằng user THUVIEN, NLS_LANG UTF8)
SET LONG 100000000 LONGCHUNKSIZE 32767 PAGESIZE 0 LINESIZE 32767 TRIMSPOOL ON FEEDBACK OFF HEADING OFF TERMOUT OFF VERIFY OFF

SET SERVEROUTPUT ON SIZE UNLIMITED FORMAT WRAPPED
SPOOL /tmp/f101.sql
DECLARE
  l_files apex_t_export_files;
  l_c     CLOB;
  l_pos   PLS_INTEGER := 1;
  l_nl    PLS_INTEGER;
BEGIN
  apex_util.set_workspace('THUVIEN');
  l_files := apex_export.get_application(p_application_id => 101);
  l_c := l_files(1).contents;
  LOOP
    l_nl := DBMS_LOB.INSTR(l_c, CHR(10), l_pos);
    EXIT WHEN l_nl = 0 OR l_nl IS NULL;
    DBMS_OUTPUT.PUT_LINE(DBMS_LOB.SUBSTR(l_c, l_nl - l_pos, l_pos));
    l_pos := l_nl + 1;
  END LOOP;
END;
/
SPOOL OFF
