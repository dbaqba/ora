-- Forcing a SELECT query to do only block I/O
-- Disabling cell offload processing,
-- predicate filtering is not offloaded to the Exadata cell
-- only the block I/O code path is executed 

set timing off

alter session set cell_offload_processing=FALSE;

set timing on
