# E-commerce Sales & Returns Analytics (2023–2025)

An end-to-end data analytics portfolio project exploring sales performance, product profitability, customer behaviour, payment performance, returns, refunds, and delivery operations for a **synthetic Indian e-commerce business**.

The project demonstrates a complete analytics workflow using **Python, MySQL, and Microsoft Power BI**—from raw data preparation and SQL-based business analysis to interactive dashboards.

> **Dataset note:** The data is synthetic and created for learning and portfolio demonstration. It does not represent the actual performance of a real retailer or the Indian e-commerce market.

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Business Objectives](#business-objectives)
3. [Tools and Technologies](#tools-and-technologies)
4. [Dataset Overview](#dataset-overview)
5. [Repository Structure](#repository-structure)
6. [Project Workflow](#project-workflow)
7. [Data Cleaning and Preparation](#data-cleaning-and-preparation)
8. [Database Design](#database-design)
9. [SQL Analysis](#sql-analysis)
10. [Power BI Dashboards](#power-bi-dashboards)
11. [Key Metrics and Definitions](#key-metrics-and-definitions)
12. [How to Run the Project](#how-to-run-the-project)
13. [Data Quality Notes and Limitations](#data-quality-notes-and-limitations)
14. [Skills Demonstrated](#skills-demonstrated)

---

## 1. Project Overview

The goal of this project is to analyse an e-commerce business across the 2023–2025 order period and turn transactional data into useful business insights.

The analysis covers:
- Sales trends, order volume, and average order value
- Product and category revenue, gross profit, and margins
- Customer acquisition, repeat purchasing, and customer value
- Payment methods and payment failures
- Returns, refund amounts, and return reasons
- Delivery timeliness and late-delivery patterns

The work is organised into three main stages:

1. **Python:** inspect, clean, validate, and prepare the source datasets.
2. **MySQL:** store the prepared data, establish a relational structure, and answer business questions using SQL.
3. **Power BI:** build an interactive report with KPI cards, charts, slicers, and page navigation.

## 2. Business Objectives

### Sales performance
- How are delivered sales and order volumes changing over time?
- Which months and years record the highest sales?
- What is the month-over-month sales growth?
- Which product categories and products contribute most to sales?

### Product performance
- Which products sell the most?
- Which categories generate the highest revenue and estimated gross profit?
- Which products have high sales but comparatively low margins?
- How do discounts and returns vary across products?

### Customer analytics
- How many registered customers have placed orders?
- What proportion of ordering customers are repeat customers?
- How does customer acquisition change over time?
- Which customers and states contribute the most delivered sales?

### Payments, returns, and delivery
- Which payment methods have the highest failure rates?
- What are the most common return reasons?
- Which reasons contribute most to refund value?
- Which states experience higher late-delivery rates?
- How do return rates compare between late and on-time deliveries?

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data inspection, cleaning, transformation, and validation |
| Pandas | Data manipulation and preparation |
| Jupyter Notebook | Documented data-cleaning workflow |
| MySQL | Relational database and SQL analysis |
| SQL | Joins, aggregations, CTEs, subqueries, CASE expressions, and window functions |
| Microsoft Power BI | Data modelling, DAX measures, interactive dashboards, and visual analysis |

## 4. Dataset Overview

The project uses six related CSV datasets.

| Dataset | Description | Records |
|---|---|---:|
| `customers.csv` | Customer details, location, and signup date | 5,000 |
| `products.csv` | Product, category, brand, cost, and list price | 500 |
| `orders.csv` | Order dates, status, shipping, delivery, and order values | 12,000 |
| `order_items.csv` | Products, quantities, discounts, and line totals per order | 18,350 |
| `payments.csv` | Payment dates, methods, statuses, and amounts | 12,000 |
| `refunds.csv` | Refund dates, reasons, statuses, and amounts | 336 |

**Period:** Orders are dated from 2023 through 2025. Customer signup dates include earlier registrations.

**Currency:** Indian Rupees (INR).

### Main fields

- **Customers:** customer ID, name, email, city, state, signup date
- **Products:** product ID, product name, category, subcategory, brand, unit cost, list price
- **Orders:** order ID, customer ID, order date, status, shipping location, expected delivery date, shipping date, delivery date, shipping fee, order total
- **Order items:** order-item ID, order ID, product ID, quantity, unit price, discount percentage, line total
- **Payments:** payment ID, order ID, payment date, payment method, payment status, amount
- **Refunds:** refund ID, order ID, refund date, refund reason, refund status, refund amount

## 5. Repository Structure

The repository is organised according to the actual project folders and files:

```text
Ecommerce_Sales_Returns_Analytics/
│
├── Dashboard_images/
│   └── Power BI dashboard screenshots
│
├── SQL/
│   ├── Sql_Queries(20261205-090601).sql
│   └── business_questions.sql
│
├── processed/
│   ├── customers_cleaned.csv
│   ├── products_cleaned.csv
│   ├── orders_cleaned.csv
│   ├── order_items_cleaned.csv
│   ├── payments_cleaned.csv
│   └── refunds_cleaned.csv
│
├── raw/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   ├── order_items.csv
│   ├── payments.csv
│   └── refunds.csv
│
├── Power BI.pbix
├── README.md
└── data_cleaning.ipynb
```

| File / Folder | Purpose |
|---|---|
| `Dashboard_images/` | Screenshots of the four completed Power BI dashboards |
| `SQL/` | Foundational SQL queries and business-focused analysis |
| `processed/` | Cleaned and prepared CSV datasets |
| `raw/` | Original source CSV datasets |
| `Power BI.pbix` | Power BI report containing the four dashboard pages |
| `README.md` | Project documentation and instructions |
| `data_cleaning.ipynb` | Jupyter Notebook documenting data inspection and cleaning |

## 6. Project Workflow

```text
raw/
  |
  v
data_cleaning.ipynb
Python and Pandas: inspect, clean, transform, validate
  |
  v
processed/
  |
  v
MySQL database: ecommerce_analysis
Import tables and perform SQL analysis
  |
  v
SQL/
Foundational queries and business questions
  |
  v
Power BI.pbix
Data model, relationships, DAX measures, report visuals
  |
  v
Dashboard_images/
Screenshots of the four completed dashboards
```

## 7. Data Cleaning and Preparation

The data preparation work is documented in `data_cleaning.ipynb`.

The notebook uses Pandas to inspect and prepare the six source datasets. The workflow includes:

1. Loading the CSV files into Pandas DataFrames.
2. Reviewing dataset dimensions, column names, data types, and summary statistics.
3. Checking missing values and duplicate records.
4. Converting date fields to appropriate date types.
5. Standardising text fields where required.
6. Creating a combined customer name from first and last name fields.
7. Checking numerical fields for invalid values, including negative quantities, prices, discounts, order totals, and refund amounts.
8. Preserving legitimate missing shipping and delivery dates where an order had not reached the relevant fulfilment stage.
9. Exporting the prepared datasets to the `processed/` folder.

Missing delivery-related dates should be interpreted in the context of order status; they should not automatically be treated as data errors.

## 8. Database Design

The MySQL database is named:

```sql
ecommerce_analysis
```

It contains six core tables: `customers`, `products`, `orders`, `order_items`, `payments`, and `refunds`.

### Main table relationships

```text
customers  1 ---- many  orders
orders     1 ---- many  order_items
products   1 ---- many  order_items
orders     1 ---- 1     payments
orders     1 ---- 1     refunds
```

The relationships connect customer, order, product, payment, and refund information for cross-functional analysis.

## 9. SQL Analysis

The `SQL/` folder contains two SQL scripts:

- `Sql_Queries(20261205-090601).sql` — foundational analysis questions.
- `business_questions.sql` — focused business analysis questions.

### Foundational analysis

The foundational SQL script contains 30 questions covering:
- Overall sales and order performance
- Order-status distribution
- Monthly order and sales trends
- Product and category performance
- Customer purchasing behaviour
- Customer geography and acquisition
- Payment methods and payment statuses
- Returns and refunds

### Business-focused analysis

The business analysis script contains 15 questions covering:

1. Monthly delivered sales and order-volume trends
2. Highest-sales months and years
3. Month-over-month delivered-sales growth
4. Top products by delivered sales value
5. Category revenue, estimated gross profit, and margin
6. High-sales products with low gross profit margins
7. Top customers by delivered sales
8. Repeat-customer percentage
9. Delivered sales contribution from repeat customers
10. Return-rate variation by product category
11. Products with the highest order-level return rates
12. Refund value by return reason
13. Payment failure rates by payment method
14. Late-delivery rates by state
15. Return-rate comparison for late and on-time delivered orders

SQL concepts used include `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, aggregate functions, joins, `CASE WHEN`, subqueries, CTEs, `HAVING`, window functions such as `LAG()` and `RANK()`, and percentage calculations.

## 10. Power BI Dashboards

The `Power BI.pbix` file contains four dashboard pages.

### 1. Executive Sales Overview

**Focus:** High-level sales and order performance.

Includes:
- Total delivered sales
- Total orders
- Average order value
- Return rate
- Monthly delivered-sales trend
- Delivered sales by product category
- Top products by delivered sales
- Order-status distribution
- Year and month filters
- Year-over-year sales growth KPI

### 2. Product Performance

**Focus:** Product and category contribution, profitability, and discount patterns.

Includes:
- Product delivered revenue
- Estimated product gross profit
- Product profit margin percentage
- Delivered units sold
- Delivered revenue by category
- Top products by revenue and gross profit
- Product revenue versus margin analysis
- Product return-rate comparison
- Discount analysis

### 3. Customer Analytics

**Focus:** Customer acquisition, repeat purchasing, and customer contribution.

Includes:
- Total registered customers
- Repeat customers
- Repeat-customer rate
- Average orders per ordering customer
- Monthly customer acquisition
- Customer segment distribution
- Top customers by delivered sales
- Revenue comparison for repeat and one-time customers
- Customer distribution by state

### 4. Returns & Delivery Performance

**Focus:** Refunds, return patterns, and delivery operations.

Includes:
- Returned orders
- Return rate
- Processed refund amount
- Late-delivery rate
- Refund value by return reason
- States with higher late-delivery rates
- Return rate by product category
- Monthly refund trend
- Monthly late versus on-time delivery performance

The report includes page navigation and slicers to support interactive exploration. Measures and visuals respond to the relevant filter context.

## 11. Key Metrics and Definitions

| Metric | Definition used in the project |
|---|---|
| Delivered sales | Sales associated with orders whose status is `Delivered`; the source field used depends on the visual or measure |
| Average order value (AOV) | Delivered sales divided by the relevant delivered-order count when using a delivered-sales measure |
| Estimated gross profit | Sum of `(unit selling price - unit cost) × quantity` for the selected order items |
| Profit margin % | Estimated gross profit divided by the corresponding product revenue |
| Repeat customer | A customer with more than one order under the measure's selected order-status scope |
| Return rate | Returned orders divided by the eligible order population defined by the relevant measure |
| Payment failure rate | Failed payments divided by total payments in the selected payment-method context |
| Late delivery | A delivered order whose delivery date is later than its expected delivery date |
| Late delivery rate | Late delivered orders divided by total delivered orders |
| Refund amount | Refund value filtered to the relevant refund status, where specified |

Always check the measure and filter context when comparing values between SQL outputs and Power BI visuals. Different analyses may use order totals, order-item line totals, or refund amounts, which do not necessarily have identical scopes.

## 12. How to Run the Project

### Prerequisites

- Python 3.x
- Jupyter Notebook
- Pandas
- MySQL Server and MySQL Workbench (or another MySQL client)
- Microsoft Power BI Desktop

### Step 1 — Obtain the datasets

The original CSV files are stored in `raw/`. The cleaned datasets are stored in `processed/`.

### Step 2 — Run the cleaning notebook

Open `data_cleaning.ipynb` in Jupyter Notebook.

Install Pandas if required:

```bash
pip install pandas
```

Update the input and output directory paths in the notebook to match your local project location. Run the notebook cells to prepare the datasets.

### Step 3 — Create the MySQL database

In MySQL Workbench, create and select the database:

```sql
CREATE DATABASE ecommerce_analysis;
USE ecommerce_analysis;
```

Create or import the six tables using the prepared CSV files in `processed/`. Ensure that primary keys, foreign keys, column data types, and date fields are configured appropriately.

### Step 4 — Run the SQL analysis

Open the SQL scripts from the `SQL/` folder in MySQL Workbench after importing the tables:

1. Run `Sql_Queries(20261205-090601).sql` for the foundational analysis.
2. Run `business_questions.sql` for the business-focused questions.

### Step 5 — Open the Power BI report

Open `Power BI.pbix` in Microsoft Power BI Desktop.

If required, update the data-source connection to your local MySQL instance. Refresh the data after confirming the database connection and table relationships.

## 13. Data Quality Notes and Limitations

- The dataset is synthetic. Findings are intended to demonstrate analytical methods, not to describe a real company's performance.
- Missing shipping and delivery dates can be valid for orders that have not shipped or been delivered.
- Estimated gross profit is based on selling price and product unit cost. It does not include operating expenses, marketing costs, taxes, or other overheads.
- Product and category return rates can be order-level proxies when an order contains multiple products or categories. They should not be interpreted as exact item-level return rates.
- A comparison between late-delivery and return rates shows an association in the data; it does not establish that late delivery causes returns.
- Sales totals may differ between visuals when one calculation uses `orders.order_total_inr` and another uses `order_items.line_total_inr`. Shipping fees and calculation scope can also affect reconciliation.
- Payment and refund statuses should be interpreted separately. A cancelled order with a paid payment status may require a business-process review rather than an automatic data correction.
- Results can change with date, state, category, customer, and other report filters.

## 14. Skills Demonstrated

- Data understanding and exploratory analysis
- Data cleaning and validation with Python and Pandas
- Relational database concepts and MySQL
- SQL querying and business problem solving
- Joins, CTEs, subqueries, conditional aggregation, and window functions
- Data modelling and table relationships
- DAX measures and time-based calculations
- Power BI dashboard design and data storytelling
- Translating business questions into measurable KPIs
- Interpreting analytical results with appropriate caveats

---

**Portfolio project:** E-commerce Sales & Returns Analytics  
**Technology stack:** Python | Pandas | MySQL | SQL | Power BI  
**Data period:** 2023–2025  
**Currency:** INR  
**Dataset:** Synthetic
