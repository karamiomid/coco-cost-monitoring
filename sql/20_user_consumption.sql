-- Top users by Cortex Code Snowsight consumption (last 7 days).
-- Extend with other interfaces only after validating their available columns.
SELECT user_name,
       ROUND(SUM(token_credits), 4) AS credits,
       SUM(tokens) AS tokens,
       COUNT(*) AS requests,
       ROUND(SUM(token_credits)/NULLIF(COUNT(*),0),6) AS avg_credits_per_request
FROM SNOWFLAKE.ACCOUNT_USAGE.CORTEX_CODE_SNOWSIGHT_USAGE_HISTORY
WHERE usage_time >= DATEADD(day, -7, CURRENT_TIMESTAMP())
GROUP BY 1
ORDER BY credits DESC
LIMIT 20;
