-- Load events.json from the external stage into RAW.EVENTS_RAW
USE ROLE SYSADMIN;
USE WAREHOUSE WH_XSMALL;
USE DATABASE CUSTOMER360_DB;
USE SCHEMA RAW;

COPY INTO EVENTS_RAW
  FROM @EXT_EVENTS_STAGE
  FILES = ('events.json')
  FILE_FORMAT = (FORMAT_NAME = 'FF_JSON')
  ON_ERROR = 'ABORT_STATEMENT';

-- Project JSON fields
SELECT
  payload:event::string  AS event,
  payload:user_id::int   AS user_id,
  TO_TIMESTAMP_NTZ(payload:ts::string) AS ts
FROM EVENTS_RAW
ORDER BY ts;
