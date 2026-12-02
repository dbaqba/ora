set lines 300
set pages 300
--use hint /+ GATHER_PLAN_STATISTICS */  or ALTER SESSION SET STATISTICS_LEVEL=ALL;
select * from table(dbms_xplan.display_cursor(null,null,'ALLSTATS LAST +PEEKED_BINDS +PARALLEL +PARTITION +COST +BYTES +OUTLINE'))
/
