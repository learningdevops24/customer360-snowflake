-- STAGING view projecting typed columns from RAW.EVENTS_RAW
USE ROLE SYSADMIN;
USE DATABASE CUSTOMER360_DB;
USE SCHEMA STAGING;

CREATE OR REPLACE VIEW V_EVENTS AS
SELECT
  payload:event::string  AS event,
  payload:user_id::int   AS user_id,
  TO_TIMESTAMP_NTZ(payload:ts::string) AS ts
FROM RAW.EVENTS_RAW;
