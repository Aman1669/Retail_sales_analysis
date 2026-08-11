# Retail Sales Analysis using Python

## Project Overview

This project performs an end-to-end **Retail Sales Data Analysis** using Python in Jupyter Notebook. It starts with a raw sales CSV file, cleans and prepares the data, performs exploratory and business analysis, creates visualizations, and generates useful business insights.

The main notebook is:

```text
retail_analysis.ipynb
```

## Dataset

The raw dataset contains these columns:

| Column | Description |
|---|---|
| `order_id` | Unique order identifier |
| `order_date` | Order date |
| `customer_id` | Customer identifier |
| `region` | Sales region |
| `channel` | Sales channel |
| `category` | Product category |
| `product` | Product name |
| `quantity` | Number of units ordered |
| `unit_price` | Price per unit |

### Derived Columns

The notebook creates:

| Column | Description |
|---|---|
| `revenue` | `quantity × unit_price` |
| `year` | Year extracted from order date |
| `month` | Month number |
| `month_name` | Month name |
| `quarter` | Quarter number |

> The raw dataset does not contain `sales`, `profit`, or `discount` columns. Revenue is calculated from `quantity × unit_price`.

## Project Workflow

```text
raw_sales.csv
      ↓
Load into Jupyter
      ↓
Data inspection
      ↓
Data cleaning
      ↓
Feature engineering
      ↓
Revenue calculation
      ↓
Exploratory Data Analysis
      ↓
Business analysis
      ↓
Visualization
      ↓
Business insights
      ↓
clean_sales.csv
      ↓
PostgreSQL / SQL analysis
```

## 1. Data Loading

```python
import pandas as pd

df = pd.read_csv("../data/raw_sales.csv")
```

Basic inspection:

```python
df.head()
df.shape
df.info()
df.columns.tolist()
```

## 2. Data Cleaning

The notebook checks and cleans:

- Missing values
- Duplicate records
- Data types
- Invalid dates
- Invalid numeric values
- Negative quantities
- Invalid prices
- Whitespace in text fields
- Category/channel/region consistency

### Missing Values

```python
df.isnull().sum()
```

### Duplicate Records

```python
df.duplicated().sum()
```

### Negative Quantity

```python
df[df["quantity"] < 0]
```

If negative quantities are treated as invalid completed-sale records:

```python
df = df[df["quantity"] > 0].copy()
```

## 3. Revenue Calculation

The dataset does not contain a direct revenue/sales column.

Revenue is calculated as:

```text
Revenue = Quantity × Unit Price
```

Python:

```python
df["revenue"] = df["quantity"] * df["unit_price"]
```

## 4. Date Feature Engineering

```python
df["order_date"] = pd.to_datetime(
    df["order_date"],
    errors="coerce"
)

df["year"] = df["order_date"].dt.year
df["month"] = df["order_date"].dt.month
df["month_name"] = df["order_date"].dt.month_name()
df["quarter"] = df["order_date"].dt.quarter
```

## 5. Key KPIs

### Total Revenue

```python
df["revenue"].sum()
```

### Total Quantity

```python
df["quantity"].sum()
```

### Total Orders

```python
df["order_id"].nunique()
```

### Total Customers

```python
df["customer_id"].nunique()
```

### Average Order Value

```python
order_revenue = df.groupby("order_id")["revenue"].sum()
average_order_value = order_revenue.mean()
```

## 6. Business Analysis

The project analyzes:

### Revenue by Region

```python
df.groupby("region")["revenue"].sum().sort_values(
    ascending=False
)
```

### Revenue by Channel

```python
df.groupby("channel")["revenue"].sum().sort_values(
    ascending=False
)
```

### Revenue by Category

```python
df.groupby("category")["revenue"].sum().sort_values(
    ascending=False
)
```

### Top 10 Products

```python
df.groupby("product")["revenue"].sum().sort_values(
    ascending=False
).head(10)
```

### Top Customers

```python
df.groupby("customer_id")["revenue"].sum().sort_values(
    ascending=False
).head(10)
```

### Monthly Revenue Trend

Revenue is grouped by month to identify growth, decline, and seasonal patterns.

## 7. Data Visualization

The notebook uses:

- Revenue by Region
- Revenue by Channel
- Revenue by Category
- Top 10 Products
- Monthly Revenue Trend
- Customer Revenue Analysis

Libraries:

```python
import matplotlib.pyplot as plt
import seaborn as sns
```

## 8. Technologies Used

| Technology | Purpose |
|---|---|
| Python | Programming and analysis |
| Jupyter Notebook | Interactive analysis |
| Pandas | Data cleaning and manipulation |
| NumPy | Numerical operations |
| Matplotlib | Visualization |
| Seaborn | Visualization |
| PostgreSQL | Database and SQL analysis |

## 9. Recommended Project Structure

```text
Retail-Sales-Analysis/
│
├── data/
│   ├── raw_sales.csv
│   ├── clean_sales.csv
│   └── postgres_sales.csv
│
├── notebooks/
│   └── retail_analysis.ipynb
│
├── sql/
│   └── sql_analysis.sql
│
├── database/
│   └── retaildb_backup.backup
│
├── README.md
└── requirements.txt
```

## 10. How to Run

### Install libraries

```bash
pip install pandas numpy matplotlib seaborn jupyter
```

### Start Jupyter

```bash
jupyter notebook
```

Open:

```text
notebooks/retail_analysis.ipynb
```

Make sure the raw file is available at:

```text
data/raw_sales.csv
```

Then run the notebook cells from top to bottom.

## 11. PostgreSQL Integration

After cleaning, the data can be loaded into PostgreSQL in the `sales` table.

Example query:

```sql
SELECT
    region,
    SUM(revenue) AS total_revenue
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;
```

## 12. Business Questions Answered

The project helps answer:

- What is the total revenue?
- How many orders were placed?
- How many customers are there?
- Which region generates the most revenue?
- Which channel performs best?
- Which category generates the most revenue?
- Which products are the top performers?
- Which customers generate the most revenue?
- How does revenue change over time?
- What is the average order value?

## 13. Data Quality Note

Negative quantities are investigated during cleaning. If the project treats each record as a completed sale, invalid negative/zero quantities are excluded.

`profit` and `discount` are not analyzed because those columns are not present in the supplied dataset.

## 14. Conclusion

This project demonstrates a complete retail data-analysis workflow: data loading, cleaning, feature engineering, KPI calculation, exploratory analysis, visualization, business insights, and PostgreSQL/SQL analysis.

## Author

**Aman Rana**

**Project:** Retail Sales Data Analysis  
**Main Notebook:** `retail_analysis.ipynb`
