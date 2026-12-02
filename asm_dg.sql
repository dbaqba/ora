set linesize 300
set pagesize 300
col name format A20
col TOTAL_GB format 999999999.99
col FREE_GB format 999999999.99
col FREE_GB format 999999999.99
col USABLE_FILE_GB format 999999999.99
select 
	name, 
	total_mb/1024 TOTAL_GB, 
	free_mb/1024 FREE_GB, 
	usable_file_mb/1024 USABLE_FILE_GB, 
    trunc(100*(free_mb/total_mb), 2) as FREE_SPACE_PCT,
	type,
    state,
	offline_disks 
 from v$asm_diskgroup
 order by 1;
