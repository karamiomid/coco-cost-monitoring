-- Conversation-level CoCo consumption (Snowsight, last 7 days).
-- One row per request before aggregation. Avoid flattening granular tokens here:
-- flattening can duplicate request credits and inflate cost totals.
WITH requests AS (
  SELECT user_name,
         COALESCE(parent_request_id, request_id) AS conversation_id,
         request_id,
         usage_time,
         token_credits,
         tokens
  FROM SNOWFLAKE.ACCOUNT_USAGE.CORTEX_CODE_SNOWSIGHT_USAGE_HISTORY
  WHERE usage_time >= DATEADD(day, -7, CURRENT_TIMESTAMP())
)
SELECT user_name,
       conversation_id,
       MIN(usage_time) AS started_at,
       COUNT(DISTINCT request_id) AS requests,
       SUM(tokens) AS tokens,
       ROUND(SUM(token_credits),4) AS credits
FROM requests
GROUP BY 1, 2
ORDER BY credits DESC
LIMIT 20;
-- Note: PARENT_REQUEST_ID may refer to a parent rather than a canonical
-- conversation root in some chains; treat this as an approximation.
