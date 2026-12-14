# Sales Performance & Business Analytics

## Project Overview

The **Sales Performance & Business Analytics** project focuses on analyzing retail sales data to evaluate business performance, identify sales trends, and understand profitability across different regions, product categories, and customer segments.

The project uses Excel for initial data validation, MySQL for data analysis, and Microsoft Power BI to develop an interactive dashboard with key performance indicators and visualizations.

## Objectives

- Analyze overall sales, profit, quantity, and order performance.
- Evaluate sales and profitability across different regions.
- Identify top-performing products and product categories.
- Analyze monthly sales trends.
- Understand customer segment performance.
- Build an interactive dashboard to support data-driven business decisions.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Initial data inspection and validation |
| MySQL | Data querying and business analysis |
| Microsoft Power BI | Interactive dashboard and visualizations |
| DAX | Calculated measures and KPI development |

## Dataset

**Dataset:** Sample Superstore

The dataset contains retail sales transaction records with information about:

- Order ID and Order Date
- Customer and Customer Segment
- Product Category and Sub-Category
- Sales and Quantity
- Discount and Profit
- Region and State

**Dataset Statistics:**
- Total Records: 9,994
- Total Columns: 21
- Duplicate Records: 0 after cleaning
- Missing Values: 0 after cleaning

## Project Workflow

### 1. Data Cleaning and Validation

- Imported the Sample Superstore dataset.
- Inspected the dataset structure and data quality.
- Checked for missing values and duplicate records.
- Prepared the cleaned dataset for analysis.

### 2. SQL Analysis using MySQL

Created a MySQL database named `sales_analytics` and imported the dataset into the `orders` table.

Performed SQL analysis using queries covering:

1. Overall Sales and Profit Analysis
2. Regional Sales Performance
3. Category-wise Sales Analysis
4. Sub-Category Performance
5. Monthly Sales Trends
6. Yearly Sales Performance
7. Top 10 Products by Sales
8. Customer Segment Analysis
9. Discount Analysis
10. Loss-Making Products

### 3. Power BI Dashboard Development

Developed an interactive dashboard using Microsoft Power BI.

**Key Performance Indicators (KPIs):**

| KPI | Value |
|---|---:|
| Total Sales | 2,297,200.86 |
| Total Profit | 286,397.02 |
| Total Orders | 5,009 |
| Total Quantity | 37,873 |
| Profit Margin | 12.47% |

**DAX Measures:**

```dax
Total Sales =
SUM('sales_analytics orders'[Sales])

Total Profit =
SUM('sales_analytics orders'[Profit])

Total Orders =
DISTINCTCOUNT('sales_analytics orders'[Order ID])

Total Quantity =
SUM('sales_analytics orders'[Quantity])

Profit Margin =
DIVIDE([Total Profit], [Total Sales], 0)
```

**Dashboard Visualizations:**

1. Monthly Sales Trend – Line Chart
2. Regional Sales Performance – Bar Chart
3. Category-wise Sales – Donut Chart
4. Top 10 Products by Sales – Bar Chart
5. Customer Segment Analysis – Column Chart

**Interactive Filters (Slicers):**

- Year
- Region
- Category

The slicers allow users to filter the dashboard dynamically and explore sales performance across different business dimensions.

## Dashboard Preview

![Sales Performance Dashboard](Screenshots/Sales_Dashboard.png)

## Key Performance Summary

The analysis provides an overview of:

- Overall revenue and profitability.
- Sales distribution across regions and categories.
- Monthly and yearly sales patterns.
- Best-performing products.
- Customer segment contribution.
- The relationship between discounts and profitability.

## Project Structure

```text
Sales-Performance-Analytics/
│
├── Dataset/
│
├── Excel/
│
├── SQL/
│   └── Sales_Analysis.sql
│
├── PowerBI/
│   └── Sales_Dashboard.pbix
│
├── Screenshots/
│
├── Documentation/
│
└── README.md
```

## How to Explore the Project

1. Download or clone this repository.
2. Open the SQL file in MySQL Workbench to explore the analysis queries.
3. Open `Sales_Dashboard.pbix` using Microsoft Power BI Desktop.
4. Interact with the Year, Region, and Category slicers.
5. Explore the KPI cards and visualizations to understand business performance.

## Project Outcome

This project demonstrates practical experience in data cleaning, SQL-based analysis, DAX calculations, data visualization, and interactive dashboard development.

It provides an end-to-end view of a retail sales analytics workflow, from raw dataset preparation to business performance reporting.

---

**Project Category:** Data Analytics | Business Intelligence

**Technologies:** Excel | MySQL | Power BI | DAX