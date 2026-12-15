-- Token mix by model for CoCo in Snowsight (last 14 days).
-- Token detail is not always 1:1 with request count; count DISTINCT requests.
SELECT f.key::STRING AS model,
       COUNT(DISTINCT h.request_id) AS requests,
       SUM(COALESCE(f.value:"input"::NUMBER,0)) AS input_tokens,
       SUM(COALESCE(f.value:"output"::NUMBER,0)) AS output_tokens,
       SUM(COALESCE(f.value:"cache_read_input"::NUMBER,0)) AS cache_read_tokens,
       SUM(COALESCE(f.value:"cache_write_input"::NUMBER,0)) AS cache_write_tokens
FROM SNOWFLAKE.ACCOUNT_USAGE.CORTEX_CODE_SNOWSIGHT_USAGE_HISTORY h,
LATERAL FLATTEN(input => h.tokens_granular) f
WHERE h.usage_time >= DATEADD(day,-14,CURRENT_TIMESTAMP())
GROUP BY 1
ORDER BY (input_tokens + output_tokens + cache_read_tokens + cache_write_tokens) DESC;
