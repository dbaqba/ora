BEGIN
  DBMS_SQLTUNE.DROP_SQL_PROFILE(name => '&profile_name');
END;
/
