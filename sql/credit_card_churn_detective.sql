USE credit_card_db;

-- Detective round 1: Overall churn rate and revenue at risk
SELECT 
    attrition_flag,
    COUNT(*) AS customer_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pct_of_base,
    ROUND(AVG(est_annual_revenue), 2) AS avg_annual_rev_inr,
    ROUND(SUM(est_annual_revenue) / 100000, 2) AS total_annual_rev_lakhs
FROM credit_card_churn_clean
GROUP BY attrition_flag;

-- Detective round 2: churn and revenue lost by card category
SELECT card_category,
COUNT(*) AS total_customers,
COUNT(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 END) AS churned_customers,
ROUND(SUM(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
ROUND(SUM(CASE WHEN attrition_flag = 'Attrited Customer' THEN est_annual_revenue ELSE 0 END) / 100000, 2) AS lost_rev_lakhs
FROM credit_card_churn_clean
GROUP BY card_category
ORDER BY lost_rev_lakhs DESC;

-- Detective round 3:chhurn rate by months inactive (behavioral early warning)
SELECT months_inactive_12_mon,
COUNT(*) AS total_customers,
COUNT(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 END) AS churned_customers,
ROUND(SUM(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM credit_card_churn_clean
GROUP BY months_inactive_12_mon
ORDER BY months_inactive_12_mon ASC;

-- Detective round 4: churn rate by customer service contacts
SELECT contacts_count_12_mon,
    COUNT(*) AS total_customers,
    COUNT(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 END) AS churned_customers,
    ROUND(SUM(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM credit_card_churn_clean
GROUP BY contacts_count_12_mon
ORDER BY contacts_count_12_mon ASC;

-- Detective round 5: Top 10 high value churned customers (immediate win back list)
SELECT clientnum,
    card_category,
    income_category,
    credit_limit,
    total_trans_amt,
    est_annual_revenue
FROM credit_card_churn_clean
WHERE attrition_flag = 'Attrited Customer'
ORDER BY est_annual_revenue DESC
LIMIT 10;
