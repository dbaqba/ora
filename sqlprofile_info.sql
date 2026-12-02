col name for a60
col CREATED format a18
col LAST_MODIFIED format a18
col DESCRIPTION format a40
col SQL_TEXT format  a40
col SIGNATURE format 99999999999999999999
col CATEGORY format a10

select name,CATEGORY,SIGNATURE,SQL_TEXT,trunc(CREATED) CREATED ,trunc(LAST_MODIFIED) LAST_MODIFIED,DESCRIPTION,STATUS,FORCE_MATCHING from dba_sql_profiles;


SELECT extractValue(value(h),'.') AS hint
FROM sys.sqlobj$data od, sys.sqlobj$ so,
     table(xmlsequence(extract(xmltype(od.comp_data),'/outline_data/hint'))) h
WHERE so.name = '&sqlprofile_name'
AND so.signature = od.signature
AND so.category = od.category
AND so.obj_type = od.obj_type
AND so.plan_id = od.plan_id;