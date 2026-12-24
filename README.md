# Zomato Consumer Behavior & Marketing CPA Analytics

> **Live Interactive Dashboard:** [https://rishikumar-sudo.github.io/demos/zomato-marketing-cpa-analytics/](https://rishikumar-sudo.github.io/demos/zomato-marketing-cpa-analytics/)

Customer segmentation (RFM), meal-window demand analysis, and marketing funnel CPA/ROI modeling across **10,500 sessions** and **5,105 completed orders**.

## Key Findings
- **Funnel Baseline:** **48.62%** overall session-to-order conversion generating **INR 2,000,734.07** net revenue at **INR 35.34** blended CPA.
- **Peak Windows & Categories:** Dinner (`19-23`) and Lunch (`12-15`) drive peak order volume; high-converting categories expand markedly under targeted promo tiers.
- **Budget Reallocation Impact:** Shifting 15% of higher-CPA off-peak paid spend toward CRM retargeting and peak meal windows reduces blended CPA by **14.7%** (`INR 35.34 -> INR 30.13`) and lifts campaign ROI by **26.5%** (`188.35% -> 238.22%`).

## Tech Stack & Structure
- **Languages & Tools:** Python, Pandas, NumPy, SQLite (`sql/funnel_cpa_queries.sql`), RFM Segmentation
- `src/marketing_analytics.py` — Funnel, RFM & budget reallocation pipeline
- `sql/funnel_cpa_queries.sql` — Channel attribution & peak window ranking queries
- `docs/index.html` — Live interactive dashboard

## Run Locally
```bash
pip install -r requirements.txt
python src/marketing_analytics.py
```
