# Online Retail Sales & Customer Overview (Dec 2010 – Dec 2011)

An interactive Tableau Public dashboard analyzing a year of online retail transactions to surface revenue trends, top-performing markets, and best-selling physical products.

🔗 **Live Dashboard:** [View on Tableau Public](YOUR_TABLEAU_PUBLIC_URL_HERE)

![Dashboard Preview](Dashboard.png)

---

## Executive Summary

| Metric | Global Total | United Kingdom (Top Market) |
| :--- | :---: | :---: |
| **Total Revenue** | £10,642,110.80 | £9,001,744.09 (84.6%) |
| **Total Orders** | 19,959 | 18,018 |
| **Known Customers** | 4,338 | 3,920 |

*Note: Known Customers excludes guest/unidentified transactions (`Customer ID = 0`).*

---

## Key Insights

* **Heavy UK Concentration:** The United Kingdom generates **£9.00M** (~84.6% of total revenue) across **18,018 orders**, far ahead of the next largest markets—Netherlands (£285K), EIRE (£283K), Germany (£229K), and France (£210K).
* **Strong Q4 Seasonality:** Monthly revenue climbs sharply from September through November 2011, peaking at roughly **£1.5M in November 2011** before dipping in December (partial month data).
* **Top Physical Products:** After excluding non-product fee/adjustment entries (`POST`, `M`, and `DOT`), global top sellers are led by **Regency Cakestand 3 Tier** (£174,157) and **Paper Craft, Little Birdie** (£168,470). Within the UK specifically, **Paper Craft, Little Birdie** ranks #1 (£168,470).

---

## Dashboard Features

* **3 KPI Summary Cards:** Total Revenue, Known Customers (Distinct Count), and Total Orders (Distinct Count).
* **Monthly Revenue Trend:** Line chart tracking revenue performance from `2010-12` through `2011-12`.
* **Top 10 Countries:** Ranked horizontal bar chart with **Use as Filter** enabled—clicking any country dynamically cross-filters the KPIs, monthly trend, and top products.
* **Top 10 Products:** Ranked horizontal bar chart using a **Context Filter** on `Stock Code` to exclude non-product entries (`POST`, `M`, `DOT`) before calculating the Top 10 physical items.

---

## Repository Contents

* **`Dashboard.png`** — Preview screenshot of the Tableau Public dashboard.
* **`01_data_cleaning_eda.ipynb`** — Python Jupyter notebook used for data cleaning and exploratory analysis.
* **`online_retail_cleaned.rar`** — Compressed cleaned dataset (Dec 2010 – Dec 2011 transactions).

---

## Tools & Techniques

* **Data Cleaning & EDA:** Python (Jupyter Notebook)
* **Visualization:** Tableau Public
* **Key Techniques:** Distinct Count aggregations, Exclude filters, Context Filters + Top-N filtering, Dashboard Action Filtering (`Use as Filter`)
