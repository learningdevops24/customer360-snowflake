# Customer360 — Snowflake Project

This repo tracks infra + SQL for a minimal, cost-safe **Customer360** environment.

## Day 1 — Environment & Foundations

**Objects created**
- Warehouse: `WH_XSMALL` (auto_suspend=300, auto_resume=TRUE)
- Database & schemas: `CUSTOMER360_DB` → `RAW`, `STAGING`, `MARTS`
- Roles & grants: `DEV_ROLE` (broad), `ANALYST_ROLE` (read-only on `MARTS`)
- Resource monitor: `RM_MONTHLY` (quota=100; 80% notify, 100% suspend)
- File formats: `FF_CSV`, `FF_JSON`
- Internal stages: `STG_INTERNAL`, `STG_EVENTS`
- (Optional) S3: `S3_INTEGRATION`, stages `EXT_RAW_STAGE`, `EXT_EVENTS_STAGE`

**Naming conventions**
- Objects: `CUSTOMER360_DB`, `RAW/STAGING/MARTS`, `WH_XSMALL`
- File formats: `FF_CSV`, `FF_JSON`
- Stages: `STG_INTERNAL`, `STG_EVENTS`, `EXT_RAW_STAGE`, `EXT_EVENTS_STAGE`
- Roles: `DEV_ROLE`, `ANALYST_ROLE`
- Tables: snake_case; `DIM_*`, `FACT_*` in MARTS

## Screenshots to keep (docs/day1_screenshots/)
- Warehouses tab with `WH_XSMALL` (auto-suspend on)
- DB tree: `CUSTOMER360_DB → RAW/STAGING/MARTS`
- Roles list: `DEV_ROLE`, `ANALYST_ROLE`
- Resource monitor + `DESCRIBE WAREHOUSE WH_XSMALL`
- SHOW FILE FORMATS / SHOW STAGES / SHOW TABLES
- Counts from RAW loads

## GitHub Actions — Secrets (Settings → Secrets and variables → Actions)
- `SF_ACCOUNT`   (e.g., `xy12345.ap-south-1`)
- `SF_USER`      (your Snowflake username)
- `SF_PASSWORD`  (your Snowflake password)

> Tip: Keep ARNs or account-specific SQL in `*.example.sql` files if you plan to open-source the repo.
