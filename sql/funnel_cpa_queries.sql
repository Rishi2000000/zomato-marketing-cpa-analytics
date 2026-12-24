-- Verified SQL queries for Zomato Consumer Behavior & Marketing CPA Analytics

-- 1. Marketing Funnel & Channel CPA / ROAS Summary
SELECT
    channel,
    COUNT(*) AS total_sessions,
    SUM(added_to_cart) AS cart_adds,
    SUM(completed_order) AS orders,
    ROUND(100.0 * SUM(completed_order) / COUNT(*), 2) AS session_to_order_pct,
    ROUND(SUM(session_marketing_cost) / NULLIF(SUM(completed_order), 0), 2) AS cpa_inr,
    ROUND(SUM(net_revenue) / NULLIF(SUM(session_marketing_cost), 0), 2) AS roas
FROM zomato_orders
GROUP BY channel
ORDER BY session_to_order_pct DESC;

-- 2. Peak Meal Window Conversion Ranking
WITH window_perf AS (
    SELECT
        meal_window,
        COUNT(*) AS sessions,
        SUM(completed_order) AS orders,
        ROUND(SUM(net_revenue), 2) AS net_revenue
    FROM zomato_orders
    GROUP BY meal_window
)
SELECT
    meal_window,
    sessions,
    orders,
    ROUND(100.0 * orders / sessions, 2) AS conversion_pct,
    net_revenue,
    RANK() OVER (ORDER BY orders DESC) AS volume_rank
FROM window_perf;

-- 3. High-Conversion Cuisine Categories by Discount Tier
SELECT
    cuisine,
    CASE WHEN discount_pct >= 15 THEN '15%+ Promo' ELSE 'Low/No Promo' END AS promo_tier,
    COUNT(*) AS sessions,
    SUM(completed_order) AS orders,
    ROUND(100.0 * AVG(completed_order), 2) AS conversion_pct,
    ROUND(AVG(CASE WHEN completed_order = 1 THEN net_revenue END), 2) AS avg_net_aov
FROM zomato_orders
GROUP BY 1, 2
ORDER BY conversion_pct DESC;
