<div align="center">

![Banner](assets/banner.svg)

# 📊 Sales & Profit Performance Dashboard

**End-to-end data analytics project: Python ➜ MySQL ➜ Power BI**

![Python](https://img.shields.io/badge/Python-Pandas-3776AB?logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black)

![Dashboard Preview](dashboard.png)

</div>

---

## 🎯 Project Overview

This project analyses retail sales data to understand **revenue, profit, customer gender split, product category performance and monthly trends**. Raw CSV data is cleaned and loaded into MySQL using Python, then visualised in an interactive Power BI dashboard.

> 👀 You don't need to open the `.pbix` file to understand this project. Everything important is summarised below. Click the ▶ sections to expand them.

---

## 🔄 Workflow

```
sales.csv  ──►  Python (Jupyter)  ──►  MySQL  ──►  Power BI Dashboard
 raw data       clean + load          store/query     visualise + insights
```

| Step | Tool | What was done |
|---|---|---|
| 1 | **Python (Pandas)** | Read `sales.csv`, cleaned the data, loaded it into MySQL |
| 2 | **MySQL** | Stored the data and ran analysis queries |
| 3 | **Power BI + DAX** | Connected to MySQL, built KPIs, charts and slicers |

---

## 📌 Key Metrics (KPIs)

![KPIs](assets/kpi.svg)

---

## 📈 Charts

<div align="center">

![Category](assets/category.svg)

![Gender](assets/gender.svg)

</div>

---

## 🔍 Key Insights

<details open>
<summary><b>🏷️ By Category</b></summary>

- **Electronics** and **Clothing** are almost equal in sales (~310K+ each); **Beauty** is slightly lower (~290K).
- Profit is also very close: Clothing **246.68K**, Electronics **246.65K**, Beauty **228.63K**.
- Beauty contributes the least profit, about **7.3% below** the top category.

</details>

<details>
<summary><b>👥 By Gender</b></summary>

- Sales are almost evenly split: **Female 460.24K (50.48%)** vs **Male 451.49K (49.52%)**.
- Both genders are equally important customer segments.

</details>

<details>
<summary><b>📅 Trends</b></summary>

- 2023 sales are higher than 2022 in the later months, reaching a peak of about **73K**.
- Monthly revenue is highest at the start of the period (~70K+) and settles at ~20K per month afterwards.

</details>

<details>
<summary><b>🔀 Quantity vs Sales</b></summary>

- Higher quantity does not always mean higher sales, so price per unit varies a lot between orders.

</details>

---

## 🗂️ Dashboard Features

- ✅ KPI cards (Revenue, Profit, Cost, Margin, Orders, Quantity, Avg Value)
- ✅ Sales YOY comparison (2022 vs 2023)
- ✅ Sales by Gender (donut chart)
- ✅ Sales by Category (column chart)
- ✅ Total Profit by Category
- ✅ Quantity vs Sales (scatter plot)
- ✅ Monthly Revenue (bar chart)
- ✅ Interactive slicers: **Gender** (Male/Female) and **Category** (Beauty/Clothing/Electronics)

---

## 🐍 Python Code (Data Cleaning & Loading)

> Full code: [`DA-Project.ipynb`](DA-Project.ipynb)

<details>
<summary><b>Show code</b></summary>

```python
import pandas as pd
from sqlalchemy import create_engine

df = pd.read_csv("sales.csv")
df.dropna(inplace=True)

engine = create_engine("mysql+pymysql://USER:YOUR_PASSWORD@localhost/DB_NAME")
df.to_sql("sales", engine, if_exists="replace", index=False)
```

</details>

---

## 🛢️ SQL Queries

> Full file: [`DA-Project.sql`](DA-Project.sql)

<details>
<summary><b>Show query</b></summary>

```sql
SELECT category, SUM(total_sale) AS revenue
FROM sales
GROUP BY category
ORDER BY revenue DESC;
```

</details>

---

## 📁 Repository Structure

| File | Description |
|---|---|
| `sales.csv` | Raw dataset |
| `DA-Project.ipynb` | Python notebook: cleaning + loading into MySQL |
| `DA-Project.sql` | MySQL queries |
| `DA-project-kappa.pbix` | Power BI dashboard file |
| `dashboard.png` | Dashboard screenshot |
| `assets/` | Animated SVGs used in this README (banner, KPIs, charts) |

---

## 🛠️ Tools & Skills Used

`Python` · `Pandas` · `Jupyter Notebook` · `MySQL` · `Power BI` · `DAX` · `Data Cleaning` · `Data Visualisation`

---

## ▶️ How to Run (optional)

1. Run `DA-Project.ipynb` to load `sales.csv` into MySQL (update your own database credentials).
2. Run the queries in `DA-Project.sql`.
3. Open `DA-project-kappa.pbix` in **Power BI Desktop** and connect it to your MySQL database.

---

## 👤 Author

**Vaibhav D.**
[GitHub](https://github.com/ddvaibhav)
