set linesize 300
set pagesize 40
set verify off
column DATA_TYPE format a30
column TABLE_NAME for a30
col COLUMN_NAME for a30
select TABLE_NAME,COLUMN_NAME,DATA_TYPE from DBA_TAB_COLUMNS 
where COLUMN_NAME like  upper('%&1%') 
and table_name not like 'ALL%'
and table_name not like 'USER%'
order by table_name;
