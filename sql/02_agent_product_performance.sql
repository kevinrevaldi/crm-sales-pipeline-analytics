-- Q2: Who and what sells — agent and product win rates and revenue
-- Business question: which agents/products should get more (or less) pipeline?
SELECT
    sp.sales_agent,
    st.manager,
    st.regional_office,
    COUNT(*)                                                        AS deals,
    SUM(CASE WHEN sp.deal_stage = 'Won' THEN 1 ELSE 0 END)          AS won,
    ROUND(100.0 * SUM(CASE WHEN sp.deal_stage = 'Won' THEN 1 ELSE 0 END)
          / NULLIF(SUM(CASE WHEN sp.deal_stage IN ('Won', 'Lost') THEN 1 ELSE 0 END), 0), 1) AS win_rate_pct,
    ROUND(SUM(CASE WHEN sp.deal_stage = 'Won' THEN CAST(sp.close_value AS REAL) ELSE 0 END), 0) AS revenue_usd,
    ROUND(AVG(CASE WHEN sp.deal_stage = 'Won' THEN CAST(sp.close_value AS REAL) END), 0)          AS avg_won_deal_usd
FROM sales_pipeline sp
LEFT JOIN sales_teams st ON st.sales_agent = sp.sales_agent
GROUP BY sp.sales_agent, st.manager, st.regional_office
ORDER BY revenue_usd DESC;

SELECT
    sp.product,
    p.series,
    CAST(p.sales_price AS REAL)                                     AS list_price_usd,
    COUNT(*)                                                        AS deals,
    SUM(CASE WHEN sp.deal_stage = 'Won' THEN 1 ELSE 0 END)          AS won,
    ROUND(100.0 * SUM(CASE WHEN sp.deal_stage = 'Won' THEN 1 ELSE 0 END)
          / NULLIF(SUM(CASE WHEN sp.deal_stage IN ('Won', 'Lost') THEN 1 ELSE 0 END), 0), 1) AS win_rate_pct,
    ROUND(SUM(CASE WHEN sp.deal_stage = 'Won' THEN CAST(sp.close_value AS REAL) ELSE 0 END), 0) AS revenue_usd,
    ROUND(AVG(CASE WHEN sp.deal_stage = 'Won' THEN CAST(sp.close_value AS REAL) END), 0)          AS avg_close_value_usd
FROM sales_pipeline sp
LEFT JOIN products p ON p.product = sp.product
GROUP BY sp.product, p.series, p.sales_price
ORDER BY revenue_usd DESC;
