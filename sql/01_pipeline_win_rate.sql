-- Q1: Pipeline health — how many deals close, and how fast?
-- Business question: is the pipeline converting, and where does it stall?
SELECT
    deal_stage,
    COUNT(*)                                        AS deals,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM sales_pipeline), 1) AS pct_of_pipeline
FROM sales_pipeline
GROUP BY deal_stage
ORDER BY CASE deal_stage WHEN 'Prospecting' THEN 1 WHEN 'Engaging' THEN 2 WHEN 'Won' THEN 3 ELSE 4 END;

-- Win rate among closed deals, and average sales cycle (engage -> close)
SELECT
    SUM(CASE WHEN deal_stage = 'Won' THEN 1 ELSE 0 END)  AS won,
    SUM(CASE WHEN deal_stage = 'Lost' THEN 1 ELSE 0 END) AS lost,
    ROUND(100.0 * SUM(CASE WHEN deal_stage = 'Won' THEN 1 ELSE 0 END)
          / SUM(CASE WHEN deal_stage IN ('Won', 'Lost') THEN 1 ELSE 0 END), 1) AS win_rate_pct,
    ROUND(AVG(julianday(close_date) - julianday(engage_date)), 1)              AS avg_cycle_days_closed,
    ROUND(AVG(CASE WHEN deal_stage = 'Won' THEN julianday(close_date) - julianday(engage_date) END), 1) AS avg_cycle_days_won,
    ROUND(AVG(CASE WHEN deal_stage = 'Lost' THEN julianday(close_date) - julianday(engage_date) END), 1) AS avg_cycle_days_lost
FROM sales_pipeline
WHERE deal_stage IN ('Won', 'Lost');
