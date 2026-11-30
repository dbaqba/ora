emrep
sqldba
alter session set current_schema=SYSMAN;
set lines 300
set pages 0
set feedback 0
select 'emcli modify_target -type='''||target_type||''' -properties=''OracleHome:/u01/app/oracle/product/19.25.0.0.241015/db_home1'' -name='''||target_name||''' -on_agent'
from MGMT$TARGET
where (host_name like ('exa-t%'))
and target_type in ('rac_database','oracle_database')
order by host_name,target_type,target_name;
exit