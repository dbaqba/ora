set linesize 200
set pagesize 200
col username format a11
col sid format 9999
col job format 9999999
col SERIAL# format 99999
col spid format a8
col PROGRAM format a20

alter session set nls_date_format = 'yyyy-mm-dd hh24:mi:ss';
set lines 300
select a.username, b.sid, a.serial#, d.spid, a.logon_time, b.job, c.SQL_ID, d.PROGRAM, a.event, a.seconds_in_wait
from v$session a, dba_jobs_running b, v$sqlarea c, v$process d
where a.sid=b.sid and a.paddr=d.addr
and c.ADDRESS(+)=a.SQL_ADDRESS
order by a.logon_time; 