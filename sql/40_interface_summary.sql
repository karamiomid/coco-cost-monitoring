-- Cross-interface summary for a dashboard (last 30 days).
WITH all_usage AS (
  SELECT 'Snowsight' AS interface, user_name, usage_time, token_credits, tokens
  FROM SNOWFLAKE.ACCOUNT_USAGE.CORTEX_CODE_SNOWSIGHT_USAGE_HISTORY
  UNION ALL
  SELECT 'Desktop', user_name, usage_time, token_credits, tokens
  FROM SNOWFLAKE.ACCOUNT_USAGE.CORTEX_CODE_DESKTOP_USAGE_HISTORY
  UNION ALL
  SELECT 'CLI', user_name, usage_time, token_credits, tokens
  FROM SNOWFLAKE.ACCOUNT_USAGE.CORTEX_CODE_CLI_USAGE_HISTORY
)
SELECT interface,
       COUNT(DISTINCT user_name) AS active_users,
       COUNT(*) AS requests,
       ROUND(SUM(token_credits),4) AS credits,
       ROUND(AVG(token_credits),6) AS avg_credits_per_request
FROM all_usage
WHERE usage_time >= DATEADD(day,-30,CURRENT_TIMESTAMP())
GROUP BY 1
ORDER BY credits DESC;
