# Olist Brazilian E-Commerce — End-to-End Data Analytics Portfolio Project

## 📌 Project Overview
An end-to-end data analytics project examining the **Olist Brazilian E-Commerce** marketplace using **MySQL**, **Microsoft Excel**, and **Power BI**. The goal is to answer four core business questions covering revenue growth, the impact of delivery delays on customer satisfaction, shipping cost friction by state, and payment behavior.

---

## 🛠️ Tech Stack & Workflow
* **SQL (MySQL Workbench):** Loaded 8 relational tables (~550k records) and built 4 reusable analytical views (`vw_monthly_sales`, `vw_delivery_reviews`, `vw_state_performance`, `vw_payments_summary`).
* **Microsoft Excel:** Performed state-level logistics auditing, calculated key ratios (`freight_to_price_pct`, `cancel_rate_pct`), and built a **What-If simulation** evaluating a 15% freight subsidy.
* **Power BI Desktop:** Designed an interactive 2-page executive dashboard (*Executive Summary* and *Logistics & Payments*) aligned with Olist's corporate branding (`#0052CC`).

---

## 📊 Key Business Insights

### 1. Revenue Growth & Seasonality
* **Total Revenue:** ~$9.5M across ~71K delivered orders with an **Average Order Value (AOV)** of **$135.12**.
* **Seasonality Peak:** Strong growth throughout 2017 peaking in **November 2017** (>$0.9M, driven by *Black Friday*).
* **Top Categories:** `health_beauty`, `bed_bath_table`, `sports_leisure`, `computers_accessories`, and `watches_gifts`.

### 2. Impact of Delivery Delays on Customer Reviews
* **Overall Avg Review Score:** **4.17 / 5.0**.
* **On-Time Deliveries:** **4.3 / 5.0**.
* **Delayed Deliveries:** **2.5 / 5.0** — a **1.8-point drop** confirming that on-time fulfillment is a primary driver of customer satisfaction.

### 3. State-Level Logistics & Freight Analysis (*Excel + SQL*)
* **São Paulo (`SP`)** is the core market (**41,746 orders** and **~$5.2M** in revenue) with the lowest average freight (**$15.15**, 14% of product price) and the lowest average item price (**$109.65**), reflecting high-volume local purchases.
* **Roraima (`RR`)** shows the highest relative shipping burden (**$42.98**, 29% of product price), but its low volume (**46 orders**) makes it an outlier with minimal aggregate impact (~$297 total estimated savings under a 15% subsidy).
* **High-Impact Opportunity:** **Paraíba (`PB`)** and **Piauí (`PI`)** combine over 1,000 orders with high freight costs (**22%–24%** of product price). A 15% freight subsidy in those two states represents **~$6,340 in aggregate customer savings**.

### 4. Payment Methods & Installments
* **Credit cards (`credit_card`)** dominate payment volume (~$12.1M), followed by *boleto* (~$2.8M).
* While **1-installment** purchases lead in volume (~25K orders), there is strong adoption of **2 to 10 installments** (including a notable spike at **10 installments**, ~5K high-ticket orders).

---

## 💡 Strategic Recommendations
1. **Prioritize on-time delivery over broad discounting:** Reducing delayed orders directly protects marketplace ratings (moving scores from 2.5 back toward 4.3).
2. **Target freight subsidies in high-impact states (`PB`, `PI`, `PE`, `CE`):** Rather than uniform subsidies or focusing on low-volume outliers like `RR`, concentrate shipping incentives on mid-volume markets with high ticket values and proven freight friction.
3. **Maintain flexible installment options:** Keep 2-to-10 installment plans available to support conversion across higher-priced product categories.

---

## 🖼️ Dashboard Previews (Power BI)

### Page 1: Executive Summary
![Executive Summary](executive_summary.png)

### Page 2: Logistics & Payments
![Logistics & Payments](logistics_payments.png)

---

## 📂 Repository Structure
```text
├── 01_schema_and_data_load.sql
├── 02_business_analysis_views.sql
├── olist_excel_analysis.xlsx
├── olist_dashboard.pbix
├── executive_summary.png
├── logistics_payments.png
└── README.md
