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
