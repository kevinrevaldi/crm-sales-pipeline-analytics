-- Q3: Where the money is — sector performance and open-pipeline forecast
-- Business question: which sectors close best, and what is the open pipeline worth?
SELECT
    a.sector,
    COUNT(*)                                                        AS deals,
    SUM(CASE WHEN sp.deal_stage = 'Won' THEN 1 ELSE 0 END)          AS won,
    ROUND(100.0 * SUM(CASE WHEN sp.deal_stage = 'Won' THEN 1 ELSE 0 END)
          / NULLIF(SUM(CASE WHEN sp.deal_stage IN ('Won', 'Lost') THEN 1 ELSE 0 END), 0), 1) AS win_rate_pct,
    ROUND(SUM(CASE WHEN sp.deal_stage = 'Won' THEN CAST(sp.close_value AS REAL) ELSE 0 END), 0) AS revenue_usd,
    ROUND(AVG(CASE WHEN sp.deal_stage = 'Won' THEN CAST(sp.close_value AS REAL) END), 0)          AS avg_won_deal_usd
FROM sales_pipeline sp
LEFT JOIN accounts a ON a.account = sp.account
WHERE a.sector IS NOT NULL AND a.sector <> ''
GROUP BY a.sector
ORDER BY revenue_usd DESC;

-- Open pipeline forecast: value open deals at each product's average won close value,
-- weighted by the overall closed-deal win rate
WITH product_avg AS (
    SELECT product, AVG(CAST(close_value AS REAL)) AS avg_won_value
    FROM sales_pipeline WHERE deal_stage = 'Won' GROUP BY product
),
overall AS (
    SELECT 1.0 * SUM(CASE WHEN deal_stage = 'Won' THEN 1 ELSE 0 END)
           / SUM(CASE WHEN deal_stage IN ('Won', 'Lost') THEN 1 ELSE 0 END) AS win_rate
    FROM sales_pipeline
)
SELECT
    sp.deal_stage,
    COUNT(*)                                                        AS open_deals,
    ROUND(SUM(pa.avg_won_value), 0)                                 AS gross_pipeline_value_usd,
    ROUND(SUM(pa.avg_won_value) * (SELECT win_rate FROM overall), 0) AS weighted_forecast_usd
FROM sales_pipeline sp
JOIN product_avg pa ON pa.product = sp.product
WHERE sp.deal_stage IN ('Prospecting', 'Engaging')
GROUP BY sp.deal_stage
ORDER BY CASE sp.deal_stage WHEN 'Engaging' THEN 1 ELSE 2 END;

-- Quarterly won revenue trend
SELECT
    substr(close_date, 1, 4) || '-Q' || ((CAST(substr(close_date, 6, 2) AS INTEGER) - 1) / 3 + 1) AS quarter,
    COUNT(*)                                                        AS won_deals,
    ROUND(SUM(CAST(close_value AS REAL)), 0)                        AS revenue_usd
FROM sales_pipeline
WHERE deal_stage = 'Won' AND close_date <> ''
GROUP BY quarter
ORDER BY quarter;
