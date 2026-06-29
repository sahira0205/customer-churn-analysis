# 📊 Customer Churn Analysis

> A full-stack data analytics project using Python, SQL, and Power BI to identify why telecom customers churn and what the business can do about it.

![Python](https://img.shields.io/badge/Python-3.12-blue?style=flat-square&logo=python)
![SQL](https://img.shields.io/badge/SQL-MySQL-orange?style=flat-square&logo=mysql)
![PowerBI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow?style=flat-square&logo=powerbi)
![Status](https://img.shields.io/badge/Status-Complete-green?style=flat-square)

---

## 🎯 Project Overview

Customer churn is one of the most costly problems in the telecom industry. This project analyzes **7,043 customers** from a fictional Telco company to answer:

- Which customers are most likely to leave?
- What are the top drivers of churn?
- Which segments should the retention team prioritize?
- What actions can reduce churn rate?

---

## 📁 Project Structure

```
Customer-Churn-Analysis/
│
├── Dataset/
│   └── customer_churn.csv          # 7,043 rows × 21 columns
│
├── SQL/
│   └── churn_analysis.sql          # 20+ analytical SQL queries
│
├── Python/
│   └── Customer_Churn_EDA.ipynb    # Full EDA notebook (executed)
│
├── PowerBI/
│   └── Customer_Churn_Dashboard.html  # Interactive dashboard
│
├── Images/
│   ├── churn_overview.png
│   ├── churn_by_category.png
│   ├── numeric_distributions.png
│   ├── categorical_distributions.png
│   ├── charges_tenure_kde.png
│   ├── contract_churn_stacked.png
│   └── correlation_heatmap.png
│
└── README.md
```

---

## 📊 Dataset

| Column | Type | Description |
|--------|------|-------------|
| `customerID` | string | Unique customer identifier |
| `gender` | categorical | Male / Female |
| `SeniorCitizen` | binary | 1 if senior (65+) |
| `Partner` | binary | Has a partner? Yes/No |
| `Dependents` | binary | Has dependents? Yes/No |
| `tenure` | integer | Months with the company |
| `PhoneService` | binary | Has phone service? |
| `MultipleLines` | categorical | Single / Multiple / None |
| `InternetService` | categorical | DSL / Fiber optic / No |
| `OnlineSecurity` | binary | Add-on service |
| `Contract` | categorical | Month-to-month / One year / Two year |
| `PaperlessBilling` | binary | Paperless billing? |
| `PaymentMethod` | categorical | Electronic check, Mailed check, etc. |
| `MonthlyCharges` | float | Monthly bill amount |
| `TotalCharges` | float | Lifetime spend (had 11 missing values) |
| `Churn` | binary | **Target variable** — Yes/No |

---

## 🔧 Tools & Technologies

| Tool | Purpose |
|------|---------|
| Python 3.12 | Data cleaning & EDA |
| Pandas / NumPy | Data manipulation |
| Matplotlib / Seaborn | Visualizations |
| Jupyter Notebook | Interactive analysis |
| MySQL | SQL analytics |
| HTML / Chart.js | Interactive dashboard |

---

## 🧹 Data Cleaning Steps

1. **Missing `TotalCharges`** — 11 rows had whitespace instead of a number. Identified as new customers (tenure = 0) and filled with `0`.
2. **Type casting** — `TotalCharges` converted from string to float.
3. **Feature engineering** — Created `tenure_group` buckets: 0–12, 13–24, 25–48, 49–72 months.
4. **Binary encoding** — Yes/No columns encoded as 1/0 for correlation analysis.

---

## 📈 Key Findings

### 🔴 High Impact
| Finding | Detail |
|---------|--------|
| **Contract type** | Month-to-month: **43.4% churn** vs 18–19% for annual contracts |
| **Fiber optic** | **40% churn** rate despite paying ~$24/mo more than DSL customers |
| **First year** | **44.9% of new customers** (0–12 months) churn — highest risk group |

### 🟡 Medium Impact
| Finding | Detail |
|---------|--------|
| **Payment method** | Electronic check: **37.7% churn** vs 27.9% for credit card auto-pay |
| **Senior citizens** | **39.4% churn** vs 31.2% for non-seniors |
| **High charges** | $90+/mo customers churn at **38.7%** |

### 🟢 Low Impact
| Finding | Detail |
|---------|--------|
| **Gender** | Female: 33%, Male: 32% — essentially no difference |
| **Long-term customers** | After 24 months, churn stabilizes around 29–30% |

---

## 💡 Business Recommendations

1. **Migrate M2M → Annual plans** — Offer 2 free months or a ~10% discount. Even 15% conversion = ~256 churns prevented per quarter.
2. **Investigate Fiber optic quality** — Customers pay more but churn more. Run NPS surveys for Fiber subscribers specifically.
3. **Auto-pay incentive program** — Small bill credit ($5–10/mo) to switch from electronic check to bank transfer or credit card.
4. **90-day onboarding program** — Proactive check-ins at days 30, 60, and 90 for all new customers.
5. **Senior-specific plan** — Simplified pricing, priority support line, and a dedicated helpdesk.
6. **High-value at-risk outreach** — Flag customers paying $70+/mo on month-to-month plans with tenure < 12 months for retention calls.

---

## 🗃️ SQL Highlights

The `churn_analysis.sql` file contains **21 queries** organized in 6 sections:

- Section 1: Overview & basic stats
- Section 2: Contract & service analysis
- Section 3: Tenure & charge segmentation
- Section 4: Add-on services impact
- Section 5: Risk segmentation & business use-cases
- Section 6: Summary KPI view

**Example — High-risk segment query:**
```sql
SELECT COUNT(*), SUM(Churn='Yes'), ROUND(SUM(Churn='Yes')*100.0/COUNT(*),2) AS churn_rate
FROM customer_churn
WHERE Contract = 'Month-to-month'
  AND InternetService = 'Fiber optic'
  AND PaymentMethod = 'Electronic check';
```

---

## 🖥️ Dashboard

The interactive HTML dashboard (viewable in any browser) includes:

- **7 KPI cards** — Total customers, Churned, Retained, Churn Rate, Avg Monthly Charges, Avg Tenure, Revenue at Risk
- **7 interactive charts** — Bar, horizontal bar, line, doughnut charts
- **Risk segmentation table** — All segments ranked by churn rate with HIGH/MED/LOW badges
- **8 business insight cards** — Actionable recommendations with supporting data

---

## 🎓 Skills Demonstrated

- `SQL` — 21 analytical queries including window functions, CASE statements, subqueries
- `Python` — Pandas, NumPy, Matplotlib, Seaborn
- `Data Cleaning` — Missing value treatment, type casting, feature engineering
- `EDA` — Univariate, bivariate analysis, correlation heatmap
- `Data Visualization` — 7+ chart types, professional styling
- `Business Intelligence` — KPIs, risk segmentation, actionable recommendations
- `Dashboard Development` — Interactive HTML dashboard with Chart.js
- `GitHub Documentation` — Structured repo with this README

---

## 🚀 How to Run

```bash
# 1. Clone the repo
git clone https://github.com/yourusername/Customer-Churn-Analysis.git
cd Customer-Churn-Analysis

# 2. Install dependencies
pip install pandas numpy matplotlib seaborn jupyter

# 3. Run the notebook
jupyter notebook Python/Customer_Churn_EDA.ipynb

# 4. Open the dashboard
open PowerBI/Customer_Churn_Dashboard.html

# 5. Load SQL queries
# Import Dataset/customer_churn.csv into MySQL
# Run SQL/churn_analysis.sql
```

---

## 💬 Interview Q&A

**Q: What was the biggest data quality issue?**  
A: `TotalCharges` was stored as a string with whitespace for new customers (tenure=0). I converted it to numeric using `pd.to_numeric(errors='coerce')` and filled NAs with 0 since those customers had never been billed.

**Q: Why does fiber optic have higher churn than DSL?**  
A: Fiber customers pay ~31% more monthly but churn at a significantly higher rate. This likely indicates either overselling (customers don't feel the premium is justified) or service reliability issues. I'd recommend running a segment-specific NPS study.

**Q: Which customer segment should the retention team call first?**  
A: Month-to-month, Fiber optic, Electronic check, tenure < 12 months. This four-criteria segment has an estimated churn rate of ~55–60% and represents significant immediate revenue risk.

**Q: What's the business impact of reducing churn by 5%?**  
A: With ~4,754 retained customers × $81/mo average, a 5% reduction in churn saves roughly $19,000–$22,000 in monthly recurring revenue — or ~$240,000 annually.

---

*Built as a portfolio project to demonstrate end-to-end data analytics skills.*
