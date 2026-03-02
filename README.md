# 📊 Sales Performance Dashboard | SQL + Tableau Project

## 📌 Project Overview
This project analyzes an E-commerce sales dataset to evaluate business performance across states, categories, and months.  
The data was cleaned and transformed using SQL, then visualized in Tableau to create an interactive performance dashboard.

---

## 🛠 Tools Used
- SQL (MySQL)
- Tableau
- CSV (Data Export)
- Excel (Data Inspection)

---

## 🗄 Data Processing (SQL Work)

### Step 1: Data Cleaning
- Removed null values
- Standardized date formats
- Extracted Year and Month from Order Date
- Cleaned category inconsistencies
- Verified row counts after joins

### Step 2: Data Joining
Joined:
- `Orders`
- `Order_Details`

```sql
SELECT *
FROM orders o
JOIN order_details od
ON o.Order_ID = od.Order_ID;
```

Row Validation:
- Orders = 500
- Order Details = 1500
- Final Joined Table = 1500 ✅ (No duplication)

### Step 3: KPI Validation

```sql
SELECT SUM(Amount) AS Total_Sales FROM final_ecommerce;
SELECT SUM(Target) AS Total_Target FROM sales_target;
```

✔ SQL Total Sales = 431,502  
✔ Matches Tableau Total

---

## 📊 Dashboard KPIs

- **Total Sales:** ₹ 431,502
- **Total Target:** ₹ 435,900
- **Sales Gap:** -₹ 4,398
- **Profit:** ₹ 23,955

---

## 📈 Dashboard Features

### 1️⃣ Sales by State
- Geographic distribution of revenue across India
- Darker regions indicate higher sales performance

### 2️⃣ Category vs Target
- Comparison of Sales vs Target for:
  - Electronics
  - Clothing
  - Furniture

### 3️⃣ Monthly Trend Analysis
- Identifies seasonality patterns
- Tracks performance fluctuations

### 4️⃣ KPI Cards
- Real-time performance summary
- Gap analysis vs target

---

## 🎯 Business Insights

- Sales slightly below target (-₹4,398)
- Certain states significantly outperform others
- Seasonal spike observed in Q4
- Profit margin healthy relative to sales

---

## 📷 Dashboard Preview

<img width="1428" height="784" alt="Screenshot 2026-03-02 at 9 51 38 PM" src="https://github.com/user-attachments/assets/c8ca58ef-357a-4a78-8f88-e7095f0ae85d" />


---

## 🚀 Key Learnings

- Real-world data cleaning using SQL
- Proper join validation techniques
- KPI cross-verification between SQL and Tableau
- Avoiding duplication errors during joins
- Building performance dashboards with business logic

---

## 👩‍💻 Author
Ankita Dey  
3rd Year CSE Student  
Aspiring Data Analyst

---

⭐ If you like this project, consider giving it a star!
