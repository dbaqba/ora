-- Zakres dat w Unified Audit Trail
SELECT
    MIN(event_timestamp) AS oldest_record,
    MAX(event_timestamp) AS newest_record,
    COUNT(*) AS record_count
FROM unified_audit_trail;

-- Liczba wpisów według miesiąca
SELECT
    TRUNC(event_timestamp, 'MM') AS audit_month,
    COUNT(*) AS record_count
FROM unified_audit_trail
GROUP BY TRUNC(event_timestamp, 'MM')
ORDER BY audit_month;


BEGIN
    DBMS_AUDIT_MGMT.SET_LAST_ARCHIVE_TIMESTAMP(
        audit_trail_type => DBMS_AUDIT_MGMT.AUDIT_TRAIL_UNIFIED,
        last_archive_time => SYSTIMESTAMP - INTERVAL '90' DAY
    );

    DBMS_AUDIT_MGMT.CLEAN_AUDIT_TRAIL(
        audit_trail_type => DBMS_AUDIT_MGMT.AUDIT_TRAIL_UNIFIED,
        use_last_arch_timestamp => TRUE
    );
END;
/

BEGIN
    DBMS_AUDIT_MGMT.CREATE_PURGE_JOB(
        audit_trail_type => DBMS_AUDIT_MGMT.AUDIT_TRAIL_UNIFIED,
        audit_trail_purge_interval => 24,
        audit_trail_purge_name => 'UNIFIED_AUDIT_PURGE',
        use_last_arch_timestamp => TRUE
    );
END;
/


BEGIN
    DBMS_AUDIT_MGMT.SET_LAST_ARCHIVE_TIMESTAMP(
        audit_trail_type  => DBMS_AUDIT_MGMT.AUDIT_TRAIL_UNIFIED,
        last_archive_time => SYSTIMESTAMP - INTERVAL '90' DAY
    );
END;
/

begin
DBMS_SCHEDULER.CREATE_JOB (
job_name => 'UNIFIED_AUDIT_TRAIL_PJ',
job_type => 'PLSQL_BLOCK',
job_action => 'BEGIN DBMS_AUDIT_MGMT.SET_LAST_ARCHIVE_TIMESTAMP(DBMS_AUDIT_MGMT.audit_trail_unified, TRUNC(SYSTIMESTAMP)-3);END;
BEGIN AUDSYS.DBMS_AUDIT_MGMT.CLEAN_AUDIT_TRAIL(AUDIT_TRAIL_TYPE => DBMS_AUDIT_MGMT.AUDIT_TRAIL_UNIFIED, USE_LAST_ARCH_TIMESTAMP=>TRUE); END;',
enabled => TRUE,
repeat_interval => 'FREQ=DAILY; BYHOUR=1; BYMINUTE=0; BYSECOND=0;',
start_date => SYSTIMESTAMP,
comments => 'Unified Audit Purge Job');
end;
/

    BEGIN
dbms_scheduler.set_attribute(
name => 'UNIFIED_AUDIT_TRAIL_PJ',
attribute => 'repeat_interval',
value => 'FREQ=DAILY; BYHOUR=20; BYMINUTE=0;
BYSECOND=0;');
END;
/



    
-- Skonfigurowane joby czyszczenia
SELECT *
FROM dba_audit_mgmt_cleanup_jobs;

-- Ustawione znaczniki ostatniej archiwizacji
SELECT *
FROM dba_audit_mgmt_last_arch_ts;

-- Historia wpisów w widoku audytu
SELECT
    MIN(event_timestamp) AS oldest_record,
    MAX(event_timestamp) AS newest_record,
    COUNT(*) AS record_count
FROM unified_audit_trail;


select audit_trail,LAST_ARCHIVE_TS from DBA_AUDIT_MGMT_LAST_ARCH_TS;
EXEC AUDSYS.DBMS_AUDIT_MGMT.CLEAN_AUDIT_TRAIL(AUDIT_TRAIL_TYPE => DBMS_AUDIT_MGMT.AUDIT_TRAIL_UNIFIED, USE_LAST_ARCH_TIMESTAMP=>TRUE);

--By default,write mode is set to queued, the audit records are written periodically to the SGA and later flushed to disk. This is not desirable, as we might lose some audit data in case of a database crash. In contrast to this, when
--configured to immediate write mode, the audit data is written to disk immediately.
BEGIN
DBMS_AUDIT_MGMT.set_audit_trail_property(audit_trail_type => DBMS_AUDIT_MGMT.audit_trail_unified,
audit_trail_property => DBMS_AUDIT_MGMT.audit_trail_write_mode,
audit_trail_property_value => DBMS_AUDIT_MGMT.audit_trail_immediate_write);
END;
/


--All the audit data, is written to SYSAUX by default. This is a problem as Unified audit generates large volumes of data, and this could fill up SYSAUX thereby causing other complications. The default tablespace of AUDIT data can be
--modified as:
BEGIN
DBMS_AUDIT_MGMT.SET_AUDIT_TRAIL_LOCATION( DBMS_AUDIT_MGMT.AUDIT_TRAIL_UNIFIED, 'AUDITS' );
DBMS_AUDIT_MGMT.SET_AUDIT_TRAIL_LOCATION( DBMS_AUDIT_MGMT.AUDIT_TRAIL_DB_STD, 'AUDITS' );
END;
/




Unified Auditing should be configured at the database binary level
to capture the audit requirements as set out in the following
document:
Unified Auditing Configuration
select parameter ,value from gv$option where parameter like '%Aud%'

Audit table level standards - Default tablespace 
select * from DBA_AUDIT_MGMT_CONFIG_PARAMS where parameter_name in ('DB AUDIT TABLESPACE') and
AUDIT_TRAIL='UNIFIED AUDIT TRAIL';

Audit table level standards - Audit Write Mode select * from DBA_AUDIT_MGMT_CONFIG_PARAMS where PARAMETER_NAME='AUDIT WRITE MODE';


Audit table level standards - Table partition interval
select TABLE_NAME,PARTITIONING_TYPE,DEF_TABLESPACE_NAME,interval from dba_part_tables where
table_name='AUD$UNIFIED' 

Audit table level standards - Table partitions
select table_owner, high_value, table_name, tablespace_name, partition_name from dba_tab_partitions where table_name
like 'AUD%';

Actions configured in the audit policies
set lines 200
col POLICY_NAME for a30
col AUDIT_OPTION for a40
col OBJECT_SCHEMA for a30
col OBJECT_NAME for a30
col OBJECT_TYPE for a30
select a.POLICY_NAME,a.AUDIT_OPTION,a.AUDIT_OPTION_TYPE,a.OBJECT_SCHEMA,a.OBJECT_NAME,a.
OBJECT_TYPE from AUDIT_UNIFIED_ENABLED_POLICIES b,AUDIT_UNIFIED_POLICIES a where a.policy_name=b.
policy_name;
