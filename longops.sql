set pages 100
set line 200
column message format a100

select sid,message,to_char(START_TIME,'YYYY-MM-DD HH24:MI:SS') START_TIME,ELAPSED_SECONDS,TIME_REMAINING,to_char(sysdate+TIME_REMAINING/24/60/60,'YYYY-MM-DD HH24:MI:SS') EST_END_TIME ,round((sofar/totalwork)*100,2) PROGRESS from  v$session_longops where  sofar <>  totalwork;
