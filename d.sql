SET LINESIZE 300
SET PAGESIZE 40
SET VERIFY OFF
COLUMN table_name FOR a30
SELECT
    table_name
FROM
    dict
WHERE
    table_name LIKE upper('%&1%')
    AND table_name NOT LIKE 'GV%'
    AND table_name NOT LIKE 'USER_%'
    AND table_name NOT LIKE 'ALL_%'
ORDER BY
    table_name;