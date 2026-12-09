# 🇨🇿 SQL Data Analytics: Czech E-Commerce & Logistics
[![Database](https://img.shields.io/badge/Database-PostgreSQL-blue?logo=postgresql)](https://www.postgresql.org/)
[![Tool](https://img.shields.io/badge/Tool-DBeaver-orange?logo=dbeaver)](https://dbeaver.io/)
[![Market](https://img.shields.io/badge/Market-Czech%20Republic%20(CZ)-red)](https://en.wikipedia.org/wiki/Czech_Republic)

A hands-on relational database data analytics project built in **PostgreSQL**, evaluating sales, customer loyalty, logistics, and customer support performance for an online retail store (e-shop).

## 📌 Project Context & Dataset Origin

* **Dataset Source:** [DatabaseSample.com — E-Commerce Logistics Analytics](https://databasesample.com/datasets/e-commerce-logistics-analytics)
* **Data Nature:** Synthetic dataset designed to practice real-world e-commerce logistics and transactional analysis.
* **My Contribution:** I took the baseline dataset, adapted and localized it to reflect the Czech retail market, and restructured the database schema to enable comprehensive multi-table analysis across 8 specific business questions.

## 🛠️ Data Preparation & Enrichment (DDL)

To make the analysis realistic and align the data with real Czech retail operations, I performed the following schema and data updates:

1. **Czech Market Localization:**
   * Distributed customers across major Czech regional hubs: *Praha, Brno, Ostrava, Plzeň, Liberec*.
   * Localized logistics partners to real providers operating in Czechia: *Zásilkovna, PPL, Česká pošta, Osobní odběr (AlzaBox)*.
   * Introduced typical Czech payment methods: *Dobírka* (Cash on Delivery), *Platba kartou online* (Online Card), *Bankovní převod* (Bank Transfer), and *Apple Pay / Google Pay*.

2. **Resolving the Many-to-Many Relationship (`order_items`):**
   * *Problem:* The raw dataset lacked a connection between orders and products, making it impossible to analyze which items were purchased in which order.
   * *Solution:* Created a junction table `order_items` with primary/foreign key constraints (`FOREIGN KEY`) linking `orders` and `products`, populating it with unit prices and quantities.
3. **ER Diagram Setup:** Connected all tables in DBeaver and generated a relational schema.

![Database ER Diagram](images/ER_diagram.png)

## 📊 Business Questions & SQL Analytical Results

Below are the 8 analytical business questions, PostgreSQL queries, and results. Click each section to expand the query and view the outcome.

### 1. Identifying Most Loyal Customers (VIP Segment)
**Business Question:** Find customers who have placed 3 or more orders.

<details>
<summary><b>👁️ View SQL Query & Result</b></summary> 
  
#### Results Screenshot:
![Loyal Customers](images/results/query_7.png)

> **💡 Analytical Insight:**  
> **Identified repeat customers with $\ge 3$ orders. This segment forms the core target audience for retention campaigns, early-access promotions, and loyalty programs.

</details>

### 2. Payment Method Popularity by City
**Business Question:** Which payment methods are popular in specific cities?

<details>
<summary><b>👁️ View SQL Query & Result</b></summary> 
  
#### Results Screenshot:
![Payment_Method](images/results/query_8.png)

> **💡 Analytical Insight:**  
> **Insight: High-Ticket Dominance: Bankovní převod (Bank Transfer) disproportionately handles the largest transaction volumes and highest order values, especially in major cities. Customers prefer bank transfers for high-ticket purchases.
High-Frequency, Lower-Value: Dobírka (COD) and Online Cards / Mobile Wallets handle significantly lower average order values (smaller baskets), despite being very frequent.
Actionable Takeaway: Payment methods directly correlate with basket size, not just geography. Checkout should optimize bank transfer flows specifically for high-value orders (e.g., instant QR payments via QR platba), while prioritizing quick mobile payments and Dobírka for low-to-mid value items.

</details>

### 3. Identifying Most Loyal Customers (VIP Segment)
**Business Question:** Find customers who have placed 3 or more orders.

<details>
<summary><b>👁️ View SQL Query & Result</b></summary> 
  
#### Results Screenshot:
![Loyal Customers](images/results/query_9.png)

> **💡 Analytical Insight:**  
> **
