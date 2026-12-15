-- Estimate cost from token credits using an explicitly supplied USD rate.
-- IMPORTANT: This is an illustration, not an invoice reconciliation.
-- AI credit pricing can differ from virtual warehouse rates. Consult the
-- applicable Snowflake consumption table/contract; do NOT assume compute
-- rates from ORGANIZATION_USAGE.RATE_SHEET_DAILY price AI credits.
SET usd_per_ai_credit = 3.00; -- EXAMPLE ONLY: replace with verified AI credit rate
SELECT DATE_TRUNC('day',usage_time) AS usage_date,
       ROUND(SUM(token_credits),4) AS token_credits,
       ROUND(SUM(token_credits)*$usd_per_ai_credit,2) AS illustrative_usd
FROM SNOWFLAKE.ACCOUNT_USAGE.CORTEX_CODE_SNOWSIGHT_USAGE_HISTORY
WHERE usage_time >= DATEADD(day,-30,CURRENT_TIMESTAMP())
GROUP BY 1
ORDER BY 1 DESC;
