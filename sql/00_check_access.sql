-- Snowflake CoCo Cost Monitoring | Read-only prerequisite checks
-- Use a warehouse/role with access to SNOWFLAKE.ACCOUNT_USAGE.
SELECT CURRENT_ACCOUNT() AS account_name,
       CURRENT_ROLE() AS active_role,
       CURRENT_WAREHOUSE() AS active_warehouse,
       CURRENT_TIMESTAMP() AS checked_at;

-- Discover available Cortex Code usage views. Depending on your release,
-- SNOWFLAKE_COCO_USAGE_HISTORY may be the preferred unified billing view.
SHOW VIEWS LIKE '%COCO%USAGE_HISTORY' IN SCHEMA SNOWFLAKE.ACCOUNT_USAGE;
SHOW VIEWS LIKE 'CORTEX_CODE%USAGE_HISTORY' IN SCHEMA SNOWFLAKE.ACCOUNT_USAGE;
