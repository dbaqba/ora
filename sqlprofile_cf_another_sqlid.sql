accept sql_id_from -
       prompt 'Enter value for sql_id to generate profile from: ' -
       default 'X0X0X0X0'
accept child_no_from -
       prompt 'Enter value for child_no to generate profile from: ' 
accept sql_id_to -
       prompt 'Enter value for sql_id to attach profile to: ' -
       default 'X0X0X0X0'
accept child_no_to -
       prompt 'Enter value for child_no to attach profile to: ' 
accept category -
       prompt 'Enter value for category: ' -
       default 'DEFAULT'
accept force_matching -
       prompt 'Enter value for force_matching: ' -
       default 'false'


declare
ar_profile_hints sys.sqlprof_attr;
cl_sql_text clob;
begin
select
extractvalue(value(d), '/hint') as outline_hints
bulk collect
into
ar_profile_hints
from
xmltable('/*/outline_data/hint'
passing (
select
xmltype(other_xml) as xmlval
from
v$sql_plan
where
sql_id = '&sql_id_from'
and child_number = &child_no_from
and other_xml is not null
)
) d;

select
sql_fulltext
into
cl_sql_text
from
v$sql
where
sql_id = '&sql_id_to'
and child_number = &child_no_to;

dbms_sqltune.import_sql_profile(
sql_text => cl_sql_text
, profile => ar_profile_hints
, category => '&category'
, name => 'PROFILE_'||'&sql_id_to'||'_attach'
-- use force_match => true
-- to use CURSOR_SHARING=SIMILAR
-- behaviour, i.e. match even with
-- differing literals
, force_match => &force_matching
);
end;
/



undef sql_id_from
undef child_no_from
undef sql_id_to
undef child_no_to
undef category
undef force_matching