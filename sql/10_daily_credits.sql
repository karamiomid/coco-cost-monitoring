-- Daily CoCo token credits by interface, over the last 30 days.
-- Historical 2026 Cortex Code views from the companion article.
-- SNOWFLAKE_COCO_USAGE_HISTORY is also available on some accounts and may
-- be the newer consolidated billing source; reconcile before reporting totals.
WITH all_usage AS (
  SELECT 'Snowsight' AS interface, usage_time, token_credits, tokens
  FROM SNOWFLAKE.ACCOUNT_USAGE.CORTEX_CODE_SNOWSIGHT_USAGE_HISTORY
  WHERE usage_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
  UNION ALL
  SELECT 'Desktop', usage_time, token_credits, tokens
  FROM SNOWFLAKE.ACCOUNT_USAGE.CORTEX_CODE_DESKTOP_USAGE_HISTORY
  WHERE usage_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
  UNION ALL
  SELECT 'CLI', usage_time, token_credits, tokens
  FROM SNOWFLAKE.ACCOUNT_USAGE.CORTEX_CODE_CLI_USAGE_HISTORY
  WHERE usage_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
)
SELECT DATE_TRUNC('day', usage_time) AS usage_date,
       interface,
       ROUND(SUM(token_credits), 4) AS token_credits,
       SUM(tokens) AS tokens,
       COUNT(*) AS requests
FROM all_usage
GROUP BY 1, 2
ORDER BY 1 DESC, 2;
