<p align="center">
  <img src="https://upload.wikimedia.org/wikipedia/commons/f/ff/Snowflake_Logo.svg" alt="Snowflake" width="120"/>
</p>

<h1 align="center">Snowflake CoCo — AI Consumption & Cost Monitoring</h1>

<p align="center">SQL-first educational examples for understanding Cortex Code usage across Snowsight, Desktop, and CLI.</p>

<p align="center">
  <img src="https://img.shields.io/badge/Built%20with-Snowflake-29B5E8?logo=snowflake&logoColor=white"/>
  <img src="https://img.shields.io/badge/Focus-CoCo%20%26%20FinOps-blue"/>
  <img src="https://img.shields.io/badge/Status-Educational%20SQL%20examples-yellow"/>
  <img src="https://img.shields.io/badge/License-MIT-green"/>
</p>

---

## Overview

When developers use Snowflake CoCo (Cortex Code), how do we understand its credit consumption, identify trends, and make costs visible without sharing sensitive account data?

This repository accompanies my article, **[What I Learned About AI Consumption and Cost Management in Snowflake CoCo](https://medium.com/@omid-karami/what-i-learned-about-ai-consumption-and-cost-management-in-snowflake-coco-79d3f16499a5)**. It turns the article's core monitoring ideas into modular SQL files that you can adapt to your own Snowflake account.

> **Status:** Initial SQL educational release. SQL statements have been reviewed for structure but **not executed against a live Snowflake account** in this repository. A Streamlit dashboard is planned; no working Streamlit app is included yet.

## What you'll learn

- Inspect Cortex Code usage history views and required access.
- Analyze daily AI token credit consumption across three Cortex Code interfaces.
- Find top users and high-consumption conversations.
- Compare Snowsight, Desktop, and CLI request/credit volume.
- Explore model-level token breakdown and cache usage.
- Build illustrative USD estimates **only with a verified AI credit price**.
- Understand where read-only monitoring ends and cost-control settings begin.

## Prerequisites

1. A Snowflake account using Snowflake CoCo / Cortex Code, with usage data available.
2. A role granted access to the relevant `SNOWFLAKE.ACCOUNT_USAGE` views, commonly via the appropriate usage-viewer privileges.
3. A working warehouse for SQL queries.
4. Familiarity with Snowsight or Snowflake SQL CLI.

The sample views are account-specific and may lag real-time activity. Snowflake evolves service names and billing views, so verify your account's availability and use Snowflake's official **AI cost management and governance** guidance for authoritative billed totals.

## Repository structure

```text
.
├── README.md
├── LICENSE
├── .gitignore
├── sql/
│   ├── 00_check_access.sql
│   ├── 10_daily_credits.sql
│   ├── 20_user_consumption.sql
│   ├── 30_conversation_consumption.sql
│   ├── 40_interface_summary.sql
│   ├── 50_model_token_breakdown.sql
│   ├── 60_credit_cost_estimate.sql
│   └── 70_limit_example.sql
├── streamlit/
│   └── README.md
└── docs/
    └── screenshots/
        └── README.md
```

## Getting started

1. Clone the repository and review SQL scripts before running them.
2. Open `sql/00_check_access.sql` in Snowsight to check role/warehouse and available usage views.
3. Run the read-only queries in `sql/10_*.sql` through `sql/60_*.sql` individually.
4. Review the date filters, access permissions, and billing implications for your own Snowflake account.
5. Keep `sql/70_limit_example.sql` as documentation unless you intentionally want to apply a user-level control.

```sql
-- Example: 7-day consumption by user in Snowsight
SELECT user_name,
       ROUND(SUM(token_credits), 4) AS credits,
       COUNT(*) AS requests
FROM SNOWFLAKE.ACCOUNT_USAGE.CORTEX_CODE_SNOWSIGHT_USAGE_HISTORY
WHERE usage_time >= DATEADD(day, -7, CURRENT_TIMESTAMP())
GROUP BY 1
ORDER BY credits DESC;
```

## Available examples

| File | Focus | Notes |
| --- | --- | --- |
| `00_check_access.sql` | Access and view discovery | Read-only |
| `10_daily_credits.sql` | Daily usage by interface | Three historical interface views |
| `20_user_consumption.sql` | High-usage users | Snowsight |
| `30_conversation_consumption.sql` | High-usage conversations | Parent request grouping approximation |
| `40_interface_summary.sql` | Interface comparison | Three historical interface views |
| `50_model_token_breakdown.sql` | Token mix by model | Snowsight granular JSON |
| `60_credit_cost_estimate.sql` | Illustrative USD | Replace demo rate with verified AI credit rate |
| `70_limit_example.sql` | User limit | **Commented out, changes user state if enabled** |

## Key accuracy and cost notes

- Usage-history metrics are not always identical to billed charges. Snowflake currently documents newer sources including `SNOWFLAKE_COCO_USAGE_HISTORY`. Compare service coverage before summing different views to avoid double counting.
- `TOKEN_CREDITS` is a consumption measure; converting to USD requires an applicable contractual AI credit price. **Do not assume the standard virtual warehouse compute rate applies to AI credits.**
- Query execution itself also consumes warehouse credits; the examples do not calculate all associated platform charges.
- A request's parent ID is not always a full recursive conversation tree, so conversation grouping is a best-effort estimate.
- No account-level limits or quotas are applied by the reporting queries.
- **Privacy:** usage views can expose user names or metadata. Do not publish actual query results, internal usage patterns, or identifiable screenshots without authorization.

## Planned: Streamlit dashboard

A Streamlit in Snowflake dashboard may add filters, trends, user attribution, model mix, and a configurable cost conversion assumption. This is a roadmap item, **not an existing implemented feature**.

## Related article

[What I Learned About AI Consumption and Cost Management in Snowflake CoCo — Omid Karami](https://medium.com/@omid-karami/what-i-learned-about-ai-consumption-and-cost-management-in-snowflake-coco-79d3f16499a5)

## Official references

- [Snowflake AI cost management and governance](https://docs.snowflake.com/en/user-guide/snowflake-cortex/governance-and-availability/ai-cost-management-and-governance)
- [Snowflake Cortex AI pricing](https://docs.snowflake.com/en/user-guide/snowflake-cortex/pricing)
- [CoCo user budget sizing cookbook](https://docs.snowflake.com/en/developer-guide/cortex-ai-cookbook/coco-user-budget-sizing)

## License & disclaimer

MIT licensed. Snowflake is a trademark of Snowflake Inc. This independently maintained educational resource is not affiliated with or endorsed by Snowflake. Validate all scripts and privileges in a non-production environment before adapting them to real workloads.

## Contributing

Issues, feedback, and improvements are welcome. Contributions should include sample-only data, reproducible queries, and no credentials or internal account information.

Happy querying! ❄️
