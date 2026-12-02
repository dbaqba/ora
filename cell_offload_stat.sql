set linesize 200
set pagesize 500
col name format A70
col GB format 999999.99

-- Verifing block I/O
SELECT name, value/1024/1024/1024 GB from v$sysstat a 
	WHERE a.name = 'physical read total bytes' 
	OR a.name = 'physical write total bytes' 
	OR a.name = 'cell physical IO interconnect bytes' 
	OR a.name = 'cell physical IO bytes eligible for predicate offload' 
	OR a.name = 'cell physical IO bytes saved during optimized file creation' 
	OR a.name = 'cell physical IO bytes saved during optimized RMAN file restore' 
	OR a.name = 'cell IO uncompressed bytes' 
	OR a.name = 'cell physical IO interconnect bytes returned by smart scan' 
	OR a.name = 'cell physical IO bytes saved by storage index';
