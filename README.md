# BFSI credit card churn and revenue at risk analysis

End to end banking analytics project investigating customer attrition drivers across **10,127 credit card accounts** using **Python, MySQL, and Power BI**.

## Executive Dashboard
![Dashboard Overview](Dashboard/dashboard_overview.png)

## Executive summary (SQL detective findings)
- **Overall attrition and exposure:** **16.07%** churn rate (**1,627 attrited customers**), putting **₹28.74 Lakhs** in estimated annual revenue at risk.
- **Volume vs Rate trap across card tiers:**
  - **Blue cards** drive **81.6% of total revenue loss (₹23.46 Lakhs)** due to customer volume (9,436 accounts; 16.10% churn).
  - **Platinum cards** exhibit the highest attrition rate at **25.00%**, followed by **Gold** at **18.10%**.
- **Early warning behavioral signals:** churn accelerates sharply once card inactivity reaches **2–3 months** or customer support interactions exceed **3 contacts** in 12 months.
- **Priority win back segment:** identified top 10 high value churned Platinum and Gold accounts generating **₹7,627–₹15,115/year** per customer (`clientnum` `709319658` leads at ₹15,115.22).

## Repository structure
- `data/` — Raw banking dataset and cleaned customer churn CSV.
- `scripts/` — Python data cleaning and `est_annual_revenue` feature engineering script.
- `sql/credit_card_churn_detective.sql` — 5-round MySQL investigative queries (window functions, conditional aggregation, segmentation, and win back ranking).
- `Dashboard/` – Power BI report (`Card churn analysis.pbix`) and executive dashboard screenshot (`dashboard_overview.png`).
