# Olist E-Commerce Sales & Customer Experience Analysis

A complete end-to-end Data Analytics project using **PostgreSQL** and **Power BI** to analyze sales performance, customer behavior, delivery efficiency, and customer satisfaction using the Brazilian Olist E-Commerce dataset.

## Table of Contents

- Project Overview
- Business Problem
- Tools & Skills Used
- Dataset
- SQL Workflow
- Dashboard 1 – Executive Sales Overview
- Dashboard 2 – Customer Experience & Delivery Analysis
- Business Recommendations
- Repository Structure
- Project Highlights
- Author

---

## Project Overview

This project analyzes the Brazilian Olist E-Commerce dataset to answer business questions related to revenue growth, customer retention, operational performance, and customer experience.

The analysis was performed using **PostgreSQL** for data exploration and business analysis, followed by **Power BI** for interactive dashboard development and business storytelling.

---

## Dashboard Preview

### Executive Sales Overview

<img src="Dashboard/Executive_Sales_Overview.png" width="100%">

### Customer Experience & Delivery Analysis

<img src="Dashboard/Customer_Experience_Analysis.png" width="100%">

---

## Business Problem

Olist has achieved strong sales growth and a high order completion rate. However, customer retention remains extremely low, while delivery performance continues to influence customer satisfaction.

The objective of this project is to identify revenue drivers, customer purchasing behavior, delivery efficiency, and operational challenges to support long-term business growth.

---

## Executive Summary

This analysis shows that Olist has achieved strong revenue growth driven primarily by new customer acquisition. However, only about 3% of customers make repeat purchases, making customer retention the biggest long-term business challenge.

The analysis also reveals that delivery performance has a significant impact on customer satisfaction, while São Paulo remains the company's largest revenue-generating market.

---

## Tools & Skills Used

* PostgreSQL
* SQL
* Power BI
* DAX
* Data Modeling
* Data Cleaning
* Data Visualization
* Business Intelligence
* Dashboard Design
* Business Storytelling

---

## Dataset

**Brazilian E-Commerce Public Dataset by Olist**

Kaggle Dataset:
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

---

## SQL Workflow

The SQL analysis was completed in three stages:

### 1. Data Exploration
- Data quality checks
- Missing value analysis
- Order status exploration
- Product exploration

### 2. Business Analysis
- Revenue analysis
- Product performance
- Payment analysis
- Customer analysis
- Geographic analysis

### 3. Advanced Analysis
- Customer retention
- Delivery performance
- Customer satisfaction
- Repeat purchase analysis
- Business KPI generation

---

# Dashboard 1 – Executive Sales Overview

### KPIs

* Total Revenue
* Total Orders
* Total Customers
* Average Order Value
* Average Review Score
* Repeat Purchase Rate
* Average Delivery Days

### Key Insights

* Total Revenue reached **R$16.01M** from approximately **99K orders**.
* São Paulo generated the highest revenue, contributing nearly one-third of total sales.
* Health & Beauty and Watches & Gifts were the highest revenue-generating product categories.
* Credit Card accounted for the majority of customer payments.
* Nearly **98%** of all orders were successfully delivered.
* Repeat Purchase Rate is only **3.03%**, indicating that revenue growth relies primarily on new customer acquisition.

---

# Dashboard 2 – Customer Experience & Delivery Analysis

### KPIs

* Total Reviews
* Average Review Score
* Positive Review Percentage
* Average Delivery Days
* Median Delivery Days
* Repeat Purchase Rate

### Key Insights

* Average customer review score is **4.09/5**.
* Approximately **77%** of customer reviews are positive (4-star and 5-star).
* Customer satisfaction declines significantly when delivery exceeds **30 days**.
* Average delivery time is **12.5 days**.
* Delivery performance varies noticeably across states.
* Low repeat purchase rate suggests customer retention is the primary long-term business challenge.

---

# Business Recommendations

* Improve customer retention through loyalty programs and personalized marketing campaigns.
* Reduce delivery time in slower-performing regions by optimizing logistics.
* Continue investing in high-performing product categories such as Health & Beauty and Watches & Gifts.
* Reduce dependency on São Paulo by expanding sales efforts across other states.
* Investigate factors contributing to the low repeat purchase rate and improve post-purchase engagement.

---

# Repository Structure

```text
Olist-Ecommerce-Analysis/
│
├── Dashboard/
│   ├── Executive_Sales_Overview.png
│   └── Customer_Experience_Analysis.png
│
├── Dataset/
│   └── dataset_link.md
│
├── Power BI/
│   └── Olist_Ecommerce_Analysis.pbix
│
├── SQL/
│   ├── 01_data_exploration.sql
│   ├── 02_business_analysis.sql
│   └── 03_advanced_analysis.sql
│
└── README.md
```

---

# Project Highlights

* End-to-end SQL + Power BI project
* Relational database modeling
* Interactive dashboards
* Custom DAX measures
* Business KPI development
* Drill-through tooltips
* Cross-filtering
* Business recommendations based on data

---

## Project Outcomes

- Built a relational PostgreSQL database using multiple linked tables.
- Developed reusable SQL scripts for business analysis.
- Connected PostgreSQL directly to Power BI.
- Created two interactive business dashboards.
- Generated actionable business recommendations based on data.

---

# Author

**Praveen Saroj**

GitHub: https://github.com/praveensaroj

LinkedIn: https://www.linkedin.com/in/praveensaroj/



