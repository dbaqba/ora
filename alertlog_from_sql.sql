set pages 300
set verify off
col originating_timestamp for a40
col message_text for a100
SELECT
    originating_timestamp,
    message_text
FROM
    v$diag_alert_ext
WHERE
    originating_timestamp > SYSDATE -1
ORDER BY
    originating_timestamp DESC
    fetch first &1 rows only;
