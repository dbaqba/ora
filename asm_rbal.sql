COL name FORMAT a12 HEADING "Disk Group"
COL operation FORMAT a10 HEADING "Operation"
COL state FORMAT a5 HEADING "State"
COL power FORMAT 999 HEADING "Power|Reqtd"
COL actual FORMAT 999 HEADING "Power|Actual"
COL pct_done FORMAT 9999999 HEADING "Pct|Done"
COL est_rate FORMAT 999 HEADING "Rate|\Min"
COL est_minutes FORMAT 999 HEADING "Estd|Min"
COL est_work FORMAT 999, 999 HEADING "Estd|Work"
SET PAGESIZE 1000
SET LINES 75
SET ECHO ON

SELECT
    dg.name,
    d.operation,
    d.state,
    d.power,
    d.actual,
    est_work,
    d.sofar * 100/d.est_work pct_done,
    d.est_rate,
    d.est_minutes
FROM
    v$asm_diskgroup    dg
    LEFT OUTER JOIN gv$asm_operation   d ON ( d.group_number = dg.group_number );